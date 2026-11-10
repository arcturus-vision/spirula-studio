#pragma once

#include <filesystem>

namespace spirula {
inline bool has_multiple_arcturus_recordings(const std::filesystem::path& images) {
    if (!std::filesystem::is_directory(images)) return false;
    int count = 0;
    for (const auto& entry : std::filesystem::recursive_directory_iterator(images))
        if (entry.path().filename() == ".arcturus-poses.txt" && entry.is_regular_file() &&
            ++count == 2) return true;
    return false;
}
}
