# TM Webhooks local diagnostics

The development plugin runs the seven normal webhooks and a separate, opt-in raw race probe. The Windows kit supports Trackmania Turbo and Trackmania Next (2020) on x64 PCs. The game and the receiver run on the same PC. No Bun installation is needed for the Windows kit.

## Install

1. Install Openplanet for each game. For Next, also install MLHook, MLFeedRaceData and VehicleState. Launch each game once so its Openplanet folders exist. Disable the regular TM Webhooks plugin and close the game before installing the development copy.
2. Extract **tm-webhooks-windows.zip**. Run **Install.cmd** to copy **tm-webhooks-dev.op** into each detected Openplanet Plugins folder. The script prompts before replacing an existing development file. For a manual installation, copy that one file into the game's Plugins folder. The usual paths are `%USERPROFILE%\OpenplanetNext\Plugins` and `%USERPROFILE%\OpenplanetTurbo\Plugins`.
3. Start **RaceReceiver.exe** and leave its console open. The [race inspector](http://127.0.0.1:8766/) runs on this PC. The receiver accepts diagnostic TCP connections on `127.0.0.1:8765` and serves the inspector on `127.0.0.1:8766`. Neither listener is exposed to the LAN.
4. Start the game. Press **F3** to open Openplanet. Under **Developer → Signature Mode**, select **Developer** for this unsigned build. Load **TM Webhooks (Development)** or reload plugins if necessary.
5. Open **TM Webhooks diagnostics → Start capture** in the Openplanet menu. Enter a local race. The inspector should show the game, the Openplanet frame number, and a count of readings. Capture starts off on each plugin load.

Leave the normal webhook URL empty for diagnostics alone. To compare normal events in the **Webhooks** tab, set the development plugin's **Webhook → Endpoint URL** to `http://127.0.0.1:8766/webhook` and leave the authentication token empty. You can also keep using your own normal webhook endpoint. Only normal events go there. Running the regular plugin at the same time can duplicate deliveries.

## Try a race

- Search for `Position`, `WorldVel`, `InputGasPedal` or `WheelsContactCount`. The class and indexed path distinguish local cars and different sources for the same car. Search for `DamageHullRatio` in Turbo. Try `OnVehicleCollision` and `OnVehicleVsVehicleCollision` in Next. The game decides whether an event is available. The probe never guesses a crash.
- An orange timeline mark indicates a frame with pending events. Select a frame or choose **Pause view**, then **Bytes** for a field's original payload. Pause holds the display while the plugin keeps sending. **Events** shows up to 150 recent event fields, including repeated codes. Select the frame number to see the source. **Availability** distinguishes null links, empty collections, failed casts, excluded fields, limits and failed reads.
- To discover an offline name field, open the game's offline setup screen, then choose **Inspect this offline setup screen**. Only approve a local screen. Look for `ControlId` or `CControlEntry.IdName`. Verify the focused name control with a disposable name. Enter its exact ID in **Settings → TM Webhooks (Development) → Local diagnostics → Verified name control ID**. Read `Value` or `String` alongside `EntrySubmit` and the player roster. The setting defaults to empty. Password controls are excluded. Changing the approved menu frame ends setup access. Some screens may expose only the resulting roster.
- For game-owned custom events, check the event's name and purpose first. Set **Verified race event name** to that exact name to include the corresponding extra argument fields during a local race. Clear both verification settings after testing. Unknown payloads, keyboard events, chat and account credentials stay out of diagnostics.
- Use **Read map again** to repeat the chunked map scan. **Stop capture** ends the connection. Save before reconnecting, switching games or closing the receiver.

## Save and inspect

**Save capture** downloads a binary `.tmw` file containing the current rolling buffer, including the native enum dictionary. The receiver holds at most 600 diagnostic frames or 32 MiB of frame bytes, whichever comes first. It keeps up to 40 normal webhook requests separately. Those requests are excluded from the binary download. A new diagnostic connection replaces the previous frame buffer. Nothing is logged to disk automatically.

To review a saved capture, close the receiver and drag the `.tmw` file onto the matching **RaceReceiver.exe**. Replay opens the inspector with the recorded frames and keeps the game connection closed. Use the timeline to inspect a frame. Close the console and start the executable normally for the next live test.

The viewer formats values for reading and shows known enum names beside their numeric codes. It retains original bytes independently. Treat saved captures as private because they can contain player names and local map information.

## Troubleshooting and removal

- **Waiting for receiver** — Start the matching executable on the gaming PC. Close any other receiver or port forward using 8765 or 8766. If the browser did not open, visit [the local inspector](http://127.0.0.1:8766/).
- **Waiting for local play** — Try a local campaign race with a controlled player. Network sessions and ambiguous contexts are excluded. The offline screen action requires a visible game menu frame outside a playground.
- **Missing fields** — Available classes, queues and screen controls vary by build and mode. Openplanet reads at render cadence. The game can consume an event between frames. A silent event list is a useful test result. If the plugin fails to load, check the Openplanet log for the first compiler error and confirm the three Next dependencies.
- **Dropped frames** — A stalled connection can exhaust the 4 MiB sender budget. The probe drops entire unsent frames and reports the count. Try a smaller map. Normal webhook delivery uses a separate queue.
- **Remove** — Stop capture, close the receiver, disable the development plugin and remove `tm-webhooks-dev.op` from both Plugins folders. Restore your previous signature mode and re-enable the regular plugin.

## Build from source

From the repository root, run `bun dev/build.mjs` for the development plugin and `bun dev/inspect.ts` for the receiver. The build requires the `zip` command. Use `bun dev/build.mjs --windows` for the full Windows kit. Bun may download its Windows x64 compilation target on first use. Outputs land under `dist/dev/`. To replay a capture from source, append its path to `bun dev/inspect.ts`.

Run `node --test tests/diagnostics.mjs` with Node 22 or newer, Python 3, Bash, zip and unzip available. The release scripts keep their original inputs. Only the development build stages the probe and generated readers. The release workflow checks the final archive against the release manifest and source files before uploading it.
