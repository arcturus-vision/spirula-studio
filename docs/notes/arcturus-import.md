# Arcturus Vision Camera recordings

Open or drop an original Arcturus Vision Camera `.mp4` in Spirula Studio,
choose an output dataset folder, select **Built-in (GPU)** reconstruction,
and click **Create Dataset**. The camera badge identifies recordings with
supported calibration and tracking. When reconstruction succeeds, use
**Open in Trainer** and start training.

The Trainer generates a [collision mesh](mesh-smooth.md) by default for
Arcturus datasets. Smoothing and decimation target 100,000 triangles.
Turn off **Generate collision mesh after training** to skip this step.

For an aligned single recording, use [Send to Frame](desktop-worker.md) or
copy the following files from the run folder to Gaussian XR. Keep their base
names identical, including the step number if you saved multiple checkpoints.

- `<name>.ply` contains the splat.
- `<name>.xrSceneTransform.json` sets the starting view.
- `<name>.collision.ply` provides the surface for teleportation when available.

The importer reads the recording's `gpmd` AVmf/AVmd `json/v1` metadata in C++.
It retains both video tracks, separate calibrated intrinsics, each timestamp's stereo
extrinsics, and tracking poses. With I-frame selection disabled, the frame-rate field controls uniform sampling
within the selected trim (at most 500 stereo instants). Lens guesses,
sharpness selection and adaptive frame selection do not override that sampling.
Add overlapping recordings to the same dataset to reconstruct them together.
Each clip retains its own calibration and stereo pairing. Spirula aligns separate
clips through image matches and skips global tracking alignment and XR starting
view export for multi-recording datasets. The importer prefers `kb_polar_spline`
when present and falls back to `kb` / `kb4`. A malformed polar calibration stops
the import.

**Only use I-frames** is enabled by default. FPS limits the sampling rate over
paired codec keyframes; zero retains all eligible pairs. The maximum frame count
then selects a distributed subset. Sharpness and adaptive spacing do not affect
this mode. At least three paired instants with matching tracking poses are required.
Decoding verifies an I-frame marked as a keyframe at the requested timestamp.
Ordinary videos keep their usual sampling behavior.

FFmpeg is required for video decoding and can be selected in Tool locations.
No Python, COLMAP executable, or external reconstruction pipeline is used.
Pixels remain in their calibrated, unrotated sensor layout. Video previews apply
each eye's display rotation. HLG uses the
camera player's gamma-1.2 / extended-Reinhard presentation and BT.2020-to-BT.709
conversion when tagged. RGB output is sRGB.

Spirula's native SfM estimates poses and points with calibrated fisheye cameras.
Focal lengths may refine; principal point and distortion remain fixed. CPU
bundle adjustment is used on the validated macOS path. The largest component
must register at least half the sampled views and contain sparse points.
For a single recording, a similarity fit establishes metric scale and the first
registered camera anchors orientation to tracking. A failed coverage or alignment check leaves the
intermediate files for diagnosis and does not report a completed import.

The dataset retains `.arcturus-poses.txt` and `.arcturus-manifest.json` for each
recording. A successful single-recording alignment also produces
`.arcturus-raw-sparse/`, `alignment.json`, and `scene.xrSceneTransform.json`.
New aligned reconstructions use Spirula's +Z-up world frame and keep metric scale
and native fisheye projection. The XR starting view uses a registered camera nearest
the median camera position, its MP4 display rotation, and a level horizontal heading.
The sidecar expresses that camera pose in the same world frame as the splat.
The trainer copies the sidecar only
with no scene centering, relative scale 1, and Y-up export disabled.

Frame reuse requires a completed native import marker matching source size,
modification time, import version, sampling mode and sampling count. Interrupted extraction is
retained; restarting replaces its generated frames. Use a fresh dataset folder
for independent experiments. For a single recording, reconstruction reuse also requires a successful
`.arcturus-aligned` marker and matching reconstruction settings. A new attempt
invalidates that marker until alignment succeeds. The original MP4 is never changed.

