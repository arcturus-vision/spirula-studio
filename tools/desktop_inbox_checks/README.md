# Desktop inbox checks

Run from the repository root. The native checks use temporary job directories
and loopback ports. They require Python 3 and a C/C++ compiler.

## Worker transport

The driver simulates GUI progress to test discovery, upload and retry,
job state across restarts, and result delivery.

```sh
cc -Isrc -c src/external/miniz.c -o /tmp/inbox-miniz.o
c++ -std=c++17 -Isrc tools/desktop_inbox_checks/driver.cpp \
  src/app/gui/DesktopInbox.cpp src/app/webviewer/HttpServer.cpp \
  /tmp/inbox-miniz.o -o /tmp/inbox-driver
python3 tools/desktop_inbox_checks/transport_check.py /tmp/inbox-driver
```

## Concurrent upload verification

Reuse the miniz object above. This check pauses hashing while the GUI inserts
a delivery or cancels the upload.

```sh
c++ -std=c++17 -fsanitize=address -g -Isrc \
  tools/desktop_inbox_checks/verification_driver.cpp \
  src/app/webviewer/HttpServer.cpp /tmp/inbox-miniz.o -o /tmp/inbox-verification
python3 tools/desktop_inbox_checks/verification_check.py /tmp/inbox-verification
```

## Automatic GUI handoff

Start a separate GUI with `SS_GUI_AUTOMATION=1`, an isolated `XDG_CONFIG_HOME`
(or `APPDATA` on Windows), and ports 9487/9488 free. Load a dataset, return Home
and enable the worker. Use a short Arcturus Vision Camera recording and cached
feature models. The check runs two successive three-step jobs and verifies both
exports. Close the test GUI afterward.

```sh
python3 tools/desktop_inbox_checks/gui_check.py \
  --config-dir "$XDG_CONFIG_HOME/spirula-studio" --capture recording.mp4
```
