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

MeshJob arcturus_auto_mesh_job(const std::string& out_dir, bool decimate) {
    MeshJob job;
    fs::path run = fs::absolute(fs::u8path(out_dir)).lexically_normal();
    if (run.filename().empty()) run = run.parent_path();
    job.checkpoint = run.u8string();
    // the child reads the dataset out of the run's config.json
    job.data_dir.clear();
    job.output = (run / fs::u8path(run.filename().u8string() + kAutoMeshSuffix)).u8string();
    for (int i = 0; i < kNumMeshFormats; ++i)
        job.formats[i] = std::strcmp(kMeshFormats[i], kAutoMeshFormat) == 0;
    for (int i = 0; i < kNumMeshColorModes; ++i) job.colors[i] = i == 1;   // vertex colour
    job.smooth_decimate = decimate;
    sanitize_mesh_job(job);
    return job;
}

void GuiApp::draw_arcturus_auto_mesh() {
    namespace am = spirula::i18n::msg::arcturus;
    const std::string file = std::string("<run>") + kAutoMeshSuffix + "." + kAutoMeshFormat;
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

void GuiApp::start_arcturus_mesh(const std::string& out_dir) {
    if (!_av_auto.mesh || _batch_active || native_work_busy()) return;
    MeshJob job = arcturus_auto_mesh_job(out_dir, _av_auto.decimate);
    log(spirula::i18n::format(spirula::i18n::msg::arcturus::auto_mesh_log,
                              {job.output + "." + kAutoMeshFormat}));
    // The mesh child wants the VRAM the finished run and its preview hold.
    stop_inference_users();
    close_mesh_preview();
    close_splat();
    _runner.release_engine();
    job.device_uuid = _native_device_uuid;
    job.cuda_device = _cuda_device_index;
    _mesh.start(job);
}

}  // namespace gui
