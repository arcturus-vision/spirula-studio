# Smooth and decimate

`spirula mesh --smooth-decimate 1` (in the GUI: Mesh, Cleanup, "Smooth &
decimate") turns a dense, noisy extraction into a light collision mesh: flat
walls and floors at a face budget (`--target-triangles`, default 100000). It
runs in `finish_mesh` after the merge passes and before repair, quality and
colour, so those still see a clean manifold and colour the final faces.

## Arcturus auto-mesh

The Trainer recognizes an Arcturus dataset by `scene.xrSceneTransform.json`
at its root or `.arcturus-manifest.json` under its images. It enables both mesh
generation and smoothing by default. After training, it writes
`<name>.collision.ply` beside the saved `<name>.ply`, including any step
suffix. The default target is 100,000 triangles.

[Send to Frame](desktop-worker.md) lists the collision mesh alongside the splat
and starting view in the scene bundle manifest. Gaussian XR installs all three
under the same scene name.
