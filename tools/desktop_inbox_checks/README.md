# Native GUI inbox transport checks

The driver simulates the GUI's claim/progress/completion callbacks without a GPU.
Run from the repository root (with a C/C++ compiler and Python 3):

```sh
cc -Isrc -c src/external/miniz.c -o /tmp/inbox-miniz.o
c++ -std=c++17 -Isrc tools/desktop_inbox_checks/driver.cpp \
  src/app/gui/DesktopInbox.cpp src/app/webviewer/HttpServer.cpp \
  /tmp/inbox-miniz.o -o /tmp/inbox-driver
python3 tools/desktop_inbox_checks/check.py /tmp/inbox-driver
```

Leave UDP 9488 free for the test. Optional end-to-end checks use a separately
built Gaussian XR desktop test client; its source is not needed to build Spirula.
Set `DESKTOP_WORKER_CLIENT` to that executable and `DESKTOP_WORKER_CAPTURE` to a
real test MP4. The client exercises discovery, verified installation, and repeat
processing by packing and uploading the recording's I-frames.
Set `DESKTOP_INBOX_DISCOVERY_PORT` to a free UDP port to leave a running GUI
untouched. The client is seeded with the isolated test inbox as its selected peer.
The test uses temporary files and loopback requests only.

This checks transport and durable state. It does not replace a GUI walkthrough:
verify the View menu toggle, automatic reconstruction/training, review-mode stops
at reconstruction and training settings, desktop option edits, final delivery,
and cleanup of the isolated test instance. Use separate ports and configuration
directories to keep these checks independent of other running instances.

The inbox checks compare UDP and HTTP identities, test full and ranged result
responses, reject invalid ranges, and preserve manual-send receipts on restart.

Set `DESKTOP_RECEIVER_CLIENT` to the Gaussian XR transfer-test executable to
verify desktop-originated delivery with the real client. The fixture starts with
no uploaded recording, registers Frame, receives the saved PLY and sidecar, and
checks installation and acknowledgment. The native checks also cover Home
readiness, connection disabling, recipient filtering, and restart persistence.

## Automatic GUI handoff

Launch a separate GUI with `SS_GUI_AUTOMATION=1` and an isolated
`XDG_CONFIG_HOME` (or `APPDATA` on Windows). Leave ports 9487/9488 free.
Load an existing dataset, return Home, and enable the worker connection.
Then run:

```sh
python3 tools/desktop_inbox_checks/gui_check.py \
  --config-dir "$XDG_CONFIG_HOME/spirula-studio" --capture recording.mp4
```

Use a short ArcVisCam recording and the normal cached feature models. The check
submits two **successive** three-step jobs, with at most 14 extracted frames each.
It verifies that each new dataset replaces the previously loaded dataset,
training and export finish without clicks, Home returns automatically, and the
result archive and its scene payloads match their advertised hashes. It never
submits a second job while the first is active. Close the isolated GUI afterward.
The transport checks separately verify busy rejection before capture upload and
preservation of resumable accepted uploads.

## Upload verification concurrency

This check pauses hashing while the simulated GUI inserts a delivery or cancels
an upload. Compile the isolated driver with AddressSanitizer:

```sh
c++ -std=c++17 -fsanitize=address -g -Isrc \
  tools/desktop_inbox_checks/verification_driver.cpp \
  src/app/webviewer/HttpServer.cpp /tmp/inbox-miniz.o -o /tmp/inbox-verification
python3 tools/desktop_inbox_checks/verification_check.py /tmp/inbox-verification
```
