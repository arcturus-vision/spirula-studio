#pragma once

// Smooth-and-decimate defaults, shared by the mesher, its CLI and the GUI: the
// face budget and how far, in millimetres for metric scenes, a smoothed vertex
// may move from the unsmoothed surface. docs/notes/mesh-smooth.md

namespace meshing {

constexpr int kSmoothTargetTriangles = 100000;
constexpr float kSmoothClampMm = 15.0f;

}  // namespace meshing
