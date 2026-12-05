#include "app/AppPaths.h"
#include "app/gui/ArcturusLogo.h"
#include "app/gui/GuiApp.h"
#include "app/gui/Ui.h"
#include "checkpoint/SplatPly.h"
#include "i18n/catalog/Dataset.h"
#include "i18n/catalog/DesktopWorker.h"
#include <algorithm>
#include <filesystem>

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

void GuiApp::draw_desktop_inbox_toggle() {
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
    const auto *session = _runner.session();
    if (!session || _runner.phase() != TrainRunner::Phase::Done || !_runner.saved_on_stop())
        return {};
    try {
        return spirula::find_splat_ply(session->out_dir.string()).first;
    } catch (const std::exception &) {
        return {};
    }
}

void GuiApp::draw_desktop_send_controls() {
    ImGui::BeginChild("##desktop_send_controls", ImVec2(0, ImGui::GetTextLineHeightWithSpacing() * 6),
                      ImGuiChildFlags_None);
    const auto model = desktop_saved_model();
    if (!_desktop_job && !model.empty()) {
        const auto jobs = _desktop_inbox.jobs();
        const bool pending = std::any_of(jobs.begin(), jobs.end(), [&](const DesktopInbox::Job &job) {
            return job.model_path == model.string() && job.state == "awaiting_send";
        });
        if (_desktop_inbox.accepting() && !pending) {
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
                const bool sending = std::any_of(jobs.begin(), jobs.end(), [&](const DesktopInbox::Job &job) {
                    return job.recipient == frame.id && job.model_path == model.string() &&
                           (job.state == "processing" || job.state == "completed");
                });
                ImGui::BeginDisabled(sending || unsaved);
                if (ui::Button(inbox_msg::inbox_send)) {
                    try {
                        _desktop_inbox.send(frame.id, model.stem().string(), model);
                        _desktop_error.clear();
                    } catch (const std::exception &e) {
                        _desktop_error = e.what();
                    }
                }
                ImGui::EndDisabled();
                ImGui::PopID();
            }
            for (const auto &job : jobs) {
                if (job.model_path != model.string() || job.recipient.empty())
                    continue;
                const auto &status = job.state == "delivered"   ? inbox_msg::inbox_delivered
                                     : job.state == "completed" ? inbox_msg::inbox_completed
                                     : job.state == "failed"    ? inbox_msg::inbox_failed
                                                                : inbox_msg::inbox_exporting;
                ui::Text(inbox_msg::inbox_job, {job.title, status.get()});
            }
        }
    }
    if (!_desktop_error.empty())
        ui::TextWrappedRaw(_desktop_error.c_str());
    for (const auto &job : _desktop_inbox.jobs())
        if (job.state == "awaiting_send") {
            ImGui::PushID(job.id.c_str());
            ui::Text(inbox_msg::inbox_job, {job.title, inbox_msg::inbox_awaiting_send.get()});
            if (ui::Button(inbox_msg::inbox_send))
                _desktop_inbox.complete(job.id, job.model_path);
            ui::help_on_hover(inbox_msg::inbox_send_help);
            ImGui::PopID();
        }
    ImGui::EndChild();
}

