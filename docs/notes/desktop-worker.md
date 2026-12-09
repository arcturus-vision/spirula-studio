# Process recordings from Steam Frame

In Spirula, enable **Accept jobs over the local network** on Home or
under **View > Local network processing**. In Gaussian XR, choose local
processing and select your Spirula worker.

Use the same trusted local network.
Network connections have no pairing or encryption; enable them only on a
network you trust.

Choose a recording on Frame, then select:

- **Process completely:** Spirula reconstructs and trains automatically, sends
  the finished splat to Frame's library, and returns Home.
- **Upload only:** Choose **Open in Spirula** on Home, adjust your settings,
  and start processing. When finished, choose **Send to Frame**.

Spirula must be idle on Home to accept a new recording. If it is busy, finish
or stop the current work and return Home before retrying.

You can also send a saved PLY splat from Spirula's trainer or viewer. Save any
edits first, then choose **Send to Frame** for the connected headset. If the splat
has no XR transform, Frame starts at your current viewing position, facing your
heading with the horizon level.

Transfers resume after reconnecting to the network.
Keep Spirula open while it processes; Gaussian XR can be closed and reopened
later to receive the result. Completed results remain available if Frame is
offline. Closing Spirula interrupts processing and requires an explicit retry.

Disabling the connection stops new submissions; accepted jobs continue. If
Gaussian XR reports incompatible versions, update the app named in its message.
