// HttpServer.cpp -- see HttpServer.h.

#include "app/webviewer/HttpServer.h"

#include <algorithm>
#include <cctype>
#include <chrono>
#include <cstdio>
#include <cstring>
#include <fstream>
#include <stdexcept>

#ifdef _WIN32
  #include <winsock2.h>
  #include <ws2tcpip.h>
  #pragma comment(lib, "ws2_32.lib")
  typedef SOCKET socket_t;
  static const socket_t kInvalidSocket = INVALID_SOCKET;
  static void close_socket(socket_t s) { closesocket(s); }
  static int poll_sockets(pollfd* fds, size_t n, int timeout_ms) {
      return WSAPoll(fds, (ULONG)n, timeout_ms);
  }
  static bool socket_startup() {
      static bool done = false;
      if (!done) {
          WSADATA wsa;
          if (WSAStartup(MAKEWORD(2, 2), &wsa) != 0) return false;
          done = true;
      }
      return true;
  }
#else
  #include <arpa/inet.h>
  #include <netinet/in.h>
  #include <netinet/tcp.h>
  #include <poll.h>
  #include <sys/socket.h>
  #include <unistd.h>
  typedef int socket_t;
  static const socket_t kInvalidSocket = -1;
  static void close_socket(socket_t s) { ::close(s); }
  static int poll_sockets(pollfd* fds, size_t n, int timeout_ms) {
      return ::poll(fds, (nfds_t)n, timeout_ms);
  }
  static bool socket_startup() { return true; }
#endif


// ===========================================================================
// Request helpers
// ===========================================================================

double HttpRequest::get_double(const std::string& key, double def) const {
    auto it = query.find(key);
    if (it == query.end()) return def;
    try { return std::stod(it->second); } catch (...) { return def; }
}
int HttpRequest::get_int(const std::string& key, int def) const {
    auto it = query.find(key);
    if (it == query.end()) return def;
    try { return std::stoi(it->second); } catch (...) { return def; }
}
bool HttpRequest::get_bool(const std::string& key, bool def) const {
    auto it = query.find(key);
    if (it == query.end()) return def;
    const std::string& v = it->second;
    return v == "1" || v == "true" || v == "True" || v == "yes";
}

