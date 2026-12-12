#pragma once

// Post-training collision mesh settings (docs/notes/mesh-smooth.md).

#include <string>

namespace gui {

// Gaussian XR resolves this sibling from the saved splat's filename.
inline constexpr const char* kCollisionMeshExtension = ".collision.ply";

// Manual overrides persist until a different dataset opens.
struct ArcturusAutoMesh {
    bool arcturus = false;   // the open dataset is an Arcturus Vision capture
    bool mesh = false;       // mesh the run when training finishes
    bool decimate = false;   // smooth that mesh and cut it to its face budget
    bool touched = false;    // set by hand for the open dataset
};

// True when `dir` (images in `images`) is an Arcturus Vision capture.
bool is_arcturus_dataset(const std::string& dir, const std::string& images);

}  // namespace gui
