#pragma once

#include "sfm/core/Manifest.h"
#include "sfm/core/Pose.h"
#include <array>
#include <functional>
#include <map>
#include <set>

namespace sfm {

struct ArcturusCamera {
    std::string model = "opencv-fisheye";
    int width = 0, height = 0;
    std::vector<double> params;
};
struct ArcturusFrame {
    double time = 0;
    std::array<Pose, 2> world_from_camera;
    bool tracked = true;
};
struct ArcturusCapture {
    std::array<ArcturusCamera, 2> cameras;
    std::vector<ArcturusFrame> frames;
};

// False means an ordinary video; malformed identified Arcturus metadata throws.
bool read_arcturus_capture(const std::string &path, ArcturusCapture &capture,
                           const std::function<void()> &checkpoint = {},
                           const std::function<void(const ArcturusCapture &)> &on_identified = {});
bool append_arcturus_packet(const std::vector<uint8_t> &bytes, ArcturusCapture &capture);
ArcturusFrame parse_arcturus_frame(const std::string &json);
std::vector<ArcturusFrame> select_arcturus_frames(const ArcturusCapture &capture, int count);
std::vector<ArcturusFrame>
select_arcturus_keyframes(const ArcturusCapture &capture,
                          const std::array<std::vector<double>, 2> &times, int max_count,
                          double pose_tolerance, double fps = 0);
double arcturus_pose_tolerance(const ArcturusCapture& capture);
std::vector<ArcturusFrame> select_arcturus_import_frames(
    const ArcturusCapture& capture, std::array<std::vector<double>, 2> times,
    bool keyframes, int max_count, double fps, double clip_start, double clip_end);
// Level a +Z-forward camera pose in a +Z-up world, preserving its position.
Pose arcturus_xr_starting_pose(const Pose &world_from_camera, double display_degrees);
// XR start in model coordinates, with camera axes right, down, forward.
Pose level_xr_pose(const Pose &camera, Vec3 up);
std::string xr_scene_transform(const Pose &initial);
using ArcturusPoseMap = std::map<std::string, std::pair<Pose, double>>;
ArcturusPoseMap read_arcturus_poses(const std::string &images,
                                    std::set<std::string> *untracked = nullptr);
enum class ArcturusAlignment { NotApplicable, Aligned, VisualOnly };
ArcturusAlignment align_arcturus_dataset(const std::string &workspace, const std::string &images);
Manifest arcturus_manifest(const ArcturusCapture &capture, const std::string &prefix = "", int eye = 0);

} // namespace sfm