namespace {

std::string url_decode(const std::string& s) {
    std::string out;
    out.reserve(s.size());
    for (size_t i = 0; i < s.size(); i++) {
        if (s[i] == '+') { out += ' '; continue; }
        if (s[i] == '%' && i + 2 < s.size()) {
            auto hex = [](char c) -> int {
                if (c >= '0' && c <= '9') return c - '0';
                if (c >= 'a' && c <= 'f') return c - 'a' + 10;
                if (c >= 'A' && c <= 'F') return c - 'A' + 10;
                return -1;
            };
            int hi = hex(s[i+1]), lo = hex(s[i+2]);
            if (hi >= 0 && lo >= 0) {
                out += (char)((hi << 4) | lo);
                i += 2;
                continue;
            }
        }
        out += s[i];
    }
    return out;
}

enum class Head { Partial, Complete, Failed };

// One recv() on a socket poll() reported readable, so it cannot block. Only
// the request line is used; the rest of the head is read and discarded.
Head read_head(socket_t fd, std::string& head) {
    char buf[2048];
#ifdef _WIN32
    int n = recv(fd, buf, sizeof buf, 0);
#else
    ssize_t n = recv(fd, buf, sizeof buf, 0);
#endif
    if (n <= 0) return Head::Failed;
    head.append(buf, (size_t)n);
    if (head.find("\r\n\r\n") != std::string::npos) return Head::Complete;
    return head.size() > 65536 ? Head::Failed : Head::Partial;
}

bool send_all(socket_t fd, const void* data, size_t len) {
    const char* p = (const char*)data;
    while (len > 0) {
#ifdef _WIN32
        int n = send(fd, p, (int)len, 0);
#else
        ssize_t n = send(fd, p, len, MSG_NOSIGNAL);
#endif
        if (n <= 0) return false;
        p += n;
        len -= (size_t)n;
    }
    return true;
}

const char* status_text(int code) {
    switch (code) {
        case 200: return "OK";
        case 400: return "Bad Request";
        case 404: return "Not Found";
        case 500: return "Internal Server Error";
        default:  return "";
    }
}

void serve_request(socket_t client, const std::string &head, const std::map<std::string, HttpServer::Handler> &routes,
                   const HttpServer::Handler &inbox, const std::atomic<bool> &running) {
    HttpResponse resp;
    std::string range;
    // Request line: METHOD SP target SP version.
    size_t eol = head.find("\r\n");
    std::string line = head.substr(0, eol);
    size_t sp1 = line.find(' '), sp2 = line.rfind(' ');
    if (sp1 == std::string::npos || sp2 == sp1) {
        resp = HttpResponse::text(400, "bad request");
    } else {
        HttpRequest req;
        req.method = line.substr(0, sp1);
        std::string target = line.substr(sp1 + 1, sp2 - sp1 - 1);
        size_t qpos = target.find('?');
        req.path = url_decode(target.substr(0, qpos));
        if (qpos != std::string::npos) {
            std::string qs = target.substr(qpos + 1);
            size_t pos = 0;
            while (pos <= qs.size()) {
                size_t amp = qs.find('&', pos);
                std::string kv = qs.substr(
                    pos, amp == std::string::npos ? std::string::npos : amp - pos);
                size_t eq = kv.find('=');
                if (eq != std::string::npos)
                    req.query[url_decode(kv.substr(0, eq))] = url_decode(kv.substr(eq + 1));
                else if (!kv.empty())
                    req.query[url_decode(kv)] = "";
                if (amp == std::string::npos) break;
                pos = amp + 1;
            }
        }

        bool body_ok = true;
        if (inbox) {
            const size_t end = head.find("\r\n\r\n");
            size_t at = eol + 2;
            while (at < end) {
                const size_t next = head.find("\r\n", at);
                const auto line = head.substr(at, next - at);
                const auto colon = line.find(':');
                if (colon == std::string::npos) {
                    body_ok = false;
                    break;
                }
                auto key = line.substr(0, colon);
                std::transform(key.begin(), key.end(), key.begin(), [](unsigned char c) { return std::tolower(c); });
                auto value = line.substr(colon + 1);
                value.erase(0, value.find_first_not_of(" \t"));
                if (!req.headers.emplace(key, value).second) {
                    body_ok = false;
                    break;
                }
                at = next + 2;
            }
            size_t length = 0;
            try {
                if (req.headers.count("content-length")) {
                    const auto &value = req.headers.at("content-length");
                    if (value.empty() || value.find_first_not_of("0123456789") != std::string::npos)
                        throw std::runtime_error("bad length");
                    length = std::stoull(value);
                }
            } catch (...) {
                body_ok = false;
            }
            body_ok = body_ok && length <= 8 * 1024 * 1024 && !req.headers.count("transfer-encoding") &&
                      !req.headers.count("origin");
            if (body_ok) {
                if (req.headers.count("expect")) {
                    const std::string ready = "HTTP/1.1 100 Continue\r\n\r\n";
                    send_all(client, ready.data(), ready.size());
                }
                req.body.assign(head.begin() + end + 4, head.end());
                if (req.body.size() > length)
                    body_ok = false;
                while (body_ok && req.body.size() < length && running) {
                    char buf[65536];
                    const int n = recv(client, buf, (int)std::min(sizeof buf, length - req.body.size()), 0);
                    if (n <= 0) {
                        body_ok = false;
                        break;
                    }
                    req.body.insert(req.body.end(), buf, buf + n);
                }
                body_ok = body_ok && req.body.size() == length;
            }
        }
        if (req.headers.count("range"))
            range = req.headers.at("range");
        auto it = routes.find(req.path);
        if (!body_ok) {
            resp = HttpResponse::text(400, "invalid request");
        } else if (inbox) {
            try {
                resp = inbox(req);
            } catch (const std::exception &) {
                resp = HttpResponse::text(400, "invalid request");
            }
        } else if (req.method != "GET") {
            resp = HttpResponse::text(400, "GET only");
        } else if (it == routes.end()) {
            resp = HttpResponse::text(404, "not found");
        } else {
            try {
                resp = it->second(req);
            } catch (const std::exception& e) {
                std::fprintf(stderr, "[viewer] handler error: %s\n", e.what());
                resp = HttpResponse::text(500, e.what());
            }
        }
    }

    std::ifstream file;
    uint64_t bytes = resp.body.size();
    if (!resp.file.empty()) {
        file.open(resp.file, std::ios::binary | std::ios::ate);
        if (!file || file.tellg() < 0) {
            file.close();
            resp = HttpResponse::text(404, "missing result");
            bytes = resp.body.size();
        } else {
            bytes = (uint64_t)file.tellg();
            file.seekg(0);
        }
    }
    std::string extra;
    if (file.is_open()) {
        extra = "Accept-Ranges: bytes\r\n";
        if (!range.empty()) {
            const auto total = bytes;
            try {
                if (range.compare(0, 6, "bytes=") != 0)
                    throw std::runtime_error("range");
                const auto dash = range.find('-', 6);
                if (dash == std::string::npos || dash == 6)
                    throw std::runtime_error("range");
                const auto first = range.substr(6, dash - 6), last = range.substr(dash + 1);
                if (first.find_first_not_of("0123456789") != std::string::npos ||
                    last.find_first_not_of("0123456789") != std::string::npos)
                    throw std::runtime_error("range");
                const auto begin = std::stoull(first);
                const auto end = last.empty() ? total - 1 : std::min<uint64_t>(std::stoull(last), total - 1);
                if (!total || begin >= total || begin > end)
                    throw std::runtime_error("range");
                file.seekg(begin);
                bytes = end - begin + 1;
                resp.status = 206;
                extra += "Content-Range: bytes " + std::to_string(begin) + "-" + std::to_string(end) + "/" +
                         std::to_string(total) + "\r\n";
            } catch (...) {
                file.close();
                resp = HttpResponse::text(416, "range not satisfiable");
                bytes = resp.body.size();
                extra += "Content-Range: bytes */" + std::to_string(total) + "\r\n";
            }
        }
    }
    char hdr[512];
    int n = std::snprintf(hdr, sizeof hdr,
                          "HTTP/1.0 %d %s\r\nContent-Type: %s\r\nContent-Length: %zu\r\n"
                          "%s%sConnection: close\r\n\r\n",
                          resp.status, status_text(resp.status), resp.content_type.c_str(), (size_t)bytes,
                          extra.c_str(), inbox ? "" : "Access-Control-Allow-Origin: *\r\n");
    // A disconnected client ends this response without stopping the listener.
    if (send_all(client, hdr, (size_t)n)) {
        if (file.is_open()) {
            char chunk[65536];
            uint64_t offset = static_cast<uint64_t>(file.tellg());
            uint64_t reported = offset;
            if (resp.file_progress) resp.file_progress(offset, true);
            while (running && file && bytes) {
                file.read(chunk, std::min<uint64_t>(sizeof chunk, bytes));
                bytes -= file.gcount();
                if (file.gcount() <= 0 || !send_all(client, chunk, (size_t)file.gcount()))
                    break;
                offset += file.gcount();
                if (resp.file_progress && offset - reported >= 1024 * 1024) {
                    resp.file_progress(offset, true);
                    reported = offset;
                }
            }
            if (resp.file_progress) resp.file_progress(offset, false);
        } else if (!resp.body.empty())
            send_all(client, resp.body.data(), resp.body.size());
    }
}

}  // namespace


