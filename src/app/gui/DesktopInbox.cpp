#include "app/gui/DesktopInbox.h"
#include "app/gui/ArcturusAutoMesh.h"
#include "core/AtomicFile.h"
#include "core/Sha256.h"
#include "data/JsonWrite.h"
#include "external/miniz.h"
#include <algorithm>
#include <fstream>
#include <random>
#include <stdexcept>
#include <string_view>
#ifdef _WIN32
#include <winsock2.h>
#include <ws2tcpip.h>
using Socket = SOCKET;
static void close_socket(Socket s) { closesocket(s); }
#else
#include <arpa/inet.h>
#include <sys/socket.h>
#include <unistd.h>
using Socket = int;
static void close_socket(Socket s) { close(s); }
#endif

namespace gui {
namespace {
namespace fs = std::filesystem;
// Increment with incompatible wire changes, not application releases.
constexpr int desktop_protocol_version = 1;
bool hex(const std::string &s, size_t n) {
    return s.size() == n && s.find_first_not_of("0123456789abcdef") == std::string::npos;
}
std::string text(const JsonValue &v, const char *key) {
    const auto *p = v.find(key);
    return p ? p->as_string() : "";
}
std::string bundle_stem(const std::string &title) {
    // Keep both the PLY and its longer transform filename within Frame's 128-byte entry limit.
    std::string stem;
    for (unsigned char c : title) {
        if (stem.size() == 80)
            break;
        if (stem.empty() && (c == ' ' || c == '.'))
            continue;
        const bool letter = (c >= 'a' && c <= 'z') || (c >= 'A' && c <= 'Z');
        const bool number = c >= '0' && c <= '9';
        stem += letter || number || std::string_view(" ._-()+,'&").find(c) != std::string_view::npos ? char(c) : '_';
    }
    stem.erase(stem.find_last_not_of(" .") + 1);
    if (stem.empty())
        return "Scene";
    auto base = stem.substr(0, stem.find('.'));
    for (char &c : base)
        if (c >= 'a' && c <= 'z')
            c -= 'a' - 'A';
    if (base == "CON" || base == "PRN" || base == "AUX" || base == "NUL" ||
        (base.size() == 4 && (base.compare(0, 3, "COM") == 0 || base.compare(0, 3, "LPT") == 0) &&
         base.back() >= '0' && base.back() <= '9'))
        stem.insert(0, "_");
    return stem;
}
std::string read(const fs::path &path) {
    std::ifstream in(path, std::ios::binary);
    return {std::istreambuf_iterator<char>(in), {}};
}
void write(const fs::path &path, const std::string &content) {
    const auto part = fs::path(path.string() + ".tmp");
    std::ofstream out(part, std::ios::binary | std::ios::trunc);
    out << content;
    out.close();
    if (!out)
        throw std::runtime_error("inbox_write_failed");
    spirula::replace_file(part, path);
}
double number(const JsonValue &v, const char *key, double low, double high, double fallback) {
    const double value = v.get_double(key, fallback);
    if (!std::isfinite(value) || value < low || value > high)
        throw std::runtime_error("invalid_option");
    return value;
}
bool terminal(const std::string &s) {
    return s == "completed" || s == "delivered" || s == "failed" || s == "cancelled";
}
JsonValue parse(const std::string &s) { return json_parse(s); }
} // namespace

DesktopInbox::~DesktopInbox() { stop(); }
void DesktopInbox::save(const Job &j) {
    JsonWriter w;
    w.object()
        .field("id", j.id)
        .field("title", j.title)
        .field("hash", j.hash)
        .field("bytes", (long long)j.bytes)
        .field("queueOrder", (long long)j.queue_order)
        .field("state", j.state)
        .field("mode", j.mode)
        .field("modelPath", j.model_path)
        .field("recipient", j.recipient)
        .field("iterations", j.iterations)
        .field("maxFrames", j.max_frames)
        .field("fps", j.fps)
        .field("error", j.error)
        .field("resultBytes", (long long)j.result_bytes)
        .field("resultHash", j.result_hash)
        .end();
    write(directory(j.id) / "job.json", w.str());
}
std::string DesktopInbox::view(const Job &j) const {
    JsonWriter w;
    std::error_code ec;
    const auto size = fs::file_size(directory(j.id) / "capture.mp4", ec);
    w.object()
        .field("id", j.id)
        .field("state", j.state)
        .field("stage", j.stage)
        .field("detail", j.error)
        .field("progress", j.progress)
        .field("uploadedBytes", (long long)(ec ? 0 : size));
    if (j.state == "queued") {
        int position = 1;
        for (const auto &queued : _jobs) {
            if (queued.id == j.id)
                break;
            if (queued.state == "queued" && queued.mode == j.mode)
                ++position;
        }
        w.field("queuePosition", position).field("workerBusy", bool(_busy)).field("homeRequired", bool(_home_required));
    }
    if (j.state == "processing" && !j.stage_detail.empty())
        w.field("stageDetail", j.stage_detail);
    if (j.stage == "training" && std::isfinite(j.eta) && j.eta >= 0)
        w.field("estimatedTrainingSeconds", (long long)std::ceil(std::min(j.eta, 2678400.0)));
    if (j.state == "completed") {
        w.key("result")
            .object()
            .field("bytes", (long long)j.result_bytes)
            .field("sha256", j.result_hash)
            .field("format", "zip")
            .end();
    }
    return w.end().str();
}
void DesktopInbox::start(const fs::path &root, int port, int discovery_port) {
    if (_running) {
        _accepting = true;
        return;
    }
    _root = root;
    fs::create_directories(root);
    _identity = read(root / "identity");
    if (!hex(_identity, 32)) {
        std::random_device random;
        _identity.clear();
        for (int i = 0; i < 32; ++i)
            _identity += "0123456789abcdef"[random() % 16];
        write(root / "identity", _identity);
    }
    _jobs.clear();
    for (const auto &entry : fs::directory_iterator(root)) {
        const auto id = entry.path().filename().string();
        if (!entry.is_directory() || !hex(id, 32))
            continue;
        try {
            const auto v = parse(read(entry.path() / "job.json"));
            Job j;
            j.id = id;
            j.title = text(v, "title");
            j.hash = text(v, "hash");
            j.bytes = (uint64_t)number(v, "bytes", 0, 20.0 * 1024 * 1024 * 1024, 0);
            j.queue_order = (uint64_t)number(v, "queueOrder", 0, 1e12, 0);
            j.iterations = (int)number(v, "iterations", 1, 30000, 30000);
            j.max_frames = (int)number(v, "maxFrames", 3, 500, 500);
            j.fps = number(v, "fps", 0, 60, 2);
            j.mode = text(v, "mode");
            j.model_path = text(v, "modelPath");
            j.recipient = text(v, "recipient");
            j.state = text(v, "state");
            j.error = text(v, "error");
            j.result_hash = text(v, "resultHash");
            j.result_bytes = (uint64_t)number(v, "resultBytes", 0, 100.0 * 1024 * 1024 * 1024, 0);
            if (j.state == "processing") {
                j.state = "failed";
                j.error = "Spirula closed during processing";
                save(j);
            }
            _jobs.push_back(j);
        } catch (...) { /* Keep unreadable receipts on disk for recovery. */
        }
    }
    std::stable_sort(_jobs.begin(), _jobs.end(),
                     [](const Job &a, const Job &b) { return a.queue_order < b.queue_order; });
    char name[128] = {};
#ifdef _WIN32
    DWORD name_size = sizeof(name);
    GetComputerNameA(name, &name_size);
#else
    gethostname(name, sizeof(name) - 1);
#endif
    _name = std::string("Spirula - ") + name;
    _server.inbox([this](const HttpRequest &request) { return handle(request); });
    _server.start("0.0.0.0", port);
    try {
        Socket udp = socket(AF_INET, SOCK_DGRAM, 0);
        if (udp == (Socket)-1)
            throw std::runtime_error("discovery_socket_failed");
        _udp = (intptr_t)udp;
        sockaddr_in address{};
        address.sin_family = AF_INET;
        address.sin_port = htons((uint16_t)discovery_port);
        address.sin_addr.s_addr = INADDR_ANY;
        if (bind(udp, (sockaddr *)&address, sizeof address))
            throw std::runtime_error("Could not open discovery port " + std::to_string(discovery_port) +
                                     ". Another copy of Spirula may already be running. "
                                     "Close the other copy, then try again.");
        _running = _accepting = true;
        _discovery = std::thread([this, port, discovery_port] { discover(port, discovery_port); });
        _exports.emplace(1);
    } catch (...) {
        stop();
        throw;
    }
}
void DesktopInbox::stop() {
    _accepting = _running = false;
    _server.stop();
    if (_discovery.joinable())
        _discovery.join();
    if (_udp != -1) {
        close_socket((Socket)_udp);
        _udp = -1;
    }
    _exports.reset();
}
void DesktopInbox::discover(int port, int) {
    const auto fd = (Socket)_udp;
    while (_running) {
        fd_set set;
        FD_ZERO(&set);
        FD_SET(fd, &set);
        timeval timeout{0, 200000};
        if (select((int)fd + 1, &set, nullptr, nullptr, &timeout) <= 0)
            continue;
        char data[1024];
        sockaddr_in source{};
#ifdef _WIN32
        int size = sizeof source;
#else
        socklen_t size = sizeof source;
#endif
        const int count = recvfrom(fd, data, sizeof data, 0, (sockaddr *)&source, &size);
        const uint32_t ip = ntohl(source.sin_addr.s_addr);
        if (count <= 0 || !_accepting ||
            !((ip >> 24) == 10 || (ip >> 24) == 127 || (ip >> 20) == 0xac1 || (ip >> 16) == 0xc0a8 ||
              (ip >> 16) == 0xa9fe))
            continue;
        try {
            const auto request = parse(std::string(data, count));
            if (text(request, "schema") != "arcturus-worker-discovery/v2" || !hex(text(request, "nonce"), 32))
                continue;
            std::lock_guard lock(_mutex);
            JsonWriter w;
            w.object()
                .field("schema", "arcturus-worker-discovery/v2")
                .field("protocolVersion", desktop_protocol_version)
                .field("nonce", text(request, "nonce"))
                .field("id", _identity)
                .field("name", _name)
                .field("port", port)
                .field("gui", true)
                .field("busy", admission_busy())
                .field("homeRequired", bool(_home_required))
                .end();
            const auto reply = w.str();
            sendto(fd, reply.data(), (int)reply.size(), 0, (sockaddr *)&source, size);
        } catch (...) {
        }
    }
}
std::vector<DesktopInbox::Job> DesktopInbox::jobs() const {
    std::lock_guard lock(_mutex);
    return _jobs;
}
std::optional<DesktopInbox::Job> DesktopInbox::claim(const std::string &id, bool automatic_only) {
    std::lock_guard lock(_mutex);
    for (const auto &job : _jobs)
        if (job.state == "processing")
            return {};
    for (auto &job : _jobs)
        if (job.state == "queued" && (id.empty() || job.id == id) && (!automatic_only || job.mode == "automatic")) {
            auto claimed = job;
            claimed.state = "processing";
            claimed.stage = "validating";
            save(claimed);
            job = claimed;
            return claimed;
        }
    return {};
}
void DesktopInbox::return_to_queue(const std::string &id) {
    std::lock_guard lock(_mutex);
    for (auto &job : _jobs) {
        if (job.id != id || job.state != "processing" || job.stage != "validating")
            continue;
        job.state = job.cancel ? "cancelled" : "queued";
        job.stage.clear();
        save(job);
        return;
    }
}

void DesktopInbox::update(const std::string &id, const std::string &stage, double progress, double eta,
                          const std::string &stage_detail) {
    std::lock_guard lock(_mutex);
    for (auto &j : _jobs)
        if (j.id == id) {
            j.stage = stage;
            j.stage_detail = stage_detail;
            j.progress = progress;
            j.eta = eta;
            return;
        }
}
bool DesktopInbox::cancelled(const std::string &id) const {
    std::lock_guard lock(_mutex);
    for (auto &j : _jobs)
        if (j.id == id)
            return j.cancel;
    return true;
}
void DesktopInbox::fail(const std::string &id, const std::string &reason, bool cancel) {
    std::lock_guard lock(_mutex);
    for (auto &j : _jobs)
        if (j.id == id) {
            j.state = cancel ? "cancelled" : "failed";
            j.error = reason;
            j.eta = -1;
            try {
                save(j);
            } catch (...) {
                j.error += "; receipt_write_failed";
            }
            return;
        }
}
bool DesktopInbox::automatic_in_progress(const std::vector<Job> &jobs) {
    return std::any_of(jobs.begin(), jobs.end(), [](const Job &job) {
        return job.mode == "automatic" && job.in_progress();
    });
}
bool DesktopInbox::admission_busy() const {
    return _busy || _home_required || std::any_of(_jobs.begin(), _jobs.end(), [](const Job &job) {
               return job.mode != "delivery" && job.in_progress();
           });
}

HttpResponse DesktopInbox::handle(const HttpRequest &r) {
    if (r.path.rfind("/v1/", 0) == 0 && !(r.method == "GET" && r.path == "/v1/worker")) {
        const auto version = r.headers.find("x-arcturus-protocol");
        if (version == r.headers.end() || version->second != std::to_string(desktop_protocol_version)) {
            JsonWriter w;
            w.object()
                .field("protocolVersion", desktop_protocol_version)
                .key("error")
                .object()
                .field("code", "protocol_mismatch")
                .field("message", "Update Gaussian XR and Spirula to compatible versions.")
                .end()
                .end();
            auto response = HttpResponse::json(w.str());
            response.status = 409;
            return response;
        }
    }
    std::unique_lock lock(_mutex);
    if (r.method == "POST" && r.path == "/v1/frames") {
        if (!_accepting)
            return HttpResponse::text(503, "connections disabled");
        const auto v = parse(std::string(r.body.begin(), r.body.end()));
        const auto id = text(v, "id");
        if (!hex(id, 32))
            return HttpResponse::text(400, "invalid frame identity");
        std::string name = text(v, "name").substr(0, 60);
        for (char &c : name)
            if ((unsigned char)c < 32)
                c = ' ';
        const auto now = std::chrono::steady_clock::now();
        auto at = std::find_if(_frames.begin(), _frames.end(), [&](const Frame &f) { return f.id == id; });
        if (at == _frames.end()) {
            _frames.erase(std::remove_if(_frames.begin(), _frames.end(),
                                         [&](const Frame &f) { return now - f.seen > std::chrono::seconds(60); }),
                          _frames.end());
            if (_frames.size() >= 16)
                return HttpResponse::text(429, "too many frames");
            _frames.push_back({id, name.empty() ? "Steam Frame" : name, now});
        } else {
            at->name = name.empty() ? "Steam Frame" : name;
            at->seen = now;
        }
        JsonWriter w;
        w.object().key("deliveries").array();
        for (const auto &job : _jobs)
            if (job.recipient == id && job.state == "completed")
                w.object().field("id", job.id).field("title", job.title).end();
        return HttpResponse::json(w.end().end().str());
    }
    if (r.method == "GET" && r.path == "/v1/worker") {
        JsonWriter w;
        w.object()
            .field("schema", "arcturus-worker-discovery/v2")
            .field("protocolVersion", desktop_protocol_version)
            .field("id", _identity)
            .field("name", _name)
            .field("gui", true)
            .field("accepting", bool(_accepting))
            .field("busy", admission_busy())
            .field("homeRequired", bool(_home_required))
            .field("queuedJobs",
                   (int)std::count_if(_jobs.begin(), _jobs.end(), [](const Job &job) { return job.state == "queued"; }))
            .end();
        return HttpResponse::json(w.str());
    }
    if (r.method == "POST" && r.path == "/v1/jobs") {
        const auto v = parse(std::string(r.body.begin(), r.body.end()));
        Job j;
        j.id = text(v, "id");
        j.title = text(v, "title").substr(0, 200);
        if (!hex(j.id, 32) || text(v, "schema") != "arcturus-desktop-job/v1")
            throw std::runtime_error("bad job");
        const auto *capture = v.find("capture");
        const auto *options = v.find("options");
        if (!capture || !options)
            throw std::runtime_error("bad job");
        j.hash = text(*capture, "sha256");
        if (!hex(j.hash, 64))
            throw std::runtime_error("bad hash");
        const double bytes = number(*capture, "bytes", 1, 20.0 * 1024 * 1024 * 1024, 0);
        const double steps = number(*options, "iterations", 1, 30000, 30000);
        const double frames = number(*options, "maxFrames", 3, 500, 500);
        if (bytes != std::floor(bytes) || steps != std::floor(steps) || frames != std::floor(frames))
            throw std::runtime_error("bad integer");
        j.bytes = (uint64_t)bytes;
        j.iterations = (int)steps;
        j.max_frames = (int)frames;
        j.fps = number(*options, "fps", 0, 60, 2);
        j.mode = text(*options, "mode");
        if (j.mode.empty())
            j.mode = "automatic";
        if (j.mode != "review" && j.mode != "automatic")
            throw std::runtime_error("bad mode");
        for (const auto &old : _jobs)
            if (old.id == j.id) {
                if (old.hash != j.hash || old.bytes != j.bytes || old.mode != j.mode ||
                    old.iterations != j.iterations || old.max_frames != j.max_frames || old.fps != j.fps)
                    return HttpResponse::text(409, "job conflict");
                return HttpResponse::json(view(old));
            }
        if (!_accepting)
            return HttpResponse::text(503, "inbox disabled");
        if (admission_busy())
            return HttpResponse::text(
                423, "Spirula is busy. Finish or stop the current work, then return to Home and retry.");
        if (fs::space(_root).available < j.bytes + 1024ull * 1024 * 1024)
            return HttpResponse::text(507, "insufficient space");
        if (!fs::create_directory(directory(j.id)))
            return HttpResponse::text(409, "existing job directory");
        j.queue_order = 1;
        for (const auto &old : _jobs)
            j.queue_order = std::max(j.queue_order, old.queue_order + 1);
        save(j);
        _jobs.push_back(j);
        return HttpResponse::json(view(j));
    }
    const std::string prefix = "/v1/jobs/";
    if (r.path.rfind(prefix, 0) != 0)
        return HttpResponse::text(404, "not found");
    const auto id = r.path.substr(prefix.size(), 32);
    if (!hex(id, 32))
        return HttpResponse::text(404, "not found");
    const auto suffix = r.path.substr(prefix.size() + 32);
    auto at = std::find_if(_jobs.begin(), _jobs.end(), [&](const Job &j) { return j.id == id; });
    if (at == _jobs.end())
        return HttpResponse::text(404, "not found");
    auto &j = *at;
    const auto dir = directory(id), input = dir / "capture.mp4";
    if (r.method == "GET" && suffix.empty())
        return HttpResponse::json(view(j));
    if (r.method == "GET" && suffix == "/result" && j.state == "completed") {
        HttpResponse response;
        response.content_type = "application/zip";
        response.file = dir / "result.zip";
        response.file_progress = [this, id](uint64_t offset, bool active) {
            std::lock_guard lock(_mutex);
            for (auto &job : _jobs)
                if (job.id == id) {
                    job.sent_bytes = offset;
                    job.transferring = active;
                    break;
                }
        };
        return response;
    }
    if (r.method == "PUT" && suffix == "/capture" && j.state == "receiving") {
        const auto offset_text = r.get("offset");
        if (offset_text.empty() || offset_text.find_first_not_of("0123456789") != std::string::npos)
            throw std::runtime_error("bad offset");
        const uint64_t offset = std::stoull(offset_text);
        const uint64_t current = fs::exists(input) ? fs::file_size(input) : 0;
        if (offset != current || offset > j.bytes || r.body.size() > j.bytes - offset)
            return HttpResponse::text(409, "offset mismatch");
        std::ofstream out(input, std::ios::binary | std::ios::app);
        out.write((const char *)r.body.data(), r.body.size());
        out.close();
        if (!out)
            throw std::runtime_error("upload failed");
        return HttpResponse::json(view(j));
    }
    if (r.method != "POST")
        return HttpResponse::text(405, "method not allowed");
    const bool retry = suffix == "/retry";
    if (retry) {
        if (j.state != "failed" && j.state != "cancelled")
            return HttpResponse::text(409, "not retryable");
        if (j.mode == "delivery")
            return HttpResponse::text(409, "Use Send to Frame to retry this delivery.");
        if (admission_busy())
            return HttpResponse::text(
                423, "Spirula is busy. Finish or stop the current work, then return to Home and retry.");
        j.state = "receiving";
        j.stage.clear();
        j.stage_detail.clear();
        j.progress = j.eta = -1;
        j.cancel = false;
        j.error.clear();
        save(j);
    }
    if ((retry || suffix == "/submit") && j.state == "receiving") {
        const auto reject_capture = [&](Job &job, const char *reason) {
            job.state = "failed";
            job.error = reason;
            save(job);
            return HttpResponse::text(400, reason);
        };
        const auto size = fs::exists(input) ? fs::file_size(input) : 0;
        if (size < j.bytes)
            return retry ? HttpResponse::json(view(j)) : HttpResponse::text(400, "capture incomplete");
        if (size != j.bytes || !fs::is_regular_file(input))
            return reject_capture(j, "Invalid recording size. Start a new upload.");
        const auto expected = j.hash;
        lock.unlock();
        const bool valid = spirula::sha256_file(input.string()) == expected;
        lock.lock();
        // Delivery insertion can move the jobs while hashing without the lock.
        const auto verified = std::find_if(_jobs.begin(), _jobs.end(), [&](const Job &job) { return job.id == id; });
        if (verified == _jobs.end())
            return HttpResponse::text(404, "not found");
        if (verified->state != "receiving" || verified->cancel)
            return HttpResponse::text(409, "job changed during verification");
        if (!valid)
            return reject_capture(*verified, "Recording checksum mismatch. Start a new upload.");
        verified->state = "queued";
        save(*verified);
        return HttpResponse::json(view(*verified));
    } else if (suffix == "/cancel") {
        if (!terminal(j.state)) {
            j.cancel = true;
            if (j.state != "processing")
                j.state = "cancelled";
            save(j);
        }
    } else if (suffix == "/ack") {
        if (j.state != "completed" && j.state != "delivered")
            return HttpResponse::text(409, "not complete");
        j.state = "delivered";
        save(j);
        // Keep the desktop project and model available for inspection.
    } else if (suffix != "/submit")
        return HttpResponse::text(404, "not found");
    return HttpResponse::json(view(j));
}
std::vector<DesktopInbox::Frame> DesktopInbox::frames() const {
    std::lock_guard lock(_mutex);
    std::vector<Frame> result;
    if (!_accepting)
        return result;
    const auto now = std::chrono::steady_clock::now();
    for (const auto &frame : _frames)
        if (now - frame.seen <= std::chrono::seconds(60))
            result.push_back(frame);
    return result;
}

void DesktopInbox::send(const std::string &frame, const std::string &title, const fs::path &model, std::string view_transform) {
    Job job;
    {
        std::lock_guard lock(_mutex);
        if (!_accepting || std::none_of(_frames.begin(), _frames.end(), [&](const Frame &f) {
                return f.id == frame && std::chrono::steady_clock::now() - f.seen <= std::chrono::seconds(60);
            }))
            throw std::runtime_error("Frame is not connected");
        if (automatic_in_progress(_jobs))
            throw std::runtime_error("Automatic processing sends its result to Frame");
        for (const auto &existing : _jobs)
            if (existing.recipient == frame && existing.model_path == model.string() && existing.state != "failed" &&
                existing.state != "cancelled" && existing.state != "delivered")
                throw std::runtime_error("This saved result has already been sent to this Frame");
        std::random_device random;
        do {
            job.id.clear();
            for (int i = 0; i < 32; ++i)
                job.id += "0123456789abcdef"[random() % 16];
        } while (fs::exists(directory(job.id)));
        job.title = title.substr(0, 200);
        job.recipient = frame;
        job.model_path = model.string();
        job.mode = "delivery";
        job.state = "awaiting_send";
        fs::create_directory(directory(job.id));
        save(job);
        _jobs.push_back(job);
    }
    complete(job.id, model, std::move(view_transform));
}

void DesktopInbox::ready_to_send(const std::string &id, const fs::path &model) {
    std::lock_guard lock(_mutex);
    for (auto &job : _jobs)
        if (job.id == id) {
            job.state = "awaiting_send";
            job.stage = "awaiting_send";
            job.model_path = model.string();
            job.progress = job.eta = -1;
            save(job);
            return;
        }
}

void DesktopInbox::complete(const std::string &id, const fs::path &model, std::string view_transform) {
    std::lock_guard lock(_mutex);
    auto at = std::find_if(_jobs.begin(), _jobs.end(), [&](const Job &j) { return j.id == id; });
    if (!_exports || at == _jobs.end() || at->cancel || terminal(at->state) || at->stage == "exporting")
        return;
    at->state = "processing";
    at->stage = "exporting";
    at->stage_detail.clear();
    at->model_path = model.string();
    at->progress = at->eta = -1;
    save(*at);
    _exports->submit([this, id, model, view_transform = std::move(view_transform), stem = bundle_stem(at->title)] {
        try {
            const fs::path ply = fs::is_directory(model) ? model / "splat.ply" : model;
            fs::path sidecar = ply.parent_path() / (ply.stem().string() + ".xrSceneTransform.json");
            if (!fs::is_regular_file(ply))
                throw std::runtime_error("scene_missing");
            if (!fs::is_regular_file(sidecar)) {
                if (view_transform.empty())
                    throw std::runtime_error("Open this splat in Spirula to choose its starting view on Frame.");
                sidecar = directory(id) / "view.xrSceneTransform.json";
                write(sidecar, view_transform);
            }
            if (!parse(read(sidecar)).is_object())
                throw std::runtime_error("invalid_scene_transform");
            char magic[4] = {};
            std::ifstream input(ply, std::ios::binary);
            input.read(magic, sizeof magic);
            if (std::string(magic, sizeof magic) != "ply\n")
                throw std::runtime_error("invalid_native_ply");
            std::vector<std::pair<std::string, fs::path>> files = {{stem + ".ply", ply}};
            files.emplace_back(stem + ".xrSceneTransform.json", sidecar);
            const auto collision = fs::path(ply).replace_extension(kCollisionMeshExtension);
            if (fs::is_regular_file(collision))
                files.emplace_back(stem + kCollisionMeshExtension, collision);
            JsonWriter manifest;
            manifest.object()
                .field("format", "arcturus-scene-bundle")
                .field("version", 1)
                .field("jobId", id)
                .field("entry", files.front().first)
                .key("levels")
                .array();
            for (const auto &f : files)
                manifest.object()
                    .field("file", f.first)
                    .field("bytes", (long long)fs::file_size(f.second))
                    .field("sha256", spirula::sha256_file(f.second.string()))
                    .end();
            manifest.end().end();
            const auto body = manifest.str();
            const auto part = directory(id) / "result.partial", output = directory(id) / "result.zip";
            update(id, "exporting", 1.0 / 3.0);
            mz_zip_archive archive{};
            if (!mz_zip_writer_init_file(&archive, part.string().c_str(), 0))
                throw std::runtime_error("bundle_open_failed");
            bool ok = mz_zip_writer_add_mem(&archive, "manifest.json", body.data(), body.size(), 0);
            for (const auto &f : files)
                ok = ok && mz_zip_writer_add_file(&archive, f.first.c_str(), f.second.string().c_str(), nullptr, 0, 0);
            ok = ok && mz_zip_writer_finalize_archive(&archive);
            mz_zip_writer_end(&archive);
            if (!ok)
                throw std::runtime_error("bundle_write_failed");
            spirula::replace_file(part, output);
            update(id, "exporting", 2.0 / 3.0);
            const auto hash = spirula::sha256_file(output.string());
            const auto bytes = fs::file_size(output);
            std::lock_guard lock(_mutex);
            for (auto &j : _jobs)
                if (j.id == id) {
                    j.state = j.cancel ? "cancelled" : "completed";
                    j.result_hash = hash;
                    j.result_bytes = bytes;
                    j.progress = 1;
                    j.eta = -1;
                    save(j);
                    break;
                }
        } catch (const std::exception &e) {
            fail(id, e.what());
        }
    });
}
} // namespace gui