void GuiApp::draw_desktop_inbox() {
    if (!_show_desktop_inbox)
        return;
    ImGui::SetNextWindowSize(ImVec2(540, 360), ImGuiCond_FirstUseEver);
    if (ImGui::Begin(ui::detail::label(inbox_msg::inbox_title), &_show_desktop_inbox)) {
        draw_desktop_inbox_toggle();
        ui::TextWrapped(inbox_msg::inbox_help);
        ui::TextWrapped(inbox_msg::inbox_review);
        draw_desktop_send_controls();
        const auto jobs = _desktop_inbox.jobs();
        ui::TextWrapped(_desktop_inbox.home_required() ? inbox_msg::inbox_home_required
                        : _desktop_inbox.busy()        ? inbox_msg::inbox_busy
                                                       : inbox_msg::inbox_idle);
        if (_screen != Screen::Home && ui::Button(inbox_msg::inbox_go_home))
            request_go_home();
        if (jobs.empty())
            ui::Text(inbox_msg::inbox_empty);
        for (const auto &job : jobs) {
            const auto state = job.state == "processing" ? job.stage : job.state;
            const spirula::i18n::Msg *label =
                job.state == "processing" ? &inbox_msg::inbox_reconstructing : &inbox_msg::inbox_queued;
            namespace dmsg = spirula::i18n::msg::dataset;
            if (state == "extracting_frames")
                label = &dmsg::step_frames;
            if (state == "creating_masks")
                label = &dmsg::step_masks;
            if (state == "extracting_features")
                label = &dmsg::step_features;
            if (state == "matching_images")
                label = &dmsg::step_matching;
            if (state == "mapping_cameras")
                label = &dmsg::step_mapping;
            if (state == "finishing_reconstruction")
                label = &dmsg::step_finishing;
            if (state == "receiving")
                label = &inbox_msg::inbox_receiving;
            if (state == "queued")
                label = job.mode == "review" ? &inbox_msg::inbox_waiting_open : &inbox_msg::inbox_queued;
            if (state == "validating")
                label = &inbox_msg::inbox_validating;
            if (state == "awaiting_review")
                label = &inbox_msg::inbox_awaiting_review;
            if (state == "reconstructing")
                label = &inbox_msg::inbox_reconstructing;
            if (state == "awaiting_training")
                label = &inbox_msg::inbox_awaiting_training;
            if (state == "awaiting_send")
                label = &inbox_msg::inbox_awaiting_send;
            if (state == "training")
                label = &inbox_msg::inbox_training;
            if (state == "exporting")
                label = &inbox_msg::inbox_exporting;
            if (state == "completed")
                label = &inbox_msg::inbox_completed;
            if (state == "delivered")
                label = &inbox_msg::inbox_delivered;
            if (state == "failed")
                label = &inbox_msg::inbox_failed;
            if (state == "cancelled")
                label = &inbox_msg::inbox_cancelled;
            ui::Text(
                inbox_msg::inbox_job,
                {job.title, job.state == "processing" && !job.stage_detail.empty() ? job.stage_detail : label->get()});
            if (job.state == "queued") {
                ImGui::PushID(job.id.c_str());
                if (job.mode == "review") {
                    const bool blocked = !desktop_ready();
                    ImGui::BeginDisabled(blocked);
                    if (ui::Button(inbox_msg::inbox_open))
                        open_desktop_upload(job.id);
                    ImGui::EndDisabled();
                    ui::help_on_hover(inbox_msg::inbox_open_help);
                }
                if (ui::Button(inbox_msg::inbox_cancel_queued))
                    _desktop_inbox.fail(job.id, "Cancelled on desktop", true);
                ImGui::PopID();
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
            finish("Cancelled", true);
            return;
        }
        if (job.mode == "review" && _desktop_phase != "training" && _screen == Screen::Home &&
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
            if (phase != TrainRunner::Phase::Done)
                return;
            if (!_runner.saved_on_stop() || (job.mode == "automatic" && progress.step + 1 < _desktop_steps)) {
                finish("Training stopped before completion", true);
                return;
            }
            auto *session = _runner.session();
            if (!session) {
                finish("training_session_missing");
                return;
            }
            const auto model = desktop_saved_model();
            if (model.empty()) {
                finish("checkpoint_missing");
                return;
            }
            if (job.mode == "review") {
                _desktop_inbox.ready_to_send(job.id, model);
                _show_desktop_inbox = true;
            } else
                _desktop_inbox.complete(job.id, model);
            const bool automatic = job.mode == "automatic";
            _desktop_job.reset();
            _desktop_phase.clear();
            if (automatic && _screen == Screen::Train)
                request_go_home();
        }
    } catch (const std::exception &e) {
        _desktop_error = e.what();
        if (_desktop_job)
            _desktop_inbox.fail(_desktop_job->id, e.what());
        _desktop_job.reset();
        _desktop_phase.clear();
    }
}
} // namespace gui
