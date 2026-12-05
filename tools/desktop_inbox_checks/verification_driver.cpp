// Pause hashing to exercise GUI mutations during upload verification.
#include "core/Sha256.h"
#include <filesystem>
#include <fstream>
#include <thread>
namespace spirula {
std::string paused_sha256_file(const std::string &path) {
    const auto hash = sha256_file(path);
    const auto root = std::filesystem::path(path).parent_path().parent_path();
    if (std::filesystem::path(path).filename() == "capture.mp4" && std::filesystem::exists(root / "pause-hash")) {
        std::ofstream(root / "hashing").put('1');
        while (std::filesystem::exists(root / "pause-hash"))
            std::this_thread::sleep_for(std::chrono::milliseconds(10));
    }
    return hash;
}
}
#define sha256_file paused_sha256_file
#include "app/gui/DesktopInbox.cpp"
#undef sha256_file
#include "driver.cpp"
