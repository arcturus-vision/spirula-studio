#pragma once

#include "app/webviewer/HttpServer.h"
#include <atomic>
#include <chrono>
#include "dense/WorkerPool.h"
#include <filesystem>
#include <mutex>
#include <optional>
#include <string>
#include <thread>
#include <vector>

namespace gui {

// Transport and durable receipts only. GuiApp owns reconstruction and training.
class DesktopInbox {
  public:
    struct Job {
        std::string id, title, hash, state = "receiving", stage, error, stage_detail;
        std::string mode = "automatic", result_hash, model_path, recipient;
        uint64_t bytes = 0, result_bytes = 0, queue_order = 0;
        std::optional<uint64_t> sent_bytes;
        int iterations = 30000, max_frames = 500;
        double fps = 2, progress = -1, eta = -1;
        bool cancel = false, transferring = false;
        bool in_progress() const { return state == "receiving" || state == "queued" || state == "processing"; }
        bool delivery_pending() const { return state == "processing" || state == "completed"; }
    };
    struct Frame {
        std::string id, name;
        std::chrono::steady_clock::time_point seen;
    };
    static bool automatic_in_progress(const std::vector<Job> &jobs);
    std::vector<Frame> frames() const;
    void send(const std::string &frame, const std::string &title, const std::filesystem::path &model, std::string view_transform);
    ~DesktopInbox();
    void start(const std::filesystem::path &root, int port = 9487, int discovery_port = 9488);
    void stop();
    void busy(bool value) { _busy = value; }
    bool busy() const { return _busy; }
    void home_required(bool value) { _home_required = value; }
    bool home_required() const { return _home_required; }
    bool running() const { return _running; }
    bool accepting() const { return _accepting; }
    void accepting(bool value) { _accepting = value; }
    std::vector<Job> jobs() const;
    std::optional<Job> claim(const std::string &id = "", bool automatic_only = false);
    void return_to_queue(const std::string& id);
    void update(const std::string &id, const std::string &stage, double progress = -1, double eta = -1,
                const std::string &stage_detail = {});
    bool cancelled(const std::string &id) const;
    void fail(const std::string &id, const std::string &reason, bool cancelled = false);
    void ready_to_send(const std::string &id, const std::filesystem::path &model);
    void complete(const std::string &id, const std::filesystem::path &model, std::string view_transform);
    std::filesystem::path directory(const std::string &id) const { return _root / id; }

  private:
    bool admission_busy() const; // Caller holds _mutex.
    HttpResponse handle(const HttpRequest &request);
    void discover(int port, int discovery_port);
    void save(const Job &job);
    std::string view(const Job &job) const;
    std::filesystem::path _root;
    std::string _identity, _name;
    mutable std::mutex _mutex;
    std::vector<Job> _jobs;
    std::vector<Frame> _frames;
    HttpServer _server;
    std::atomic<bool> _running{false}, _accepting{false}, _busy{false}, _home_required{false};
    std::thread _discovery;
    std::optional<spirula::dense::WorkerPool> _exports;
    intptr_t _udp = -1;
};
} // namespace gui
