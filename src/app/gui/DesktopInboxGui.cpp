#include "app/AppPaths.h"
#include "app/gui/ArcturusLogo.h"
#include "app/gui/GuiApp.h"
#include "app/gui/Ui.h"
#include "checkpoint/SplatPly.h"
#include "sfm/core/ArcturusCapture.h"
#include "i18n/TimeFormat.h"
#include "i18n/catalog/Dataset.h"
#include "i18n/catalog/DesktopWorker.h"
#include "i18n/catalog/Gui.h"
#include <algorithm>
#include <filesystem>
#include <utility>

namespace gui {
namespace fs = std::filesystem;
namespace inbox_msg = spirula::i18n::msg::desktop_worker;

void GuiApp::open_desktop_upload(const std::string &id) {
    if (!desktop_ready())
        return;
    try {
        _desktop_job = _desktop_inbox.claim(id);
        if (_desktop_job) {
            _desktop_phase = "validating";
            _show_desktop_inbox = false;
            _desktop_error.clear();
        }
    } catch (const std::exception &e) {
        _desktop_error = e.what();
    }
}

void GuiApp::draw_desktop_home_uploads() {
    const auto jobs = _desktop_inbox.jobs();
    const auto waiting = std::count_if(jobs.begin(), jobs.end(), [](const DesktopInbox::Job &job) {
        return job.state == "queued" && job.mode == "review";
    });
    if (!waiting)
        return;
    if (ui::BeginCallout("##uploaded_recordings", kAccent)) {
        ui::CardTitle(inbox_msg::inbox_home_uploads, {std::to_string(waiting)});
        ui::TextWrapped(inbox_msg::inbox_home_uploads_help);
        const bool blocked = !desktop_ready();
        if (blocked)
            ui::TextWrapped(inbox_msg::inbox_open_help);
        const float row_height = ImGui::GetTextLineHeightWithSpacing() * 3 + px(60.0f);
        ImGui::BeginChild("##uploaded_recordings_list", ImVec2(0, std::min(px(360.0f), row_height * waiting)));
        for (const auto &job : jobs) {
            if (job.state != "queued" || job.mode != "review")
                continue;
            ImGui::PushID(job.id.c_str());
            if (ui::BeginCard("##uploaded_recording")) {
                ui::TextWrappedRaw(job.title.c_str());
                ui::TextColored(kAccentText, inbox_msg::inbox_uploaded_ready);
                ImGui::BeginDisabled(blocked || _desktop_job.has_value());
                if (ui::IconTextButton(inbox_msg::inbox_open, Icon::Folder, ui::Tone::Primary, ImVec2(-1, px(38.0f))))
                    open_desktop_upload(job.id);
                ImGui::EndDisabled();
            }
            ui::EndCard();
            ImGui::PopID();
        }
        ImGui::EndChild();
    }
    ui::EndCallout();
    ImGui::Spacing();
}

void GuiApp::draw_desktop_inbox_toggle(bool summary) {
    if (arcturus_logo())
        ImGui::SameLine();
    bool enabled = _desktop_accept_jobs;
    if (ui::Checkbox(inbox_msg::inbox_enable, &enabled)) {
        try {
            if (enabled && !_desktop_inbox.running())
                _desktop_inbox.start(fs::path(app::config_dir()) / "desktop-inbox");
            _desktop_inbox.accepting(enabled);
            _desktop_accept_jobs = enabled;
            save_settings();
            _desktop_error.clear();
        } catch (const std::exception &e) {
            _desktop_error = e.what();
        }
    }
    ui::help_on_hover(inbox_msg::inbox_help);
    if (!summary)
        return;
    ImGui::BeginChild("##desktop_connection_status", ImVec2(0, ImGui::GetTextLineHeightWithSpacing() * 5),
                      ImGuiChildFlags_None);
    if (_desktop_inbox.running()) {
        const auto jobs = _desktop_inbox.jobs();
        const auto waiting =
            std::count_if(jobs.begin(), jobs.end(), [](const DesktopInbox::Job &job) { return job.state == "queued"; });
        const auto completed =
            std::count_if(jobs.begin(), jobs.end(), [](const DesktopInbox::Job &job) { return job.state == "completed"; });
        if (waiting)
            ui::Text(inbox_msg::inbox_pending, {std::to_string(waiting)});
        if (completed)
            ui::TextWrapped(inbox_msg::inbox_ready_for_frame, {std::to_string(completed)});
        if ((waiting || completed) && !_show_desktop_inbox && ui::Button(inbox_msg::inbox_view_queue))
            _show_desktop_inbox = true;
    }
    if (!_desktop_error.empty())
        ui::TextWrappedRaw(_desktop_error.c_str());
    ImGui::EndChild();
}

std::filesystem::path GuiApp::desktop_saved_model() {
    if (_screen == Screen::Viewer) {
        const auto source = _compare.pane_source(_compare.primary_pane());
        return source.ready && source.splats ? fs::path(source.file) : fs::path{};
    }
    return saved_training_model();
}

fs::path GuiApp::saved_training_model() {
    if (_runner.phase() != TrainRunner::Phase::Done || !_runner.saved_on_stop())
        return {};
    try {
        if (_desktop_training_model.empty() && _runner.session())
            _desktop_training_model = spirula::find_splat_ply(_runner.session()->out_dir.string()).first;
        return _desktop_training_model;
    } catch (const std::exception &) {
        return {};
    }
}

std::string GuiApp::desktop_view_transform(const fs::path &model) {
    if (fs::is_regular_file(model.parent_path() / (model.stem().string() + ".xrSceneTransform.json")))
        return {};
    const ViewportPanel *panel = nullptr;
    if (_screen == Screen::Train && desktop_saved_model() == model)
        panel = _mesh_monitor.training_preview() ? _mesh_monitor.training_preview() : &_viewport;
    if (_screen == Screen::Viewer)
        for (const auto &pane : _compare.splat_panes())
            if (pane.file == model) {
                panel = pane.panel;
                break;
            }
    if (!panel || !(panel->attached() || panel->hardware_active()))
        throw std::runtime_error("Open this splat in Spirula to choose its starting view on Frame.");
    float m[12];
    double up[3];
    panel->splat_view_pose(m, up);
    // OpenGL looks along -Z with +Y up. Frame's sidecar uses CV camera axes.
    sfm::Pose pose{{m[0], -m[1], -m[2], m[4], -m[5], -m[6], m[8], -m[9], -m[10]},
                   {m[3], m[7], m[11]}};
    pose = sfm::level_xr_pose(pose, {up[0], up[1], up[2]});
    if (spirula::splat_ply_uses_y_up(model.string())) {
        // The viewer decoded the SuperSplat file into native axes; Frame reads the stored axes.
        const sfm::Mat3 stored{-1,0,0, 0,0,-1, 0,-1,0};
        pose = {sfm::mul(stored, pose.R), sfm::mul(stored, pose.t)};
    }
    return sfm::xr_scene_transform(pose);
}

static const char *job_status(const DesktopInbox::Job &job) {
    if (job.state == "processing" && !job.stage_detail.empty())
        return job.stage_detail.c_str();
    if (job.state == "queued" && job.mode == "review")
        return inbox_msg::inbox_waiting_open.get();
    namespace dmsg = spirula::i18n::msg::dataset;
    static const std::pair<const char *, const spirula::i18n::Msg *> labels[] = {
        {"extracting_frames", &dmsg::step_frames},
        {"creating_masks", &dmsg::step_masks},
        {"extracting_features", &dmsg::step_features},
        {"matching_images", &dmsg::step_matching},
        {"mapping_cameras", &dmsg::step_mapping},
        {"finishing_reconstruction", &dmsg::step_finishing},
        {"receiving", &inbox_msg::inbox_receiving},
        {"validating", &inbox_msg::inbox_validating},
        {"awaiting_review", &inbox_msg::inbox_awaiting_review},
        {"reconstructing", &inbox_msg::inbox_reconstructing},
        {"awaiting_training", &inbox_msg::inbox_awaiting_training},
        {"awaiting_send", &inbox_msg::inbox_awaiting_send},
        {"training", &inbox_msg::inbox_training},
        {"meshing", &spirula::i18n::msg::gui::work_meshing},
        {"exporting", &inbox_msg::inbox_exporting},
        {"completed", &inbox_msg::inbox_completed},
        {"delivered", &inbox_msg::inbox_delivered},
        {"failed", &inbox_msg::inbox_failed},
        {"cancelled", &inbox_msg::inbox_cancelled},
    };
    const auto &state = job.state == "processing" ? job.stage : job.state;
    for (const auto &[name, label] : labels)
        if (state == name)
            return label->get();
    return job.state == "processing" ? inbox_msg::inbox_reconstructing.get() : inbox_msg::inbox_queued.get();
}

static void draw_job_progress(const DesktopInbox::Job &job) {
    if (job.state == "processing" && job.stage == "exporting") {
        ui::TextWrapped(job.progress < 1.0 / 3.0 ? inbox_msg::inbox_check_splat :
                        job.progress < 2.0 / 3.0 ? inbox_msg::inbox_pack_splat : inbox_msg::inbox_check_bundle);
        ui::ProgressBarRaw(-static_cast<float>(ImGui::GetTime()), ImVec2(-1, 0), "");
    } else if (job.state == "completed" && job.sent_bytes && job.result_bytes) {
        const auto sent = std::min(*job.sent_bytes, job.result_bytes);
        ui::TextWrapped(sent == job.result_bytes ? inbox_msg::inbox_confirming :
                        job.transferring ? inbox_msg::inbox_transferring : inbox_msg::inbox_completed);
        ui::ProgressBarRaw(static_cast<float>(double(sent) / job.result_bytes), ImVec2(-1, 0), nullptr);
    } else {
        ui::TextWrappedRaw(job_status(job));
        if (job.state == "processing" && job.progress >= 0 && std::isfinite(job.progress))
            ui::ProgressBarRaw(static_cast<float>(std::clamp(job.progress, 0.0, 1.0)), ImVec2(-1, 0), nullptr);
        if (job.state == "processing" && job.stage == "training" && job.eta >= 0 && std::isfinite(job.eta))
            ui::TextDisabled(inbox_msg::inbox_eta, {spirula::i18n::format_duration_coarse(job.eta)});
        if (job.state == "failed" && !job.error.empty())
            ui::TextWrappedRaw(job.error.c_str());
    }
}

void GuiApp::draw_review_send(const DesktopInbox::Job &job, bool allow_send) {
    if (allow_send && job.mode == "review" && job.state == "awaiting_send") {
        if (ui::Button(inbox_msg::inbox_send)) {
            try {
                _desktop_inbox.complete(job.id, job.model_path, desktop_view_transform(job.model_path));
                _desktop_error.clear();
            } catch (const std::exception &e) {
                _desktop_error = e.what();
            }
        }
        ui::help_on_hover(inbox_msg::inbox_send_help);
    }
}

void GuiApp::draw_desktop_send_controls(bool in_panel) {
    if (_desktop_job || _mesh.busy() || !_desktop_inbox.running() || (_screen != Screen::Viewer && _screen != Screen::Train))
        return;
    const auto model = desktop_saved_model();
    if (model.empty())
        return;
    const auto jobs = _desktop_inbox.jobs();
    const bool allow_send = !DesktopInbox::automatic_in_progress(jobs);
    const auto path = model.string();
    const auto matches = [&](const DesktopInbox::Job &job) { return job.model_path == path; };
    const auto source = std::find_if(jobs.rbegin(), jobs.rend(), [&](const DesktopInbox::Job &job) {
        return matches(job) && job.mode != "delivery";
    });
    const bool job_delivery = source != jobs.rend() &&
        (source->delivery_pending() || (source->mode == "automatic" && _screen == Screen::Train) ||
         (source->mode == "review" && source->state == "awaiting_send"));
    if (!in_panel)
        ImGui::BeginChild("##desktop_send_controls", ImVec2(0, ImGui::GetTextLineHeightWithSpacing() * 6));
    if (job_delivery) {
        if (!in_panel) {
            draw_job_progress(*source);
            draw_review_send(*source, allow_send);
        }
    } else if (allow_send && _desktop_inbox.accepting()) {
        ui::Text(inbox_msg::inbox_saved_splat, {model.filename().string()});
        const bool unsaved = _screen == Screen::Viewer && _compare.edit_dirty();
        if (unsaved)
            ui::TextWrapped(inbox_msg::inbox_save_first);
        const auto frames = _desktop_inbox.frames();
        if (frames.empty())
            ui::TextWrapped(inbox_msg::inbox_connect_frame);
        for (const auto &frame : frames) {
            ImGui::PushID(frame.id.c_str());
            ui::TextRaw(frame.name.c_str());
            const bool pending = std::any_of(jobs.begin(), jobs.end(), [&](const DesktopInbox::Job &job) {
                return matches(job) && job.recipient == frame.id && job.delivery_pending();
            });
            if (!pending) {
                ImGui::BeginDisabled(unsaved);
                if (ui::Button(inbox_msg::inbox_send)) {
                    try {
                        _desktop_inbox.send(frame.id, model.stem().string(), model, desktop_view_transform(model));
                        _desktop_error.clear();
                    } catch (const std::exception &e) {
                        _desktop_error = e.what();
                    }
                }
                ImGui::EndDisabled();
            }
            ImGui::PopID();
        }
        const auto latest = std::find_if(jobs.rbegin(), jobs.rend(), matches);
        if (latest != jobs.rend() && (!in_panel || latest->state == "delivered" || latest->state == "failed"))
            draw_job_progress(*latest);
    }
    if (!in_panel) {
        if (!_desktop_error.empty())
            ui::TextWrappedRaw(_desktop_error.c_str());
        ImGui::EndChild();
    }
}

static bool finished(const DesktopInbox::Job &job) {
    return job.state == "delivered" || job.state == "failed" || job.state == "cancelled";
}

void GuiApp::draw_desktop_inbox() {
    if (!_show_desktop_inbox)
        return;
    ImGui::SetNextWindowSize(ImVec2(px(570), px(310)), ImGuiCond_FirstUseEver);
    if (ImGui::Begin(ui::detail::label(inbox_msg::inbox_title), &_show_desktop_inbox)) {
        draw_desktop_inbox_toggle(false);
        const auto frames = _desktop_inbox.frames();
        const auto connection = frames.size() == 1 ? frames.front().name :
            spirula::i18n::format(inbox_msg::inbox_connections, {std::to_string(frames.size())});
        const float space = ImGui::GetContentRegionAvail().x - ImGui::CalcTextSize(connection.c_str()).x;
        if (space > ImGui::GetItemRectSize().x + ImGui::GetStyle().ItemSpacing.x)
            ImGui::SameLine(ImGui::GetCursorPosX() + space);
        ui::TextDisabledRaw(connection);
        ImGui::Separator();
        if (!_desktop_error.empty())
            ui::TextWrappedRaw(_desktop_error.c_str());

        const auto jobs = _desktop_inbox.jobs();
        const bool allow_send = !_desktop_job && !DesktopInbox::automatic_in_progress(jobs);
        const auto history = std::count_if(jobs.begin(), jobs.end(), finished);
        if (static_cast<size_t>(history) == jobs.size() || _desktop_inbox.home_required()) {
            ui::TextWrapped(!_desktop_inbox.accepting() ? inbox_msg::inbox_disabled :
                            _desktop_inbox.home_required() ? inbox_msg::inbox_home_required :
                            _desktop_inbox.busy() ? inbox_msg::inbox_busy : inbox_msg::inbox_ready);
        }
        if (_desktop_inbox.home_required() && ui::Button(inbox_msg::inbox_go_home))
            request_go_home();
        for (auto it = jobs.rbegin(); it != jobs.rend(); ++it) {
            const auto &job = *it;
            if (finished(job))
                continue;
            ImGui::PushID(job.id.c_str());
            ImGui::Spacing();
            ui::PushBold();
            ui::TextWrappedRaw(job.title.empty() ? inbox_msg::inbox_untitled.get() : job.title.c_str());
            ImGui::PopFont();
            ui::TextDisabled(job.mode == "delivery" ? inbox_msg::inbox_delivery :
                             job.mode == "review" ? inbox_msg::inbox_manual : inbox_msg::inbox_automatic);
            draw_job_progress(job);
            if (job.state == "queued") {
                if (job.mode == "review") {
                    ImGui::BeginDisabled(!desktop_ready());
                    if (ui::Button(inbox_msg::inbox_open))
                        open_desktop_upload(job.id);
                    ImGui::EndDisabled();
                    ImGui::SameLine();
                }
                if (ui::Button(inbox_msg::inbox_cancel_queued))
                    _desktop_inbox.fail(job.id, "Cancelled on desktop", true);
            }
            draw_review_send(job, allow_send);
            ImGui::PopID();
        }
        draw_desktop_send_controls(true);
        if (history) {
            ImGui::Spacing();
            ImGui::Separator();
            if (ui::TreeNode(inbox_msg::inbox_recent, {std::to_string(history)})) {
                for (auto it = jobs.rbegin(); it != jobs.rend(); ++it) {
                    if (!finished(*it))
                        continue;
                    ui::TextWrapped(inbox_msg::inbox_job, {it->title, job_status(*it)});
                    if (it->state == "failed" && !it->error.empty())
                        ui::TextDisabledRaw(it->error);
                }
                ImGui::TreePop();
            }
        }
    }
    ImGui::End();
}

bool GuiApp::desktop_ready() const {
    return _screen == Screen::Home && !_desktop_job && !native_work_busy() && !training_busy() &&
           _runner.phase() != TrainRunner::Phase::Loading && !_batch_active && !_batch_fetching &&
           !_compare.edit_dirty() && !_compare.render().dirty();
}

void GuiApp::pump_desktop_inbox() {
    if (!_desktop_inbox.running())
        return;
    _desktop_inbox.busy(!desktop_ready());
    _desktop_inbox.home_required(!_desktop_job && _screen != Screen::Home);
    try {
        if (!_desktop_job) {
            if (!desktop_ready())
                return;
            _desktop_job = _desktop_inbox.claim("", true);
            if (!_desktop_job)
                return;
            _desktop_phase = "validating";
        }
        if (_desktop_phase == "validating") {
            if (_desktop_inbox.cancelled(_desktop_job->id)) {
                _desktop_inbox.fail(_desktop_job->id, "Cancelled", true);
                _desktop_job.reset();
                _desktop_phase.clear();
                return;
            }
            if (_screen != Screen::Home || native_work_busy() || training_busy() || _batch_active || _batch_fetching) {
                _desktop_inbox.return_to_queue(_desktop_job->id);
                _desktop_job.reset();
                _desktop_phase.clear();
                return;
            }
            const auto &job = *_desktop_job;
            const auto info = _telemetry.get((_desktop_inbox.directory(job.id) / "capture.mp4").string(), true);
            if (!info.done) {
                _desktop_inbox.update(job.id, "validating");
                return;
            }
            if (!info.arcturus) {
                _desktop_inbox.fail(job.id, "arcturus_metadata_required");
                _desktop_job.reset();
                _desktop_phase.clear();
                return;
            }
            const auto directory = _desktop_inbox.directory(job.id);
            // Each attempt gets its own workspace, including retries after a GUI restart.
            int attempt = 1;
            while (fs::exists(directory / ("attempt-" + std::to_string(attempt))))
                ++attempt;
            const auto work = directory / ("attempt-" + std::to_string(attempt));
            fs::create_directory(work);
            PrepInput source;
            source.path = (directory / "capture.mp4").string();
            source.is_video = true;
            source.arcturus_detected = true;
            detach_session_views();
            close_splat();
            _runner.release_engine();
            clear_lidar_sources();
            _sources = {source};
            _dataset_training.enabled = _dataset_training.pending = false;
            _workspace = _workspace_auto = (work / "dataset").string();
            _sfm_job.prep.video_fps = (float)job.fps;
            apply_dataset_builtin("arcturus-vision");
            _sfm_job.prep.video_fps = (float)job.fps;
            _sfm_job.prep.max_frames = job.max_frames;
            _source_path_edits.clear();
            forget_redo_requests();
            _parse_dirty = false;
            _keep_built = false;
            _restored_ws = _workspace;
            go_to(Screen::NewDataset);
            _desktop_phase = "review";
            _desktop_dataset.clear();
            if (job.mode == "automatic") {
                if (!launch_dataset_job())
                    throw std::runtime_error("reconstruction_start_failed");
                _desktop_phase = "reconstruction";
            }
        }
        const auto &job = *_desktop_job;
        const auto finish = [&](const std::string &error, bool cancel = false) {
            _desktop_inbox.fail(job.id, error, cancel);
            _desktop_job.reset();
            _desktop_phase.clear();
        };
        if (_desktop_inbox.cancelled(job.id)) {
            if (dataset_busy()) {
                cancel_dataset_job();
                return;
            }
            if (training_busy()) {
                _runner.request_stop(false);
                return;
            }
            if (_desktop_phase == "meshing" && _mesh.run_id() == _desktop_mesh_run && _mesh.busy()) {
                _mesh.cancel();
                return;
            }
            finish("Cancelled", true);
            request_go_home();
            return;
        }
        if (job.mode == "review" && _desktop_phase != "training" && _desktop_phase != "meshing" &&
            _screen == Screen::Home &&
            !native_work_busy() && !training_busy()) {
            finish("Stopped on desktop", true);
            return;
        }
        if (_desktop_phase == "review") {
            const auto input = (_desktop_inbox.directory(job.id) / "capture.mp4").string();
            if (std::none_of(_sources.begin(), _sources.end(), [&](const PrepInput &s) { return s.path == input; })) {
                finish("Desktop selected another recording");
                return;
            }
            if (!dataset_busy()) {
                _desktop_inbox.update(job.id, "awaiting_review");
                return;
            }
            _desktop_phase = "reconstruction";
        }
        if (_desktop_phase == "reconstruction") {
            if (dataset_busy()) {
                auto &steps = effective_engine() == Engine::BuiltIn ? _sfm.steps() : _colmap.steps();
                const auto current = steps.current();
                static const char *names[] = {"extracting_frames", "creating_masks",  "extracting_features",
                                              "matching_images",   "mapping_cameras", "aligning_scene",
                                              "densifying_points", "geometry",        "finishing_reconstruction"};
                const auto progress = steps.stage(current);
                _desktop_inbox.update(job.id, names[static_cast<int>(current)], progress.fraction, -1,
                                      current == Stage::Matching ? progress.detail : std::string{});
                return;
            }
            const bool native = effective_engine() == Engine::BuiltIn;
            const bool done =
                native ? _sfm.state() == SfmRunner::State::Done : _colmap.state() == ColmapRunner::State::Done;
            if (!done || (native && _sfm.not_metric())) {
                finish(native && _sfm.not_metric() ? "metric_alignment_failed" : "reconstruction_failed_or_cancelled");
                return;
            }
            _desktop_dataset = native ? _sfm.dataset_dir() : _colmap.dataset_dir();
            apply_preset("arcturus-vision", /*reload_dataset=*/false);
            _cfg.num_iterations = job.iterations;
            _cfg.output_dir_prefix = (fs::path(_workspace).parent_path() / "training").string();
            _cfg.save_only_latest_checkpoint = true;
            open_dataset(_desktop_dataset, native ? _sfm.image_dir() : _colmap.image_dir(),
                         native ? _sfm.mask_dir() : _colmap.mask_dir(),
                         native ? _sfm.mask_flipped() : _colmap.mask_flipped(), true);
            _desktop_phase = "ready";
        }
        if (_desktop_phase == "ready") {
            if (_cfg.data != _desktop_dataset) {
                finish("Desktop selected another dataset");
                return;
            }
            if (_runner.phase() == TrainRunner::Phase::LoadError) {
                finish(_runner.error());
                return;
            }
            if (job.mode == "automatic" && _runner.phase() == TrainRunner::Phase::Ready) {
                start_training();
                if (_desktop_phase != "training") {
                    finish("training_start_failed");
                    return;
                }
            }
            if (_desktop_phase != "training") {
                _desktop_inbox.update(job.id, "awaiting_training");
                return;
            }
        }
        if (_desktop_phase == "training") {
            if (!_runner.data_error().empty()) {
                _runner.request_stop(false);
                finish("training_input_read_failed");
                return;
            }
            const auto progress = _runner.latest_progress();
            const auto phase = _runner.phase();
            _desktop_inbox.update(job.id, "training",
                                  progress.total_steps > 0 ? double(progress.step + 1) / progress.total_steps : -1,
                                  phase == TrainRunner::Phase::Training ? _runner.eta_seconds() : -1);
            if (phase == TrainRunner::Phase::TrainError) {
                finish(_runner.error());
                return;
            }
            if (phase != TrainRunner::Phase::Done || _seen_phase != phase)
                return;
            if (!_runner.saved_on_stop() || (job.mode == "automatic" && progress.step + 1 < _desktop_steps)) {
                finish("Training stopped before completion", true);
                return;
            }
            const auto *session = _runner.session();
            if (!session) {
                finish("training_session_missing");
                return;
            }
            const auto model = saved_training_model();
            if (model.empty()) {
                finish("checkpoint_missing");
                return;
            }
            _desktop_job->model_path = model.string();
            if (_av_auto.mesh && !session->stop_requested.load()) {
                if (native_work_busy() || _batch_active)
                    return;
                start_arcturus_mesh(model);
                _desktop_mesh_run = _mesh.run_id();
                _desktop_phase = "meshing";
                _desktop_inbox.update(job.id, "meshing");
                return;
            }
        } else if (_desktop_phase == "meshing") {
            if (_mesh.run_id() != _desktop_mesh_run || _mesh.state() == MeshRunner::State::Cancelled) {
                finish("Meshing cancelled", true);
                return;
            }
            if (_mesh.busy()) {
                _desktop_inbox.update(job.id, "meshing", _mesh.clock().fraction(), -1, _mesh.stage());
                return;
            }
            const auto collision = fs::path(job.model_path).replace_extension(kCollisionMeshExtension);
            if (_mesh.state() != MeshRunner::State::Done || !fs::is_regular_file(collision) ||
                !fs::equivalent(collision, _mesh.output_path())) {
                finish(_mesh.error().empty() ? "collision_mesh_missing" : _mesh.error());
                return;
            }
        } else {
            return;
        }
        const fs::path model = job.model_path;
        if (job.mode == "review") {
            _desktop_inbox.ready_to_send(job.id, model);
            _show_desktop_inbox = true;
        } else
            _desktop_inbox.complete(job.id, model, desktop_view_transform(model));
        const bool automatic = job.mode == "automatic";
        _desktop_job.reset();
        _desktop_phase.clear();
        if (automatic && _screen == Screen::Train)
            request_go_home();
    } catch (const std::exception &e) {
        _desktop_error = e.what();
        if (_desktop_job)
            _desktop_inbox.fail(_desktop_job->id, e.what());
        _desktop_job.reset();
        _desktop_phase.clear();
    }
}
} // namespace gui
