# Smooth and decimate

`spirula mesh --smooth-decimate 1` (in the GUI: Mesh, Cleanup, "Smooth &
decimate") turns a dense, noisy extraction into a light collision mesh: flat
walls and floors at a face budget (`--target-triangles`, default 100000). It
runs in `finish_mesh` after the merge passes and before repair, quality and
colour, so those still see a clean manifold and colour the final faces.

## Arcturus auto-mesh

For an Arcturus Vision dataset (a `scene.xrSceneTransform.json` beside it, or
an `.arcturus-manifest.json` under its images) the Trainer's two AV toggles
start on: when training finishes the GUI meshes the run and writes
`<run>.collision.ply` beside `<run>.ply` and `<run>.xrSceneTransform.json`, smoothed and
decimated when the second toggle is on. The name and format are
`kAutoMeshSuffix` and `kAutoMeshFormat` in `src/app/gui/ArcturusAutoMesh.h`;
the budget is `kSmoothTargetTriangles` in `src/mesh/MeshSmoothDefaults.h`.