## KBPolarSpline

KBPolarSpline applies the recorded periodic bicubic radial/tangential correction
to KB4-projected pixels. The supported grid has five angular columns and five
stored radial rows, preceded by two fixed zero rows. Radius clamps at the grid
boundary and angle wraps. Projection evaluates the spline directly, without the
tracking runtime's approximate LUT. The inverse solves for the original ray.
Images are not remapped; normal training resolution reduction is unchanged.

The manifest model is `kb-polar-spline`. Its 61 parameters are `fx fy cx cy
k1 k2 k3 k4 nodeSpacingR scaledU scaledV`, then 25 `sR` and 25 `sT` values in
radial-major order. The sparse camera record uses Spirula's extension ID 1001,
`KB_POLAR_SPLINE`; unmodified external COLMAP readers do not support that ID.
PLY exports contain splats and remain compatible with ordinary splat viewers.

Focal lengths may refine. Principal point, radial polynomial, spline coefficients,
and grid scales remain fixed. This model routes bundle adjustment to the CPU;
training and rendering evaluate its projection and derivatives on the GPU through
the shared Slang implementation for Vulkan and CUDA. The normalized training
coefficient layout preserves the original unscaled-pixel spline domain when the
image resolution changes.

`polar_camera_test` checks GPU projected means and covariances against host
projection and numerical derivatives. The shared backend parity fixtures include
nonzero polar splines. `sfm_arcturus_test` checks metadata selection, projection,
inversion, BA Jacobians, and parameter serialization.

## Import and training settings

The Arcturus Vision import preset is selected when supported recordings are
detected. Explicit preset choices and restored settings take precedence.
It uses both eyes, I-frames, pose-assisted pair selection, fixed distortion, and
a 130-degree full-angle mask. Left-only and right-only imports retain the selected
eye's calibration and tracking. FPS remains editable when selecting the preset.

Each mask is computed from the recorded KB4 or KBPolarSpline calibration and
intersected with segmentation or editor masks. It applies to feature matching and
training without requiring segmentation weights. Changing eyes rebuilds frames;
changing the mask angle rebuilds masks and masked reconstruction.

**Open in Trainer** selects the **Arcturus Vision** training preset for an
Arcturus dataset when no training preset or settings have been chosen.
The preset uses SH0, 30,000 iterations, a
1.5 million Gaussian cap, and half-width/half-height images. It ignores masked
pixels and preserves native camera projection and the metric tracking frame.
Checkpoint resumes retain their saved settings.

## Pair selection and navigation

Native stereo manifests include `stereo_groups`. Selection scores one eye per
instant and expands selected links to both eyes. `--no-stereo-selection` disables
this grouping. `--tracking-selection` uses recorded poses to shortlist candidates,
with independent visual audit pairs and normal matching and geometric verification.
Missing poses use visual selection. Weak or disconnected matches, inadequate image
coverage, or poor reconstruction agreement trigger a full visual search.
The GUI exposes this as **Use dataset poses to speed up image-pair selection**.
Adding a second video turns it off by default. You can enable it manually.

Aligned models record `up_axis 0 0 1` in `sparse/0/gauge.txt`. Display rotation
adjusts the live preview without rotating calibrated images or reconstructed
geometry.

## Trimmed imports

The preview trim uses an inclusive start and exclusive end, in recording seconds.
Arcturus extraction applies that interval before I-frame/FPS sampling and the frame
cap. Uniform sampling also stays within the trim. Original timestamps and tracking
poses are preserved. Trims with fewer than three usable instants cannot reconstruct.

The preview estimates selected instants, reconstruction eyes, and total images
using the importer's selector. A background ffprobe packet scan supplies paired
I-frame timestamps; if unavailable, the preview reports that instead of using
video FPS as a substitute. Extraction can still fall back to an FFmpeg decode scan.
Changing the trim invalidates cached extraction so frames are rebuilt.
