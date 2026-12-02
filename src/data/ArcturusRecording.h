#pragma once

#include <filesystem>

namespace spirula {
inline bool has_arcturus_manifest(const std::filesystem::path& images) {
    std::error_code ec;
    for (std::filesystem::recursive_directory_iterator it(images, ec), end;
         !ec && it != end; it.increment(ec))
        if (it->path().filename() == ".arcturus-manifest.json") return true;
    return false;
}

inline bool has_multiple_arcturus_recordings(const std::filesystem::path& images) {
    if (!std::filesystem::is_directory(images)) return false;
    int count = 0;
    for (const auto& entry : std::filesystem::recursive_directory_iterator(images))
        if (entry.path().filename() == ".arcturus-poses.txt" && entry.is_regular_file() &&
            ++count == 2) return true;
    return false;
}
}
