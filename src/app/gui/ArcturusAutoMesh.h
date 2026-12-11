#pragma once

// Post-training collision mesh settings (docs/notes/mesh-smooth.md).

#include "app/gui/MeshJob.h"

#include <string>

namespace gui {

// Written beside <run>.ply and <run>.xrSceneTransform.json as
// <run><kAutoMeshSuffix>.<kAutoMeshFormat>; one of kMeshFormats.
inline constexpr const char* kAutoMeshFormat = "ply";
inline constexpr const char* kAutoMeshSuffix = ".collision";

// Manual overrides persist until a different dataset opens.
struct ArcturusAutoMesh {
    bool arcturus = false;   // the open dataset is an Arcturus Vision capture
    bool mesh = false;       // mesh the run when training finishes
    bool decimate = false;   // smooth that mesh and cut it to its face budget
    bool touched = false;    // set by hand for the open dataset
};

// True when `dir` (images in `images`) is an Arcturus Vision capture.
bool is_arcturus_dataset(const std::string& dir, const std::string& images);

// The mesh job for the run in `out_dir`.
MeshJob arcturus_auto_mesh_job(const std::string& out_dir, bool decimate);

}  // namespace gui
