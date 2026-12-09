#include "data/Json.h"
#include "sfm/core/ArcturusCapture.h"
#include "sfm/feature/TrackingSelection.h"
#include "sfm/core/Model.h"
#include "sfm/ba/CpuCamera.h"
#include "sfm/core/Telemetry.h"
#include <chrono>
#include <cmath>
#include <filesystem>
#include <fstream>
#include <iomanip>
#include <iostream>
#include <stdexcept>

void require(bool ok, const char *why) {
    if (!ok)
        throw std::runtime_error(why);
}
std::vector<uint8_t> packet(const std::string &format, const std::string &payload) {
    std::vector<uint8_t> out;
    auto add = [&](const std::string &key, const std::string &value) {
        out.insert(out.end(), key.begin(), key.end());
        out.insert(out.end(), {'c', 1, (uint8_t)(value.size() >> 8), (uint8_t)value.size()});
        out.insert(out.end(), value.begin(), value.end());
        while (out.size() % 4)
            out.push_back(0);
    };
    add("AVmf", format);
    add("AVmd", payload);
    return out;
}
void polar_test() {
    sfm::Camera c;
    c.model = sfm::CamModel::KBPolarSpline;
    c.fx = 1480;
    c.fy = 1484;
    c.cx = 1390;
    c.cy = 1222;
    c.k1 = -.04;
    c.k2 = -.16;
    c.k3 = .11;
    c.k4 = -.023;
    c.polar[0] = 249;
    c.polar[1] = .8;
    c.polar[2] = 1.1;
    for (int i = 0; i < 50; ++i)
        c.polar[3 + i] = .2 * ((i * 7) % 13 - 6);
    double packed[61], ba[61];
    sfm::packColmap(c, packed);
    sfm::Camera copy;
    copy.model = c.model;
    sfm::unpackColmap(copy, packed);
    require(copy.polar == c.polar, "polar serialization");
    sfm::packIntrinsics(c, ba);
    sfm::unpackIntrinsics(copy, ba);
    require(copy.polar == c.polar, "polar BA serialization");
    require(sfm::camNumFreeParams(c.model, true, true) == 2,
            "polar spline and principal point fixed");
    for (double x : {-1.4, -.7, 0., .7, 1.4})
        for (double y : {-1., -.000001, 0., .000001, 1.}) {
            sfm::Vec3 ray{x, y, 1};
            auto uv = c.project(ray);
            auto back = c.bearing(uv);
            require((back - ray * (1. / ray.norm())).norm() < 1e-9, "polar ray round trip");
            double xyz[3] = {x, y, 1}, q[2];
            bacpu::KBPolarSplineModel::project(ba, xyz, q);
            require(std::hypot(q[0] - uv.x, q[1] - uv.y) < 1e-8, "polar BA projection");
            double obs[2] = {0, 0}, residual[2], dp[2][3], di[122];
            bacpu::projectJacobian<bacpu::KBPolarSplineModel>(ba, xyz, obs, residual, dp, di);
            for (int k = 0; k < 2; ++k) {
                double plus[61], minus[61], a[2], b[2];
                std::copy(ba, ba + 61, plus);
                std::copy(ba, ba + 61, minus);
                plus[k] += 1e-3;
                minus[k] -= 1e-3;
                bacpu::KBPolarSplineModel::project(plus, xyz, a);
                bacpu::KBPolarSplineModel::project(minus, xyz, b);
                for (int row = 0; row < 2; ++row)
                    require(std::abs(di[row * 61 + k] - (a[row] - b[row]) / 2e-3) < 1e-6,
                            "polar focal Jacobian");
            }
            for (int k = 0; k < 3; ++k) {
                double plus[3] = {x, y, 1}, minus[3] = {x, y, 1}, a[2], b[2];
                plus[k] += 1e-6;
                minus[k] -= 1e-6;
                bacpu::KBPolarSplineModel::project(ba, plus, a);
                bacpu::KBPolarSplineModel::project(ba, minus, b);
                for (int row = 0; row < 2; ++row)
                    require(std::abs(dp[row][k] - (a[row] - b[row]) / 2e-6) < 1e-3,
                            "polar BA Jacobian");
            }
        }
    double zero[50]{}, out[2];
    polar_spline::shift(2.3, -1.7, zero, out);
    require(out[0] == 0 && out[1] == 0, "zero spline identity");
    for (int i = 0; i < 25; ++i)
        zero[i] = 2;
    polar_spline::shift(3., 0., zero, out);
    require(std::abs(out[0] - 2) < 1e-12 && std::abs(out[1]) < 1e-12, "radial knot direction");
    polar_spline::shift(0., 3., zero, out);
    require(std::abs(out[0]) < 1e-12 && std::abs(out[1] - 2) < 1e-12, "angular knot rotation");
}

