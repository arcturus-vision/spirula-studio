# Process recordings from Steam Frame

In Spirula, enable **Accept jobs over the local network** on Home or
under **View > Local network processing**. In Gaussian XR, choose local
processing and select your Spirula worker.

Use the same trusted local network.
Network connections have no pairing or encryption; enable them only on a
network you trust.

Choose a recording on Frame, then select:

- **Process completely:** Spirula reconstructs the scene, trains the splat,
  generates a collision mesh, sends the scene to Frame's library and returns Home.
- **Upload only:** Choose **Open in Spirula** on Home, adjust your settings,
  and start processing. When finished, choose **Send to Frame**.

When **Generate collision mesh after training** is on, Spirula waits for the
mesh before sending the scene or offering it for review. If meshing fails or you
cancel it, Spirula stops delivery.

Spirula must be idle on Home to accept a new recording. If it is busy, finish
or stop the current work and return Home before retrying.

You can also send a saved PLY splat from Spirula's trainer or viewer. Save any
edits first, then choose **Send to Frame** for the connected headset. If the splat
has no XR transform, Frame starts at your current viewing position, facing your
heading with the horizon level. Send to Frame includes a matching
`<name>.collision.ply` beside the saved splat if present.

Transfers resume after reconnecting to the network.
Keep Spirula open while it processes; Gaussian XR can be closed and reopened
later to receive the result. Completed results remain available if Frame is
offline. Closing Spirula interrupts processing and requires an explicit retry.

Disabling the connection stops new submissions; accepted jobs continue. If
Gaussian XR reports incompatible versions, update the app named in its message.
