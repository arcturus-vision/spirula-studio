#pragma once
#include "i18n/BeginCatalog.h"
namespace spirula {
namespace i18n {
namespace msg {
namespace desktop_worker {
SS_MSG_EN(inbox_title, "Local network processing");
SS_MSG_EN(inbox_enable, "Accept jobs over the local network");
SS_MSG_EN(inbox_help, "Allow Frame to send recordings over the local network without pairing. Disabling stops "
                      "new submissions; accepted jobs continue.");
SS_MSG_EN(inbox_connections, "Connected Frames: {0}");
SS_MSG_EN(inbox_ready, "Ready for a recording");
SS_MSG_EN(inbox_disabled, "Worker disabled");
SS_MSG_EN(inbox_recent, "Recent activity ({0})");
SS_MSG_EN(inbox_eta, "Training time left: {0}");
SS_MSG_EN(inbox_automatic, "Automatic");
SS_MSG_EN(inbox_manual, "Upload only");
SS_MSG_EN(inbox_delivery, "Splat delivery");
SS_MSG_EN(inbox_untitled, "Untitled recording");
SS_MSG_EN(inbox_home_uploads, "Uploaded recordings: {0}");
SS_MSG_EN(inbox_home_uploads_help, "Choose a recording to review reconstruction and training settings.");
SS_MSG_EN(inbox_uploaded_ready, "Uploaded - ready to open");
SS_MSG_EN(inbox_pending, "Uploaded recordings waiting: {0}");
SS_MSG_EN(inbox_view_queue, "View transfers");
SS_MSG_EN(inbox_ready_for_frame, "Finished splats waiting for Frame: {0}. Reconnect Frame and open Gaussian XR to receive them.");
SS_MSG_EN(inbox_home_required, "Return to Home in Spirula before sending another dataset.");
SS_MSG_EN(inbox_go_home, "Return to Home");
SS_MSG_EN(inbox_busy, "Spirula is busy. Finish or stop the current work, then return to Home.");
SS_MSG_EN(inbox_waiting_open, "Uploaded - waiting to open");
SS_MSG_EN(inbox_cancel_queued, "Cancel upload");
SS_MSG_EN(inbox_open, "Open in Spirula");
SS_MSG_EN(inbox_open_help, "Open this uploaded recording when Spirula is idle. Save or finish current edits first.");
SS_MSG_EN(inbox_connect_frame, "Open Gaussian XR on Frame and select this Spirula worker to receive the saved splat.");
SS_MSG_EN(inbox_send, "Send to Frame");
SS_MSG_EN(inbox_saved_splat, "Saved splat: {0}");
SS_MSG_EN(inbox_save_first, "Save your edits before sending this splat to Frame.");
SS_MSG_EN(inbox_send_help, "Send this saved training result to the Frame that uploaded the recording. It will appear "
                           "in the scene library when Frame reconnects.");
SS_MSG_EN(inbox_awaiting_send, "Ready to send to Frame");
SS_MSG_EN(inbox_job, "{0}: {1}");
SS_MSG_EN(inbox_receiving, "Receiving recording");
SS_MSG_EN(inbox_queued, "Ready to open");
SS_MSG_EN(inbox_validating, "Checking recording");
SS_MSG_EN(inbox_awaiting_review, "Waiting for reconstruction settings");
SS_MSG_EN(inbox_reconstructing, "Reconstructing");
SS_MSG_EN(inbox_awaiting_training, "Waiting for training settings");
SS_MSG_EN(inbox_training, "Training");
SS_MSG_EN(inbox_exporting, "Preparing splat for Frame");
SS_MSG_EN(inbox_check_splat, "Checking saved splat (1/3)");
SS_MSG_EN(inbox_pack_splat, "Packing splat for Frame (2/3)");
SS_MSG_EN(inbox_check_bundle, "Verifying packed splat (3/3)");
SS_MSG_EN(inbox_transferring, "Sending splat to Frame");
SS_MSG_EN(inbox_confirming, "Waiting for Frame to confirm delivery");
SS_MSG_EN(inbox_completed, "Waiting for Frame to receive result");
SS_MSG_EN(inbox_delivered, "Delivered to Frame");
SS_MSG_EN(inbox_failed, "Failed");
SS_MSG_EN(inbox_cancelled, "Cancelled");
} // namespace desktop_worker
} // namespace msg
} // namespace i18n
} // namespace spirula
#include "i18n/EndCatalog.h"
