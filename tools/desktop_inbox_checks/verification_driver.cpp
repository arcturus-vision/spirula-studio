// Pause hashing to exercise GUI mutations during upload verification.
#include "core/Sha256.h"
#include <filesystem>
#include <fstream>
#include <thread>
namespace spirula {
std::string paused_sha256_file(const std::string &path) {
    const auto hash = sha256_file(path);
    const std::filesystem::path file(path);
    const auto root = file.parent_path().parent_path();
    const bool capture = file.filename() == "capture.mp4";
    const auto pause = root / (capture ? "pause-hash" : "pause-export");
    if ((capture || file.filename() == "result.zip") && std::filesystem::exists(pause)) {
        std::ofstream(root / (capture ? "hashing" : "exporting")).put('1');
        while (std::filesystem::exists(pause))
            std::this_thread::sleep_for(std::chrono::milliseconds(10));
    }
    return hash;
}
}
#define sha256_file paused_sha256_file
#include "app/gui/DesktopInbox.cpp"
#undef sha256_file
#include "driver.cpp"
