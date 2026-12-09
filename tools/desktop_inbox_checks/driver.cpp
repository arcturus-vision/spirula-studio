#include "app/gui/DesktopInbox.h"
#include <iostream>
#include <thread>
int main(int argc, char **argv) {
    gui::DesktopInbox inbox;
    inbox.start(argv[1], std::stoi(argv[2]), std::stoi(argv[3]));
    std::optional<gui::DesktopInbox::Job> active;
    std::cout << "ready" << std::endl;
    while (!std::filesystem::exists(std::filesystem::path(argv[1]) / "stop")) {
        for (const auto &job : inbox.jobs())
            if (job.state == "awaiting_send" && std::filesystem::exists(std::filesystem::path(argv[1]) / "send"))
                inbox.complete(job.id, job.model_path, {});
        const auto root = std::filesystem::path(argv[1]);
        for (const auto &job : inbox.jobs())
            if (std::filesystem::exists(root / ("cancel-" + job.id)))
                inbox.fail(job.id, "cancelled", true);
        inbox.home_required(std::filesystem::exists(root / "not-home"));
        inbox.accepting(!std::filesystem::exists(root / "disabled"));
        if (std::filesystem::exists(root / "send-local") && !inbox.frames().empty()) {
            inbox.send(inbox.frames().front().id, "Local training", std::filesystem::path(argv[4]) / "splat.ply",
                       R"({"transform":[[1,0,0,3],[0,0,1,4],[0,-1,0,5],[0,0,0,1]],"worldScale":1,"worldScaleOffset":[0,0,0]})");
            std::filesystem::remove(root / "send-local");
        }
        if (!active && !inbox.home_required()) {
            for (const auto &job : inbox.jobs())
                if (job.state == "queued" && job.mode == "review" &&
                    std::filesystem::exists(std::filesystem::path(argv[1]) / ("open-" + job.id))) {
                    active = inbox.claim(job.id);
                    break;
                }
            if (!active)
                active = inbox.claim("", true);
        }
        inbox.busy(active.has_value());
        if (active) {
            if (inbox.cancelled(active->id)) {
                inbox.fail(active->id, "cancelled", true);
                active.reset();
            } else if (std::filesystem::exists(std::filesystem::path(argv[1]) / "finish")) {
                if (active->mode == "review")
                    inbox.ready_to_send(active->id, argv[4]);
                else
                    inbox.complete(active->id, argv[4], {});
                active.reset();
            } else if (std::filesystem::exists(root / "matching")) {
                inbox.update(active->id, "matching_images", .25, -1, "Selecting image pairs");
            } else
                inbox.update(active->id, active->mode == "review" ? "awaiting_review" : "training", .5, 12.5);
        }
        std::this_thread::sleep_for(std::chrono::milliseconds(20));
    }
}