void tracking_selection_test() {
    std::vector<std::string> names;
    sfm::ArcturusPoseMap targets;
    for (int eye = 0; eye < 2; ++eye)
        for (int i = 0; i < 40; ++i) {
            const std::string name = "cam" + std::to_string(eye) + "/" +
                                     std::to_string(1000 + i) + ".jpg";
            names.push_back(name);
            const double a = i * .2;
            targets[name] = {{sfm::mat3Identity(), {std::cos(a), 0., std::sin(a)}}, 0.};
        }
    const auto stereo = sfm::stereoSelection(names, {{{"cam0", "cam1"}}});
    const auto selected = sfm::trackingSelection(names, stereo, targets);
    require(selected.usable && !selected.audit.empty(), "tracking shortlist and independent audit");
    require(selected.pairs == sfm::trackingSelection(names, stereo, targets).pairs,
            "deterministic tracking shortlist");
    for (uint32_t i = 0; i < 40; ++i)
        require(std::binary_search(selected.pairs.begin(), selected.pairs.end(),
                                   std::make_pair(i, i + 40)), "both-eye same-time matching");
    for (int eye = 0; eye < 2; ++eye) {
        const std::vector<std::string> mono(names.begin() + 40 * eye, names.begin() + 40 * (eye + 1));
        const auto mono_selection = sfm::trackingSelection(mono, sfm::stereoSelection(mono, {}), targets);
        require(mono_selection.usable && !mono_selection.audit.empty(),
                "either single eye supports pose-guided selection");
        for (const auto& pair : mono_selection.pairs)
            require(pair.first < mono.size() && pair.second < mono.size(), "single-eye pair bounds");
    }
    sfm::ArcturusCapture capture;
    for (int eye = 1; eye <= 2; ++eye) {
        const auto manifest = sfm::arcturus_manifest(capture, "clip", eye);
        require(manifest.cameras.size() == 1 && manifest.stereo_groups.empty() &&
                manifest.cameras[0].prefix == "clip/cam" + std::to_string(eye - 1),
                "single-eye manifest preserves the selected camera identity");
    }
    targets.erase(names[0]);
    require(!sfm::trackingSelection(names, stereo, targets).usable, "missing tracking falls back");
    targets[names[0]] = {{sfm::mat3Identity(), {1., 0., 0.}}, 0.};
    std::atomic<bool> cancel{true};
    sfm::cancel::set_token(&cancel);
    bool cancelled = false;
    try { (void)sfm::trackingSelection(names, stereo, targets); }
    catch (const sfm::Cancelled&) { cancelled = true; }
    sfm::cancel::set_token(nullptr);
    require(cancelled, "tracking selection cancellation");
    sfm::MatchesDatabase db;
    for (const auto& name : names) db.images.push_back({name, 100});
    for (const auto& edge : selected.pairs) {
        sfm::TwoViewMatches p;
        p.image1 = edge.first; p.image2 = edge.second; p.matches.resize(50);
        db.pairs.push_back(p);
    }
    require(sfm::trackingGraphHealthy(db, selected), "healthy verified tracking graph");
    auto weak = db;
    weak.pairs.erase(std::remove_if(weak.pairs.begin(), weak.pairs.end(), [](const auto& p) {
        return p.image1 == 0 || p.image2 == 0 || p.image1 == 1 || p.image2 == 1;
    }), weak.pairs.end());
    require(!sfm::trackingGraphHealthy(weak, selected), "weak or disconnected graph expands");
    for (auto& p : db.pairs)
        if (selected.audit.count({p.image1, p.image2})) p.matches.resize(200);
    require(!sfm::trackingGraphHealthy(db, selected), "strong missed audit links expand");
}

