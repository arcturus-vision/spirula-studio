// ArcturusAutoMesh.cpp -- see ArcturusAutoMesh.h.

#include "app/gui/ArcturusAutoMesh.h"

#include "app/gui/ArcturusLogo.h"
#include "app/gui/GuiApp.h"
#include "app/gui/MeshPreset.h"
#include "app/gui/Ui.h"
#include "data/ArcturusRecording.h"
#include "i18n/catalog/Arcturus.h"

#include <cstring>
#include <filesystem>

namespace fs = std::filesystem;

namespace gui {

bool is_arcturus_dataset(const std::string& dir, const std::string& images) {
    std::error_code ec;
    const fs::path root = fs::u8path(dir);
    return fs::exists(root / "scene.xrSceneTransform.json", ec) ||
           spirula::has_arcturus_manifest(root / fs::u8path(images));
}

static MeshJob arcturus_auto_mesh_job(const fs::path& model, bool decimate) {
    MeshJob job;
    const auto ply = fs::absolute(model).lexically_normal();
    job.checkpoint = ply.u8string();
    // The mesher reads the dataset path from the run's config.json.
    job.data_dir.clear();
    job.output = fs::path(ply).replace_extension(kCollisionMeshExtension).u8string();
    for (int i = 0; i < kNumMeshFormats; ++i)
        job.formats[i] = std::strcmp(kMeshFormats[i], "ply") == 0;
    for (int i = 0; i < kNumMeshColorModes; ++i) job.colors[i] = i == 1;   // vertex colour
    job.smooth_decimate = decimate;
    sanitize_mesh_job(job);
    return job;
}

void GuiApp::draw_arcturus_auto_mesh() {
    namespace am = spirula::i18n::msg::arcturus;
    const std::string file = std::string("<run>") + kCollisionMeshExtension;
    if (arcturus_logo()) ImGui::SameLine();
    if (ui::Checkbox(am::auto_mesh, &_av_auto.mesh)) _av_auto.touched = true;
    ui::help_on_hover(am::auto_mesh_help, {file});
    ImGui::BeginDisabled(!_av_auto.mesh);
    if (arcturus_logo()) ImGui::SameLine();
    if (ui::Checkbox(am::auto_decimate, {meshing::kSmoothTargetTriangles / 1000}, &_av_auto.decimate))
        _av_auto.touched = true;
    ui::help_on_hover_disabled(am::auto_decimate_help);
    ImGui::EndDisabled();
}

void GuiApp::start_arcturus_mesh(const fs::path& model) {
    MeshJob job = arcturus_auto_mesh_job(model, _av_auto.decimate);
    log(spirula::i18n::format(spirula::i18n::msg::arcturus::auto_mesh_log,
                              {job.output}));
    // Release training and preview GPU memory before starting the mesher.
    stop_inference_users();
    close_mesh_preview();
    close_splat();
    if (_screen == Screen::Train && (!_desktop_job || _desktop_job->mode != "automatic"))
        _mesh_monitor.begin_training_preview(model.string(), _viewport);
    detach_session_views();
    _runner.release_engine();
    job.device_uuid = _native_device_uuid;
    job.cuda_device = _cuda_device_index;
    _mesh.start(job);
}

}  // namespace gui