// ===========================================================================
// HttpServer
// ===========================================================================

void HttpServer::start(const std::string& host, int port) {
    if (!socket_startup())
        throw std::runtime_error("HttpServer: socket subsystem init failed");

    socket_t fd = ::socket(AF_INET, SOCK_STREAM, 0);
    if (fd == kInvalidSocket)
        throw std::runtime_error("HttpServer: socket() failed");

    int one = 1;
    setsockopt(fd, SOL_SOCKET, SO_REUSEADDR, (const char*)&one, sizeof one);

    sockaddr_in addr{};
    addr.sin_family = AF_INET;
    addr.sin_port = htons((uint16_t)port);
    if (host.empty() || host == "0.0.0.0") addr.sin_addr.s_addr = INADDR_ANY;
    else if (inet_pton(AF_INET, host.c_str(), &addr.sin_addr) != 1) {
        close_socket(fd);
        throw std::runtime_error("HttpServer: bad host " + host);
    }
    if (bind(fd, (sockaddr*)&addr, sizeof addr) != 0) {
        close_socket(fd);
        throw std::runtime_error("Could not open port " + std::to_string(port) +
                                 ". Another copy of Spirula may already be running. "
                                 "Close the other copy, then try again.");
    }
    if (listen(fd, 8) != 0) {
        close_socket(fd);
        throw std::runtime_error("HttpServer: listen() failed");
    }

    _listen_fd = (intptr_t)fd;
    _running = true;
    _thread = std::thread(&HttpServer::serve_loop, this);
}

