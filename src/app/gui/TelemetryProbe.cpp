// TelemetryProbe.cpp -- see TelemetryProbe.h.

#include "app/gui/TelemetryProbe.h"
#include "app/FfmpegVideo.h"

#ifdef SS_TOOL_SFM
#include "sfm/core/Attitude.h"
#include "sfm/core/ArcturusCapture.h"
#include "sfm/core/Exif.h"
#include "sfm/core/Telemetry.h"
#endif

#include <algorithm>
#include <filesystem>
#include <functional>
#include <stdexcept>

namespace fs = std::filesystem;

namespace gui {

namespace {

#ifdef SS_TOOL_SFM
bool is_photo(const fs::path& p) {
    std::string e = p.extension().string();
    for (char& c : e) c = (char)std::tolower((unsigned char)c);
    return e == ".jpg" || e == ".jpeg" || e == ".tif" || e == ".tiff";
}
#endif

TelemetryInfo probe(const std::string& path, bool is_video, const std::string& ffmpeg,
                    const std::atomic<bool>& cancel,
                    const std::function<void(const TelemetryInfo&)>& publish) {
    TelemetryInfo out;
    out.video = is_video;
    out.done = true;
#ifdef SS_TOOL_SFM
    if (is_video) {
        try {
            sfm::ArcturusCapture capture;
            out.arcturus = sfm::read_arcturus_capture(path, capture, [&] {
                if (cancel.load()) throw std::runtime_error("cancelled");
            }, [&](const sfm::ArcturusCapture& first) {
                TelemetryInfo identified;
                identified.video = identified.arcturus = true;
                for (const auto& camera : first.cameras)
                    identified.arcturus_camera_models.push_back(camera.model);
                publish(identified);
            });
            if (out.arcturus) {
                out.arcturus_display_rotations = sfm::video_display_rotations(path);
                for (const auto& camera : capture.cameras)
                    out.arcturus_camera_models.push_back(camera.model);
                out.arcturus_capture = std::make_shared<const sfm::ArcturusCapture>(std::move(capture));
                auto keys = std::make_shared<std::array<std::vector<double>, 2>>();
                if (app::ffmpeg_stereo_keyframes(ffmpeg, path, *keys, cancel))
                    out.arcturus_keyframes = std::move(keys);
                return out;
            }
        } catch (const std::exception &) {
            return out;
        }
        sfm::Telemetry t;
        std::string err;
        out.lenses = (int)sfm::video_lenses(path).size();
        if (!sfm::telemetry_read(path, t, err)) return out;
        out.gyro = !t.gyro.empty();
        out.accel = !t.accel.empty();
        out.attitude = !t.orientation.empty() || !t.gravity.empty();
        out.gps = std::any_of(t.gps.begin(), t.gps.end(), sfm::gps_valid);
        if (t.carrier != sfm::TelemetryCarrier::None)
            out.carrier = sfm::telemetry_carrier_name(t.carrier);
        return out;
    }
    for (const auto& base : {fs::path(path), fs::path(path) / "images"}) {
        if (!fs::exists(base / ".arcturus-manifest.json") ||
            !fs::exists(base / ".arcturus-poses.txt")) continue;
        try {
            const auto manifest = sfm::manifest_read((base / ".arcturus-manifest.json").string());
            if (manifest.cameras.empty() || manifest.cameras.size() > 2) continue;
            for (const auto& camera : manifest.cameras)
                out.arcturus_camera_models.push_back(camera.model);
            std::set<std::string> untracked;
            sfm::read_arcturus_poses(base.string(), &untracked);
            std::set<fs::path> frames;
            for (const fs::path image : untracked) {
                // Both eyes share the frame name within each recording.
                frames.insert(image.parent_path().parent_path() / image.filename());
            }
            out.folder_frames_without_poses = static_cast<int>(frames.size());
            out.arcturus = true;
            return out;
        } catch (const std::exception&) {}
    }
    // Only the formats that can carry an EXIF position are counted, so a PNG
    // folder reads as "no GPS" rather than as a folder of files without one.
    std::error_code ec;
    for (fs::directory_iterator it(path, ec), end; !ec && it != end;
         it.increment(ec)) {
        if (!it->is_regular_file(ec) || !is_photo(it->path())) continue;
        out.photos++;
        if (sfm::readExif(it->path().string()).has_gps) out.with_gps++;
        if (sfm::readCameraAttitude(it->path().string()).valid) out.with_attitude++;
    }
#else
    (void)path;
    (void)ffmpeg;
    (void)publish;
    (void)cancel;
#endif
    return out;
}

}  // namespace

TelemetryProbe::~TelemetryProbe() {
    {
        std::lock_guard<std::mutex> lk(_mu);
        _quit = true;
    }
    _cv.notify_all();
    if (_worker.joinable()) _worker.join();
}

TelemetryInfo TelemetryProbe::get(const std::string& path, bool is_video, const std::string& ffmpeg) {
    if (path.empty()) return {};
    std::unique_lock<std::mutex> lk(_mu);
    const std::string key = path + "\n" + ffmpeg;
    auto it = _known.find(key);
    if (it != _known.end()) return it->second;
    TelemetryInfo pending;
    pending.video = is_video;
    _known[key] = pending;
    _queue.push_back({path, is_video, ffmpeg});
    if (!_worker.joinable()) _worker = std::thread([this] { run(); });
    lk.unlock();
    _cv.notify_one();
    return pending;
}

ArcturusSelection TelemetryProbe::selection(const TelemetryInfo& info, bool keyframes, int limit,
                                            double fps, double start, double end) {
    ArcturusSelection result;
    result.frames_without_poses = info.folder_frames_without_poses;
#ifdef SS_TOOL_SFM
    if (!info.arcturus_capture || (keyframes && !info.arcturus_keyframes)) return result;
    const auto* capture = info.arcturus_capture.get();
    const SelectionKey key{keyframes, limit, fps, start, end};
    const auto it = _selections.find(capture);
    if (it != _selections.end() && it->second.first == key) return it->second.second;
    try {
        const auto frames = sfm::select_arcturus_import_frames(
            *capture, keyframes ? *info.arcturus_keyframes : std::array<std::vector<double>, 2>{},
            keyframes, limit, fps, start, end);
        result.pairs = static_cast<int>(frames.size());
        result.frames_without_poses = static_cast<int>(std::count_if(frames.begin(), frames.end(),
            [](const sfm::ArcturusFrame& f) { return !f.tracked; }));
    } catch (const std::exception& e) {
        result.error = e.what();
    }
    _selections[capture] = {key, result};
#else
    (void)keyframes; (void)limit; (void)fps; (void)start; (void)end;
#endif
    return result;
}

void TelemetryProbe::run() {
    for (;;) {
        std::string path, ffmpeg;
        bool is_video = false;
        {
            std::unique_lock<std::mutex> lk(_mu);
            _cv.wait(lk, [this] { return _quit || !_queue.empty(); });
            if (_quit) return;
            std::tie(path, is_video, ffmpeg) = _queue.front();
            _queue.pop_front();
        }
        // Outside the lock: reading a multi-gigabyte video's sample table is
        // seconds, and the panel asks about every other row while it happens.
        TelemetryInfo info = probe(path, is_video, ffmpeg, _quit, [&](const TelemetryInfo& identified) {
            std::lock_guard<std::mutex> lk(_mu);
            _known[path + "\n" + ffmpeg] = identified;
        });
        std::lock_guard<std::mutex> lk(_mu);
        _known[path + "\n" + ffmpeg] = std::move(info);
    }
}

}  // namespace gui
