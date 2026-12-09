#pragma once

// What the sensors in a chosen input actually hold, read off the GUI thread.
//
// A video carries its IMU and GPS in a track (sfm/core/Telemetry.h); a folder
// of photographs carries GPS in each file's EXIF and, from a drone, the camera
// attitude in its XMP (sfm/core/Attitude.h). The panel asks about a path
// on every frame it draws the row, so the first ask queues the read and every
// later one returns whatever is known by then.

#include <condition_variable>
#include <array>
#include <atomic>
#include <memory>
#include <tuple>
#include <deque>
#include <map>
#include <mutex>
#include <string>
#include <thread>
#include <utility>
#include <vector>

namespace sfm { struct ArcturusCapture; }

namespace gui {

struct TelemetryInfo {
    bool done = false;      // false while the read is still queued or running
    bool video = false;
    bool arcturus = false;
    int folder_frames_without_poses = 0;
    std::shared_ptr<const sfm::ArcturusCapture> arcturus_capture;
    std::shared_ptr<const std::array<std::vector<double>, 2>> arcturus_keyframes;
    std::vector<std::string> arcturus_camera_models;
    std::vector<double> arcturus_display_rotations;
    // A video's streams, and the carrier they came in ("" when none did).
    bool gyro = false, accel = false, attitude = false, gps = false;
    std::string carrier;
    int lenses = 0;         // lenses the file states a calibration for
    // A photo folder: files carrying a position, and an attitude, out of
    // those read.
    int with_gps = 0, with_attitude = 0, photos = 0;

    bool any() const {
        return gyro || accel || attitude || gps || with_gps || with_attitude;
    }
};

struct ArcturusSelection {
    int pairs = 0;
    int frames_without_poses = 0;
    std::string error;
};

class TelemetryProbe {
public:
    ~TelemetryProbe();

    // What is known about `path`, queueing the read on the first call.
    TelemetryInfo get(const std::string& path, bool is_video, const std::string& ffmpeg = "ffmpeg");

    ArcturusSelection selection(const TelemetryInfo& info, bool keyframes, int limit,
                                double fps, double start, double end);

private:
    // Only the UI thread queries selections. The probe retains each completed capture.
    using SelectionKey = std::tuple<bool, int, double, double, double>;
    std::map<const sfm::ArcturusCapture*, std::pair<SelectionKey, ArcturusSelection>> _selections;
    void run();

    std::mutex _mu;
    std::condition_variable _cv;
    std::map<std::string, TelemetryInfo> _known;
    std::deque<std::tuple<std::string, bool, std::string>> _queue;
    std::thread _worker;
    std::atomic<bool> _quit{false};
};

}  // namespace gui