void HttpServer::stop() {
    if (!_running.exchange(false)) return;
    // Never close a socket to wake the server thread: closing an fd another
    // thread is blocked on is undefined by POSIX, and on Linux accept() then
    // never returns. serve_loop() sees _running within one poll interval.
    if (_thread.joinable()) _thread.join();
    if (_listen_fd != -1) {
        close_socket((socket_t)_listen_fd);
        _listen_fd = -1;
    }
}

void HttpServer::serve_loop() {
    static constexpr int kPollMs = 100;   // worst-case delay before stop() is seen
    // Browsers open spare connections they may never send on, so a connection
    // is read only once readable, and dropped if it stays silent this long.
    static constexpr auto kIdleTimeout = std::chrono::seconds(10);
    static constexpr size_t kMaxPending = 32;

    struct Pending {
        socket_t fd;
        std::string head;
        std::chrono::steady_clock::time_point deadline;
    };
    std::vector<Pending> pending;
    std::vector<pollfd> fds;

    while (_running) {
        fds.clear();
        fds.push_back({(socket_t)_listen_fd, POLLIN, 0});
        for (const Pending& p : pending) fds.push_back({p.fd, POLLIN, 0});
        if (poll_sockets(fds.data(), fds.size(), kPollMs) < 0) continue;

        const auto now = std::chrono::steady_clock::now();
        size_t kept = 0;
        for (size_t i = 0; i < pending.size(); i++) {
            Pending& p = pending[i];
            bool done = now > p.deadline;
            if (fds[i + 1].revents) {
                Head h = read_head(p.fd, p.head);
                if (h == Head::Complete)
                    serve_request(p.fd, p.head, _routes, _inbox, _running);
                done = h != Head::Partial;
            }
            if (done) {
                close_socket(p.fd);
                continue;
            }
            if (kept != i) pending[kept] = std::move(p);
            kept++;
        }
        pending.resize(kept);

        if (fds[0].revents & POLLIN) {
            sockaddr_in peer{};
#ifdef _WIN32
            int peer_size = sizeof peer;
#else
            socklen_t peer_size = sizeof peer;
#endif
            socket_t client = accept((socket_t)_listen_fd, (sockaddr *)&peer, &peer_size);
            const uint32_t ip = ntohl(peer.sin_addr.s_addr);
            if (client != kInvalidSocket && _inbox &&
                !((ip >> 24) == 10 || (ip >> 24) == 127 || (ip >> 20) == 0xac1 || (ip >> 16) == 0xc0a8 ||
                  (ip >> 16) == 0xa9fe)) {
                close_socket(client);
                continue;
            }
            if (client != kInvalidSocket) {
                if (_inbox) {
#ifdef _WIN32
                    DWORD timeout = 2000;
#else
                    timeval timeout{2, 0};
#endif
                    setsockopt(client, SOL_SOCKET, SO_RCVTIMEO, (const char *)&timeout, sizeof timeout);
                    setsockopt(client, SOL_SOCKET, SO_SNDTIMEO, (const char *)&timeout, sizeof timeout);
                }
                if (pending.size() == kMaxPending) {
                    close_socket(pending.front().fd);
                    pending.erase(pending.begin());
                }
                pending.push_back(
                    {client, {}, std::chrono::steady_clock::now() + kIdleTimeout});
            }
        }
    }
    for (const Pending& p : pending) close_socket(p.fd);
}
