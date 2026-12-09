#include "i18n/catalog/Arcturus.h"
#include "data/ArcturusRecording.h"
#include "sfm/core/ArcturusCapture.h"
#include "sfm/core/Model.h"
#include "sfm/core/Log.h"
#include "sfm/map/Merge.h"
#include <filesystem>
#include <fstream>
#include <iomanip>
#include <map>
#include <sstream>

namespace sfm {
namespace amsg = spirula::i18n::msg::arcturus;
namespace fs = std::filesystem;
Pose arcturus_xr_starting_pose(const Pose &world_from_camera, double display_degrees) {
    if (!std::isfinite(display_degrees) ||
        std::abs(display_degrees / 90. - std::round(display_degrees / 90.)) > 1e-5)
        throw std::runtime_error(amsg::err_unsupported_arcturus_display_rotation.get());
    const double angle = display_degrees * 3.141592653589793 / 180;
    const Mat3 display{
        std::cos(angle), -std::sin(angle), 0, std::sin(angle), std::cos(angle), 0, 0, 0, 1};
    return level_xr_pose({mul(world_from_camera.R, display), world_from_camera.t}, {0, 0, 1});
}

Pose level_xr_pose(const Pose &camera, Vec3 up) {
    const auto down = up.normalized() * -1;
    const auto &R = camera.R;
    Vec3 forward{R[2], R[5], R[8]};
    forward = forward - down * forward.dot(down);
    if (forward.norm() < 1e-6)
        forward = Vec3{R[0], R[3], R[6]}.cross(down);
    if (forward.norm() < 1e-6)
        throw std::runtime_error(amsg::err_cannot_determine_arcturus_xr_starting_heading.get());
    forward = forward.normalized();
    const auto right = down.cross(forward);
    return {{right.x, down.x, forward.x, right.y, down.y, forward.y, right.z, down.z, forward.z}, camera.t};
}

std::string xr_scene_transform(const Pose &initial) {
    const double translation[] = {initial.t.x, initial.t.y, initial.t.z};
    std::ostringstream sidecar;
    sidecar.imbue(std::locale::classic());
    sidecar << std::setprecision(17) << "{\"transform\":[";
    for (int row = 0; row < 3; ++row)
        sidecar << '[' << initial.R[row * 3] << ',' << initial.R[row * 3 + 1] << ','
                << initial.R[row * 3 + 2] << ',' << translation[row] << "],";
    sidecar << "[0,0,0,1]],\"worldScale\":1,\"worldScaleOffset\":[0,0,0]}\n";
    return sidecar.str();
}

ArcturusPoseMap read_arcturus_poses(const std::string &images, std::set<std::string> *untracked) {
    ArcturusPoseMap targets;
    for (const auto &e : fs::recursive_directory_iterator(images)) {
        if (e.path().filename() != ".arcturus-poses.txt")
            continue;
        std::ifstream in(e.path());
        std::string line;
        std::getline(in, line);
        const auto prefix = fs::relative(e.path().parent_path(), images);
        std::string name;
        double rotation;
        sfm::Pose pose;
        auto relative_name = [&](const std::string &n) {
            return (prefix == "." ? fs::path(n) : prefix / n).generic_string();
        };
        while (in >> name) {
            if (name == "untracked") {
                if (!(in >> name))
                    throw std::runtime_error(amsg::err_incomplete_arcturus_pose_file.get());
                if (untracked) untracked->insert(relative_name(name));
                continue;
            }
            in >> rotation;
            for (double &v : pose.R)
                in >> v;
            in >> pose.t.x >> pose.t.y >> pose.t.z;
            if (!in)
                throw std::runtime_error(amsg::err_incomplete_arcturus_pose_file.get());
            const Mat3 ortho = mul(transpose(pose.R), pose.R);
            bool valid = std::isfinite(rotation) && std::isfinite(pose.t.x) &&
                         std::isfinite(pose.t.y) && std::isfinite(pose.t.z);
            for (size_t i = 0; i < 9; ++i)
                valid = valid && std::isfinite(pose.R[i]) &&
                        std::abs(ortho[i] - (i % 4 == 0 ? 1. : 0.)) < 1e-3;
            const Vec3 x{pose.R[0], pose.R[3], pose.R[6]};
            const Vec3 y{pose.R[1], pose.R[4], pose.R[7]};
            const Vec3 z{pose.R[2], pose.R[5], pose.R[8]};
            valid = valid && x.cross(y).dot(z) > .999;
            const auto key = relative_name(name);
            if (!valid || !targets.emplace(key, std::make_pair(pose, rotation)).second)
                throw std::runtime_error(amsg::err_incomplete_arcturus_pose_file.get());
        }
    }
    return targets;
}

ArcturusAlignment align_arcturus_dataset(const std::string &workspace, const std::string &images) {
    const fs::path completion = fs::path(workspace) / ".arcturus-aligned";
    auto clear_alignment = [&] {
        if (fs::exists(completion)) {
            fs::remove(completion);
            fs::remove(fs::path(workspace) / "alignment.json");
            fs::remove(fs::path(workspace) / "scene.xrSceneTransform.json");
        }
    };
    if (spirula::has_multiple_arcturus_recordings(images)) {
        clear_alignment();
        return ArcturusAlignment::NotApplicable;
    }
    std::set<std::string> untracked;
    const auto targets = read_arcturus_poses(images, &untracked);
    if (targets.empty() && untracked.empty()) return ArcturusAlignment::NotApplicable;
    clear_alignment();
    sfm::Reconstruction model;
    fs::path best;
    for (const auto &e : fs::directory_iterator(fs::path(workspace) / "sparse")) {
        if (!fs::exists(e.path() / "images.bin"))
            continue;
        auto m = sfm::Reconstruction::readBinary(e.path().string());
        if (m.numRegistered() > model.numRegistered()) {
            model = std::move(m);
            best = e.path();
        }
    }
    if ((untracked.empty() && model.numRegistered() * 2 < targets.size()) || model.points3D.empty())
        throw std::runtime_error(
            amsg::err_arcturus_reconstruction_registered_fewer_than_half_the.get());
    Manifest calibration;
    for (const auto &entry : fs::recursive_directory_iterator(images)) {
        if (entry.path().filename() == ".arcturus-manifest.json") {
            auto source = manifest_read(entry.path().string());
            calibration.cameras.insert(calibration.cameras.end(), source.cameras.begin(),
                                       source.cameras.end());
        }
    }
    if (!calibration.cameras.empty()) {
        for (const auto &[id, image] : model.images) {
            if (!image.registered)
                continue;
            for (const auto &expected : calibration.cameras) {
                if (image.name.rfind(expected.prefix + "/", 0) != 0)
                    continue;
                const auto &camera = model.cameras.at(image.camera_id);
                sfm::CamModel expected_model;
                if (!sfm::parseCamModelName(expected.model, expected_model) ||
                    camera.model != expected_model ||
                    expected.params.size() != (size_t)sfm::camColmapParams(camera.model))
                    throw std::runtime_error(
                        amsg::err_arcturus_reconstruction_did_not_preserve_the_fisheye.get());
                double actual[61];
                sfm::packColmap(camera, actual);
                for (size_t k = 2; k < expected.params.size(); ++k)
                    if (std::abs(actual[k] - expected.params[k]) > 1e-7)
                        throw std::runtime_error(
                            amsg::err_arcturus_reconstruction_changed_fixed_principal_point_or
                                .get());
            }
        }
    }
    std::vector<sfm::Vec3> src, dst;
    std::vector<sfm::Image *> registered;
    for (auto &[id, image] : model.images) {
        if (!image.registered || untracked.count(image.name))
            continue;
        if (!targets.count(image.name))
            throw std::runtime_error(spirula::i18n::format(amsg::unexpected_image, {image.name}));
        registered.push_back(&image);
    }
    std::sort(registered.begin(), registered.end(), [](const auto *a, const auto *b) {
        auto af = fs::path(a->name).filename(), bf = fs::path(b->name).filename();
        return af == bf ? a->name < b->name : af < bf;
    });
    for (const auto *image : registered) {
        src.push_back(sfm::cameraCenter(image->pose));
        dst.push_back(targets.at(image->name).first.t);
    }
    auto noncollinear = [](const std::vector<sfm::Vec3> &points) {
        if (points.size() < 3)
            return false;
        sfm::Vec3 axis;
        for (const auto &p : points)
            if ((p - points.front()).norm() > axis.norm())
                axis = p - points.front();
        if (axis.norm() < 1e-8)
            return false;
        axis = axis.normalized();
        for (const auto &p : points)
            if (axis.cross(p - points.front()).norm() > 1e-8)
                return true;
        return false;
    };
    sfm::Sim3 transform;
    const bool has_geometry = noncollinear(src) && noncollinear(dst);
    if (!has_geometry || !sfm::estimateSim3(src, dst, transform)) {
        if (!untracked.empty()) {
            slog::out(slog::Tag::Orient, amsg::visual_alignment);
            return ArcturusAlignment::VisualOnly;
        }
        throw std::runtime_error(has_geometry ? amsg::err_arcturus_tracking_alignment_is_degenerate.get()
            : amsg::err_arcturus_tracking_alignment_requires_noncollinear_camera_positions.get());
    }
    const auto &anchor = targets.at(registered.front()->name).first;
    transform.R = sfm::mul(anchor.R, registered.front()->pose.R);
    transform.t = anchor.t - sfm::mul(transform.R, src.front()) * transform.scale;
    double squared = 0;
    std::vector<double> errors;
    for (size_t i = 0; i < src.size(); ++i) {
        auto d = sfm::transformPoint(transform, src[i]) - dst[i];
        squared += d.dot(d);
        errors.push_back(d.norm());
    }
    // Change world axes only. The calibrated cameras still look along local +Z.
    const Mat3 z_up{1, 0, 0, 0, 0, 1, 0, -1, 0};
    transform.R = sfm::mul(z_up, transform.R);
    transform.t = sfm::mul(z_up, transform.t);
    for (auto &[id, image] : model.images)
        if (image.registered)
            image.pose = sfm::transformPose(transform, image.pose);
    for (auto &[id, point] : model.points3D)
        point.xyz = sfm::transformPoint(transform, point.xyz);
    const fs::path raw = fs::path(workspace) / ".arcturus-raw-sparse";
    fs::create_directories(raw);
    for (const char *name : {"cameras.bin", "images.bin", "points3D.bin"})
        fs::copy_file(best / name, raw / name, fs::copy_options::overwrite_existing);
    const fs::path output = fs::path(workspace) / "sparse" / "0";
    fs::create_directories(output);
    model.writeBinary(output.string());
    std::ofstream(output / "gauge.txt") << "oriented 1\nmetric 1\nup_axis 0 0 1\n";
    std::sort(errors.begin(), errors.end());
    std::ofstream report(fs::path(workspace) / "alignment.json");
    report << std::setprecision(17) << "{\"scale\":" << transform.scale << ",\"rotation\":[";
    for (int row = 0; row < 3; ++row) {
        if (row)
            report << ',';
        report << '[' << transform.R[row * 3] << ',' << transform.R[row * 3 + 1] << ','
               << transform.R[row * 3 + 2] << ']';
    }
    report << "],\"translation\":[" << transform.t.x << ',' << transform.t.y << ',' << transform.t.z
           << "],\"rmsError\":" << std::sqrt(squared / src.size())
           << ",\"correspondenceCount\":" << src.size() << ",\"medianError\":"
           << (errors[(errors.size() - 1) / 2] + errors[errors.size() / 2]) * .5
           << ",\"orientationAnchor\":\"" << registered.front()->name << "\"}\n";
    std::array<std::vector<double>, 3> coordinates;
    for (auto *image : registered) {
        auto p = sfm::cameraCenter(image->pose);
        coordinates[0].push_back(p.x);
        coordinates[1].push_back(p.y);
        coordinates[2].push_back(p.z);
    }
    sfm::Vec3 median;
    double *axes[] = {&median.x, &median.y, &median.z};
    for (int a = 0; a < 3; ++a) {
        auto &v = coordinates[a];
        std::sort(v.begin(), v.end());
        *axes[a] = (v[(v.size() - 1) / 2] + v[v.size() / 2]) * .5;
    }
    auto *start = *std::min_element(registered.begin(), registered.end(), [&](auto *a, auto *b) {
        double da = (sfm::cameraCenter(a->pose) - median).norm(),
               db = (sfm::cameraCenter(b->pose) - median).norm();
        return da == db ? a->name < b->name : da < db;
    });
    const auto initial = arcturus_xr_starting_pose(
        {sfm::transpose(start->pose.R), sfm::cameraCenter(start->pose)}, targets.at(start->name).second);
    std::ofstream sidecar(fs::path(workspace) / "scene.xrSceneTransform.json");
    sidecar << xr_scene_transform(initial);
    report.close();
    sidecar.close();
    if (!report || !sidecar)
        throw std::runtime_error(amsg::err_cannot_write_arcturus_alignment_or_xr_starting.get());
    std::ofstream complete(completion);
    complete << "AV1-native-v2\n";
    complete.close();
    if (!complete)
        throw std::runtime_error(amsg::err_cannot_write_arcturus_completion_marker.get());
    return ArcturusAlignment::Aligned;
}
} // namespace sfm