void alignment_test(unsigned tracked_images) {
    namespace fs = std::filesystem;
    const auto root = fs::temp_directory_path() /
                      ("spirula-arcturus-test-" +
                       std::to_string(std::chrono::steady_clock::now().time_since_epoch().count()));
    fs::create_directories(root / "images");
    fs::create_directories(root / "sparse/0");
    sfm::Reconstruction m;
    sfm::Camera c;
    c.id = 1;
    c.width = 100;
    c.height = 100;
    c.model = sfm::CamModel::OpenCVFisheye;
    c.fx = 60;
    c.fy = 61;
    c.cx = 48;
    c.cy = 49;
    m.cameras[1] = c;
    sfm::Sim3 truth{2.5, sfm::angleAxisToRotation({.2, .3, -.4}), {4, -2, 8}};
    const sfm::Vec3 centers[] = {{0, 0, 0}, {1, 0, 0}, {0, 0, 1}, {1, .2, 1}};
    std::ofstream poses(root / "images/.arcturus-poses.txt");
    poses << "fixture\n" << std::setprecision(17);
    for (uint32_t i = 0; i < 4; ++i) {
        sfm::Image image;
        image.id = i + 1;
        image.camera_id = 1;
        image.registered = true;
        image.name = "cam0/" + std::to_string(i) + ".jpg";
        image.pose = {sfm::mat3Identity(), centers[i] * -1};
        m.images[image.id] = image;
        auto target = sfm::transformPoint(truth, centers[i]);
        if (i >= tracked_images) {
            poses << "untracked " << image.name << '\n';
            continue;
        }
        poses << image.name << " -90";
        for (double v : truth.R)
            poses << ' ' << v;
        poses << ' ' << target.x << ' ' << target.y << ' ' << target.z << '\n';
    }
    poses.close();
    sfm::Point3D point;
    point.xyz = {.5, 1, 2};
    m.points3D[1] = point;
    m.writeBinary((root / "sparse/0").string());
    const auto alignment = sfm::align_arcturus_dataset(root.string(), (root / "images").string());
    if (tracked_images == 0) {
        require(alignment == sfm::ArcturusAlignment::VisualOnly &&
                !fs::exists(root / "scene.xrSceneTransform.json"), "visual-only reconstruction completed without an XR pose");
        const auto visual = sfm::Reconstruction::readBinary((root / "sparse/0").string());
        require((visual.points3D.at(1).xyz - point.xyz).norm() < 1e-10, "visual gauge preserved");
        fs::remove_all(root);
        return;
    }
    require(alignment == sfm::ArcturusAlignment::Aligned, "mixed capture aligns to tracking");
    std::ifstream gauge(root / "sparse/0/gauge.txt");
    const std::string gauge_text((std::istreambuf_iterator<char>(gauge)), {});
    gauge.close();
    require(gauge_text.find("up_axis 0 0 1\n") != std::string::npos, "Spirula navigation up");
    auto aligned = sfm::Reconstruction::readBinary((root / "sparse/0").string());
    auto z_up = [](const sfm::Vec3 &p) { return sfm::Vec3{p.x, p.z, -p.y}; };
    require((aligned.points3D.at(1).xyz - z_up(sfm::transformPoint(truth, point.xyz))).norm() < 1e-7,
            "metric points");
    for (uint32_t i = 0; i < 4; ++i)
        require((sfm::cameraCenter(aligned.images.at(i + 1).pose) -
                 z_up(sfm::transformPoint(truth, centers[i])))
                        .norm() < 1e-7,
                "metric cameras");
    auto json = json_parse_file((root / "scene.xrSceneTransform.json").string());
    const auto &matrix = json.find("transform")->arr;
    require(matrix[0].arr[1].num == 0 && matrix[1].arr[1].num == 0 && matrix[2].arr[1].num == -1,
            "XR camera down points along scene -Z");
    const auto expected_forward = z_up({truth.R[2], 0, truth.R[8]}).normalized();
    const sfm::Vec3 forward{matrix[0].arr[2].num, matrix[1].arr[2].num, matrix[2].arr[2].num};
    require((forward - expected_forward).norm() < 1e-7,
            "XR heading preserved in the new frame");
    require(fs::exists(root / ".arcturus-raw-sparse/images.bin"), "raw reconstruction retained");
    require(fs::exists(root / ".arcturus-aligned"), "successful alignment marked");
    m.points3D.clear();
    m.writeBinary((root / "sparse/0").string());
    bool rejected = false;
    try {
        sfm::align_arcturus_dataset(root.string(), (root / "images").string());
    } catch (const std::exception &) {
        rejected = true;
    }
    require(rejected && !fs::exists(root / ".arcturus-aligned"),
            "failed retry invalidates prior completion");
    fs::remove_all(root);
}
int main(int argc, char **argv) {
    try {
        polar_test();
        tracking_selection_test();
        if (argc == 4 && std::string(argv[1]) == "--align") {
            sfm::align_arcturus_dataset(argv[2], argv[3]);
            std::cout << "Native Arcturus alignment complete\n";
            return 0;
        }
        const std::string pose = R"({"plusX":[1,0,0],"plusZ":[0,0,1],"position":[1,2,3]})";
        const std::string stereo = R"({"plus_x":[1,0,0],"plus_z":[0,0,1],"position":[0.06,0,0]})";
        auto f =
            sfm::parse_arcturus_frame("{\"pts\":0.5,\"extrinsics\":{\"avcam0InWorld\":" + pose +
                                      ",\"avcam1InAvcam0\":" + stereo + "}}");
        require(f.time == .5, "legacy timestamp");
        require((f.world_from_camera[0].t - sfm::Vec3{1, -2, -3}).norm() < 1e-10, "world axes");
        require((f.world_from_camera[1].t - sfm::Vec3{1.06, -2, -3}).norm() < 1e-10,
                "stereo baseline");
        require(f.world_from_camera[0].R[4] == -1 && f.world_from_camera[0].R[8] == -1,
                "orientation");
        bool rejected = false;
        try {
            sfm::parse_arcturus_frame(R"({"pts":null})");
        } catch (...) {
            rejected = true;
        }
        require(rejected, "missing metadata rejection");
        sfm::ArcturusCapture synthetic;
        for (int i = 0; i < 10; ++i) {
            f.time = i * .1;
            synthetic.frames.push_back(f);
        }
        auto picked = sfm::select_arcturus_frames(synthetic, 3);
        require(picked.size() == 3 && picked.front().time == 0 && picked.back().time == .9,
                "full duration sampling");
        rejected = false;
        try {
            sfm::select_arcturus_frames(synthetic, 11);
        } catch (...) {
            rejected = true;
        }
        require(rejected, "oversampling rejection");
        std::array<std::vector<double>, 2> keys{{{0., .2, .5, .9}, {0., .200001, .4, .5, .9}}};
        auto key_picked = sfm::select_arcturus_keyframes(synthetic, keys, 0, .05);
        require(key_picked.size() == 4 && key_picked[2].time == .5,
                "paired keyframes ignore unmatched eye frames");
        auto spaced = sfm::select_arcturus_keyframes(synthetic, keys, 0, .05, 2.5);
        require(spaced.size() == 3 && spaced[1].time == .5 && spaced[2].time == .9,
                "FPS limits eligible stereo keyframes without substituting ordinary frames");
        rejected = false;
        try {
            sfm::select_arcturus_keyframes(synthetic, keys, 0, .05, 1.);
        } catch (...) { rejected = true; }
        require(rejected, "insufficient keyframes at requested FPS never silently oversample");
        key_picked = sfm::select_arcturus_keyframes(synthetic, keys, 3, .05);
        require(key_picked.size() == 3 && key_picked.front().time == 0 &&
                    key_picked.back().time == .9,
                "keyframe limit covers the recording");
        rejected = false;
        try {
            sfm::select_arcturus_keyframes(synthetic, {{{0., .3}, {0., .3}}}, 0, .05);
        } catch (...) {
            rejected = true;
        }
        require(rejected, "too few paired keyframes rejected");
        auto gap = synthetic;
        gap.frames[5].tracked = false;
        auto mixed = sfm::select_arcturus_keyframes(gap, keys, 0, .05);
        require(mixed.size() == 4 && !mixed[2].tracked && mixed[2].time == .5 &&
                mixed.front().tracked && mixed.back().tracked, "untracked keyframes stay in the reconstruction");
        mixed = sfm::select_arcturus_keyframes(synthetic, {{{0., .25, .9}, {0., .25, .9}}}, 0, .01);
        require(!mixed[1].tracked && mixed[1].time == .25, "no substitute pose across a metadata gap");
        sfm::ArcturusCapture long_capture;
        for (int i = 0; i < 101; ++i) {
            sfm::ArcturusFrame sample;
            sample.time = i * .1;
            long_capture.frames.push_back(sample);
        }
        std::array<std::vector<double>, 2> long_keys;
        for (int eye = 0; eye < 2; ++eye)
            for (int i = 0; i <= 10; ++i) long_keys[eye].push_back(i);
        auto trimmed = sfm::select_arcturus_import_frames(long_capture, long_keys, true, 0, 0, 2, 7);
        require(trimmed.size() == 5 && trimmed.front().time == 2 && trimmed.back().time == 6,
                "trim includes start and excludes end before keyframe sampling");
        trimmed = sfm::select_arcturus_import_frames(long_capture, long_keys, true, 0, .5, 2, 7);
        require(trimmed.size() == 3 && trimmed[1].time == 4 && trimmed.back().time == 6,
                "trimmed keyframes obey FPS");
        trimmed = sfm::select_arcturus_import_frames(long_capture, long_keys, true, 3, 0, 2, 7);
        require(trimmed.size() == 3 && trimmed[1].time == 4 && trimmed.back().time == 6,
                "frame cap distributes trimmed keyframes");
        trimmed = sfm::select_arcturus_import_frames(long_capture, {}, false, 0, 2, 2, 7);
        require(trimmed.size() == 10 && trimmed.front().time == 2 && trimmed.back().time < 7,
                "uniform selection uses only trimmed tracking samples");
        trimmed = sfm::select_arcturus_import_frames(long_capture, long_keys, true, 0, 0, 8, 0);
        require(trimmed.size() == 3 && trimmed.back().time == 10, "open-ended trim");
        for (bool keyframes : {false, true}) {
            rejected = false;
            try { sfm::select_arcturus_import_frames(long_capture, long_keys, keyframes, 0, 2, 20, 21); }
            catch (...) { rejected = true; }
            require(rejected, "empty trims are rejected without expanding outside the selection");
        }
        rejected = false;
        try { sfm::select_arcturus_import_frames(long_capture, long_keys, true, 0, 0, 2, 4); }
        catch (...) { rejected = true; }
        require(rejected, "too few trimmed keyframes rejected");
        {
            const sfm::Pose tilted{sfm::angleAxisToRotation({.4, 0, .2}), {3, 5, 7}};
            auto start = sfm::level_xr_pose(tilted, {0, -1, 0});
            require(start.R[4] == 1 && std::abs(start.R[5]) < 1e-10 &&
                    (start.t - tilted.t).norm() == 0 && std::abs(sfm::det3(start.R)-1) < 1e-10,
                    "Frame starts level at the viewer position in a -Y-up scene");
        }
        for (double pitch : {0., .4, 1.5707963267948966, -1.5707963267948966}) {
            for (double display : {0., 90., 180., -90.}) {
                sfm::Pose camera{sfm::angleAxisToRotation({pitch - 1.5707963267948966, 0, 0}), {1, 2, 3}};
                auto initial = sfm::arcturus_xr_starting_pose(camera, display);
                require((initial.t - camera.t).norm() < 1e-10, "starting position");
                require(initial.R[6] == 0 && initial.R[7] == -1 && initial.R[8] == 0,
                        "level starting rotation");
                require(std::abs(sfm::det3(initial.R) - 1) < 1e-10, "proper starting rotation");
            }
        }
        rejected = false;
        try {
            sfm::arcturus_xr_starting_pose({sfm::mat3Identity(), {}}, 45);
        } catch (...) {
            rejected = true;
        }
        require(rejected, "non-quarter display rotation rejection");
        const std::string intrinsics =
            R"({"cameraModel":"kb4","width":2464,"height":2464,"fx":1482,"fy":1485,"cx":1389,"cy":1221,"k1":-0.04,"k2":-0.1,"k3":0.02,"k4":0.01})";
        const std::string raw = "{\"pts\":0,\"cameras\":[{\"track\":0,\"intrinsics\":[" +
                                intrinsics + "]},{\"track\":1,\"intrinsics\":[" + intrinsics +
                                "]}],\"extrinsics\":{\"avcam0InWorld\":" + pose +
                                ",\"avcam1InAvcam0\":" + stereo + "}}";
        sfm::ArcturusCapture parsed;
        auto no_pose = raw;
        const std::string world_field = "\"avcam0InWorld\":" + pose + ",";
        no_pose.erase(no_pose.find(world_field), world_field.size());
        require(sfm::append_arcturus_packet(packet("json/v1", no_pose), parsed) &&
                !parsed.frames.front().tracked, "first sample can lack world tracking");
        require(sfm::append_arcturus_packet(packet("json/v1", raw), parsed) &&
                parsed.frames.back().tracked, "tracking resumes in the same capture");
        require(parsed.frames.size() == 2 && parsed.cameras[0].params.size() == 8,
                "complete metadata");
        require(parsed.cameras[0].params[0] == 1482 && parsed.cameras[0].params[1] == 1485 &&
                    parsed.cameras[0].params[2] == 1389 && parsed.cameras[0].params[7] == .01,
                "asymmetric KB4 calibration");
        std::string polar_intr = intrinsics;
        polar_intr.replace(polar_intr.find("kb4"), 3, "kb_polar_spline");
        polar_intr.pop_back();
        std::string knots = "[";
        for (int i = 0; i < 25; ++i)
            knots += (i ? ",0.25" : "0.25");
        knots += "]";
        polar_intr +=
            ",\"gridSize\":[5,5],\"nodeSpacingR\":249,\"scaledU\":1,\"scaledV\":1,\"sR\":" + knots +
            ",\"sT\":" + knots + "}";
        std::string polar_raw = raw;
        polar_raw.replace(polar_raw.find(intrinsics), intrinsics.size(),
                          intrinsics + "," + polar_intr);
        sfm::ArcturusCapture polar_capture;
        require(sfm::append_arcturus_packet(packet("json/v1", polar_raw), polar_capture),
                "polar metadata");
        require(polar_capture.cameras[0].model == "kb-polar-spline" &&
                    polar_capture.cameras[0].params.size() == 61,
                "prefer complete polar model over KB4");
        require(polar_capture.cameras[1].model == "opencv-fisheye", "KB4 fallback");
        auto malformed = polar_raw;
        malformed.replace(malformed.find("[5,5]"), 5, "[4,5]");
        rejected = false;
        try {
            sfm::ArcturusCapture invalid;
            sfm::append_arcturus_packet(packet("json/v1", malformed), invalid);
        } catch (...) {
            rejected = true;
        }
        require(rejected, "unsupported polar grid rejected");
        rejected = false;
        try {
            sfm::append_arcturus_packet(packet("json/v2", raw), parsed);
        } catch (...) {
            rejected = true;
        }
        require(rejected, "unsupported metadata version");
        auto truncated = packet("json/v1", raw);
        truncated.resize(truncated.size() - 8);
        rejected = false;
        try {
            sfm::append_arcturus_packet(truncated, parsed);
        } catch (...) {
            rejected = true;
        }
        require(rejected, "truncated metadata rejection");
        alignment_test(3);
        alignment_test(0);
        std::cout << "Arcturus metadata and alignment unit checks passed\n";
        if (argc == 2) {
            sfm::ArcturusCapture c;
            int identified = 0;
            require(sfm::read_arcturus_capture(argv[1], c, {}, [&](const sfm::ArcturusCapture& first) {
                require(first.frames.size() == 1 && !first.cameras[0].params.empty(),
                        "recognize the recording as soon as its calibration is available");
                ++identified;
            }), "not an Arcturus recording");
            require(identified == 1, "identify the recording once");
            auto frames = sfm::select_arcturus_frames(c, std::min(100, (int)c.frames.size()));
            std::cout << "metadata=" << c.frames.size() << " selected=" << frames.size()
                      << " span=" << frames.front().time << ":" << frames.back().time << '\n';
            for (double r : sfm::video_display_rotations(argv[1]))
                std::cout << "rotation=" << r << '\n';
            std::cout << sfm::manifest_write(sfm::arcturus_manifest(c), true) << '\n';
        }
        return 0;
    } catch (const std::exception &e) {
        std::cerr << e.what() << '\n';
        return 1;
    }
}
