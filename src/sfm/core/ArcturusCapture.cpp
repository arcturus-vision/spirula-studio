#include "sfm/core/ArcturusCapture.h"
#include "data/Json.h"
#include "i18n/catalog/Arcturus.h"
#include "sfm/core/Telemetry.h"
#include <algorithm>
#include <cmath>
#include <limits>
#include <stdexcept>

namespace sfm {
namespace amsg = spirula::i18n::msg::arcturus;
namespace {
const JsonValue &field(const JsonValue &value, const char *name) {
    const auto *p = value.find(name);
    if (!p)
        throw std::runtime_error(spirula::i18n::format(amsg::missing_metadata, {name}));
    return *p;
}
double number(const JsonValue &value) {
    if (value.type != JsonValue::Type::Number || !std::isfinite(value.num))
        throw std::runtime_error(amsg::err_arcturus_metadata_contains_an_invalid_number.get());
    return value.num;
}
Vec3 vector(const JsonValue &value) {
    if (!value.is_array() || value.arr.size() != 3)
        throw std::runtime_error(amsg::err_arcturus_metadata_has_an_invalid_pose_vector.get());
    return {number(value.arr[0]), number(value.arr[1]), number(value.arr[2])};
}
Pose pose(const JsonValue &value) {
    if (value.is_array()) {
        std::vector<double> a;
        for (const auto &row : value.arr) {
            if (row.is_array())
                for (const auto &v : row.arr)
                    a.push_back(number(v));
            else
                a.push_back(number(row));
        }
        if (a.size() != 16 ||
            std::abs(a[12]) + std::abs(a[13]) + std::abs(a[14]) + std::abs(a[15] - 1) > 1e-6)
            throw std::runtime_error(amsg::err_arcturus_metadata_has_an_invalid_pose_matrix.get());
        return {{a[0], a[1], a[2], a[4], a[5], a[6], a[8], a[9], a[10]}, {a[3], a[7], a[11]}};
    }
    Vec3 x = vector(field(value, value.has("plus_x") ? "plus_x" : "plusX"));
    Vec3 z = vector(field(value, value.has("plus_z") ? "plus_z" : "plusZ"));
    if (x.norm() < 1e-8)
        throw std::runtime_error(amsg::err_arcturus_pose_has_a_zero_axis.get());
    x = x * (1.0 / x.norm());
    z = z - x * x.dot(z);
    if (z.norm() < 1e-8)
        throw std::runtime_error(amsg::err_arcturus_pose_axes_are_parallel.get());
    z = z * (1.0 / z.norm());
    const Vec3 y = z.cross(x);
    return {{x.x, y.x, z.x, x.y, y.y, z.y, x.z, y.z, z.z}, vector(field(value, "position"))};
}
ArcturusFrame frame(const JsonValue &raw) {
    ArcturusFrame f;
    f.time = number(field(raw, raw.has("playbackTimestampSec") ? "playbackTimestampSec" : "pts"));
    const auto &ex = field(raw, "extrinsics");
    const Pose stereo = pose(field(ex, "avcam1InAvcam0"));
    f.tracked = ex.has("avcam0InWorld");
    if (!f.tracked)
        return f;
    const Pose world_conversion{{1, 0, 0, 0, -1, 0, 0, 0, -1}, {0, 0, 0}};
    f.world_from_camera[0] = composePose(world_conversion, pose(field(ex, "avcam0InWorld")));
    f.world_from_camera[1] = composePose(f.world_from_camera[0], stereo);
    return f;
}
void calibration(const JsonValue &raw, ArcturusCapture &capture) {
    auto cameras = field(raw, "cameras").arr;
    if (cameras.size() != 2)
        throw std::runtime_error(amsg::err_arcturus_capture_requires_two_calibrated_cameras.get());
    std::sort(cameras.begin(), cameras.end(), [](const auto &a, const auto &b) {
        return a.get_double("track", 0) < b.get_double("track", 0);
    });
    for (size_t i = 0; i < 2; ++i) {
        const auto &camera = cameras[i];
        const auto &intr = camera.has("intrinsics") ? field(camera, "intrinsics") : camera;
        auto candidates = intr.is_array() ? intr.arr : std::vector<JsonValue>{intr};
        std::stable_sort(candidates.begin(), candidates.end(), [](const auto &a, const auto &b) {
            return (a.has("cameraModel") ? field(a, "cameraModel").as_string() : "") ==
                       "kb_polar_spline" &&
                   (b.has("cameraModel") ? field(b, "cameraModel").as_string() : "") !=
                       "kb_polar_spline";
        });
        bool found = false;
        for (const auto &c : candidates) {
            const std::string model =
                c.has("cameraModel") ? field(c, "cameraModel").as_string() : "";
            if (model != "kb" && model != "kb4" && model != "kb_polar_spline")
                continue;
            auto &dst = capture.cameras[i];
            dst.width = (int)number(field(c, c.has("width") ? "width" : "w"));
            dst.height = (int)number(field(c, c.has("height") ? "height" : "h"));
            for (const char *key : {"fx", "fy", "cx", "cy", "k1", "k2", "k3", "k4"})
                dst.params.push_back(number(field(c, key)));
            if (dst.width <= 0 || dst.height <= 0 || dst.params[0] <= 0 || dst.params[1] <= 0)
                throw std::runtime_error(
                    amsg::err_arcturus_camera_calibration_has_invalid_dimensions_or.get());
            if (model == "kb_polar_spline") {
                const auto &grid = field(c, "gridSize");
                if (!grid.is_array() || grid.arr.size() != 2 || number(grid.arr[0]) != 5 ||
                    number(grid.arr[1]) != 5)
                    throw std::runtime_error(amsg::polar_grid.get());
                dst.model = "kb-polar-spline";
                for (const char *key : {"nodeSpacingR", "scaledU", "scaledV"}) {
                    double v = number(field(c, key));
                    if (v <= 0)
                        throw std::runtime_error(amsg::polar_scale.get());
                    dst.params.push_back(v);
                }
                for (const char *key : {"sR", "sT"}) {
                    const auto &knots = field(c, key);
                    if (!knots.is_array() || knots.arr.size() != 25)
                        throw std::runtime_error(amsg::polar_coefficients.get());
                    for (const auto &v : knots.arr)
                        dst.params.push_back(number(v));
                }
            }
            found = true;
            break;
        }
        if (!found)
            throw std::runtime_error(amsg::err_arcturus_camera_has_no_public_kb4_calibration.get());
    }
}
} // namespace
ArcturusFrame parse_arcturus_frame(const std::string &json) { return frame(json_parse(json)); }

bool append_arcturus_packet(const std::vector<uint8_t> &bytes, ArcturusCapture &capture) {
    bool identified = false;
    std::string format, payload;
    for (size_t off = 0; off + 8 <= bytes.size();) {
        const size_t n = (size_t)bytes[off + 5] * ((bytes[off + 6] << 8) | bytes[off + 7]);
        const std::string key((const char *)bytes.data() + off, 4);
        if (key == "AVmf" || key == "AVmd")
            identified = true;
        if (n > bytes.size() - off - 8) {
            if (identified)
                throw std::runtime_error(amsg::err_truncated_arcturus_metadata_packet.get());
            return false;
        }
        if (key == "AVmf" || key == "AVmd") {
            identified = true;
            std::string s((const char *)bytes.data() + off + 8, n);
            while (!s.empty() && s.back() == 0)
                s.pop_back();
            (key == "AVmf" ? format : payload) = std::move(s);
        }
        off += 8 + ((n + 3) & ~size_t(3));
    }
    if (!identified)
        return false;
    if (format != "json/v1" || payload.empty())
        throw std::runtime_error(
            amsg::err_unsupported_or_incomplete_arcturus_metadata_envelope.get());
    auto raw = json_parse(payload);
    if (capture.frames.empty())
        calibration(raw, capture);
    capture.frames.push_back(frame(raw));
    return true;
}

bool read_arcturus_capture(const std::string &path, ArcturusCapture &capture,
                           const std::function<void()> &checkpoint,
                           const std::function<void(const ArcturusCapture &)> &on_identified) {
    if (checkpoint) checkpoint();
    capture = {};
    bool identified = false;
    std::string error;
    const bool ok = video_metadata_packets(
        path, "gpmd",
        [&](const std::vector<uint8_t> &bytes) {
            if (checkpoint) checkpoint();
            const bool recognized = append_arcturus_packet(bytes, capture);
            if (identified && !recognized)
                throw std::runtime_error(amsg::err_missing_arcturus_metadata_envelope.get());
            if (recognized && !identified && on_identified) on_identified(capture);
            identified = identified || recognized;
            return recognized;
        },
        error);
    if (checkpoint) checkpoint();
    if (!ok && identified)
        throw std::runtime_error(error);
    if (!identified)
        return false;
    std::sort(capture.frames.begin(), capture.frames.end(),
              [](const auto &a, const auto &b) { return a.time < b.time; });
    if (capture.frames.size() < 3 || capture.frames.back().time <= capture.frames.front().time)
        throw std::runtime_error(amsg::err_arcturus_capture_has_insufficient_tracked_frames.get());
    return true;
}
std::vector<ArcturusFrame> select_arcturus_frames(const ArcturusCapture &capture, int count) {
    const auto &frames = capture.frames;
    if (count < 3 || count > (int)frames.size())
        throw std::runtime_error(amsg::err_invalid_arcturus_frame_count.get());
    std::vector<ArcturusFrame> selected;
    for (int i = 0; i < count; ++i) {
        double t =
            frames.front().time + (frames.back().time - frames.front().time) * i / (count - 1);
        auto it = std::lower_bound(frames.begin(), frames.end(), t,
                                   [](const auto &f, double v) { return f.time < v; });
        if (it == frames.end())
            --it;
        if (it != frames.begin() && t - (it - 1)->time <= it->time - t)
            --it;
        if (!selected.empty() && it->time <= selected.back().time)
            throw std::runtime_error(
                amsg::err_arcturus_sampling_selected_duplicate_timestamps.get());
        selected.push_back(*it);
    }
    return selected;
}
std::vector<ArcturusFrame>
select_arcturus_keyframes(const ArcturusCapture &capture,
                          const std::array<std::vector<double>, 2> &times, int max_count,
                          double pose_tolerance, double fps) {
    if (!std::isfinite(fps) || fps < 0)
        throw std::runtime_error(amsg::keyframe_rate.get());
    for (const auto &eye : times)
        for (size_t i = 0; i < eye.size(); ++i)
            if (!std::isfinite(eye[i]) || (i && eye[i] <= eye[i - 1]))
                throw std::runtime_error(amsg::keyframe_times.get());
    std::vector<ArcturusFrame> paired;
    size_t right = 0;
    double last_pose = -std::numeric_limits<double>::infinity();
    for (double left : times[0]) {
        while (right < times[1].size() && times[1][right] < left - .001)
            ++right;
        if (right == times[1].size() || std::abs(times[1][right] - left) > .001)
            continue;
        const double time = (left + times[1][right++]) * .5;
        const auto &frames = capture.frames;
        if (frames.empty())
            throw std::runtime_error(amsg::keyframe_pose.get());
        auto it = std::lower_bound(frames.begin(), frames.end(), time,
                                   [](const auto &f, double t) { return f.time < t; });
        if (it == frames.end())
            --it;
        if (it != frames.begin() && time - (it - 1)->time <= it->time - time)
            --it;
        if (std::abs(it->time - time) <= pose_tolerance && it->time > last_pose) {
            paired.push_back(*it);
            last_pose = it->time;
        } else {
            paired.emplace_back().tracked = false;
        }
        paired.back().time = time;
    }
    if (fps > 0) {
        std::vector<ArcturusFrame> spaced;
        for (const auto& f : paired)
            if (spaced.empty() || f.time - spaced.back().time >= 1. / fps - 1e-9)
                spaced.push_back(f);
        paired = std::move(spaced);
    }
    const int count = max_count > 0 ? std::min(max_count, (int)paired.size()) : (int)paired.size();
    if (count < 3)
        throw std::runtime_error(amsg::keyframe_count.get());
    std::vector<ArcturusFrame> selected;
    for (int i = 0; i < count; ++i)
        selected.push_back(
            paired[(size_t)std::llround((double)i * (paired.size() - 1) / (count - 1))]);
    return selected;
}

double arcturus_pose_tolerance(const ArcturusCapture& capture) {
    std::vector<double> intervals;
    for (size_t i = 1; i < capture.frames.size(); ++i) {
        const double dt = capture.frames[i].time - capture.frames[i - 1].time;
        if (dt > 0) intervals.push_back(dt);
    }
    if (intervals.empty()) throw std::runtime_error(amsg::keyframe_pose.get());
    std::sort(intervals.begin(), intervals.end());
    return intervals[intervals.size() / 2] * .5;
}

std::vector<ArcturusFrame> select_arcturus_import_frames(
    const ArcturusCapture& capture, std::array<std::vector<double>, 2> times,
    bool keyframes, int max_count, double fps, double clip_start, double clip_end) {
    if (!std::isfinite(fps) || fps < 0 || !std::isfinite(clip_start) ||
        !std::isfinite(clip_end) || clip_start < 0 || clip_end < 0 ||
        (clip_end > 0 && clip_end <= clip_start))
        throw std::runtime_error(amsg::keyframe_rate.get());
    const auto outside = [&](double time) {
        return time < clip_start || (clip_end > 0 && time >= clip_end);
    };
    if (keyframes) {
        for (auto& eye : times)
            eye.erase(std::remove_if(eye.begin(), eye.end(), outside), eye.end());
        return select_arcturus_keyframes(capture, times, max_count,
                                        arcturus_pose_tolerance(capture), fps);
    }
    ArcturusCapture trimmed;
    for (const auto& frame : capture.frames)
        if (!outside(frame.time)) trimmed.frames.push_back(frame);
    if (trimmed.frames.size() < 3)
        throw std::runtime_error(amsg::err_invalid_arcturus_frame_count.get());
    int count = std::clamp((int)std::round(
        (trimmed.frames.back().time - trimmed.frames.front().time) * fps), 3, 500);
    if (max_count > 0) count = std::min(count, max_count);
    count = std::min(count, (int)trimmed.frames.size());
    return select_arcturus_frames(trimmed, count);
}

Manifest arcturus_manifest(const ArcturusCapture &capture, const std::string &prefix, int eye) {
    Manifest m;
    m.camera_mode = "folder";
    for (int i = 0; i < 2; ++i) {
        if (eye && eye != i + 1) continue;
        ManifestCamera c;
        c.prefix = prefix + (prefix.empty() ? "" : "/") + "cam" + std::to_string(i);
        c.model = capture.cameras[i].model;
        c.params = capture.cameras[i].params;
        m.cameras.push_back(c);
    }
    if (m.cameras.size() == 2)
        m.stereo_groups.push_back({{m.cameras[0].prefix, m.cameras[1].prefix}});
    return m;
}
} // namespace sfm
