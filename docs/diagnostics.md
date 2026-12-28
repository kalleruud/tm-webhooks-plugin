# Race diagnostics on the LAN

Run **TM Webhooks (Development)** on the gaming PC and open the [race inspector](http://10.0.1.2:8766/) in a browser. The receiver runs on Svetlana. Turbo and Next use the same development plugin. It includes the seven normal webhooks and a separate, opt-in raw race probe.

## Install on the gaming PC

Install Openplanet for the game and launch it once. Disable the regular **TM Webhooks** plugin to avoid duplicate webhook deliveries, then close the game. Turbo needs no helper plugins. Next requires MLHook, MLFeedRaceData and VehicleState.

From the repository root in PowerShell, switch to the development branch for the first test.

```powershell
git fetch origin
git switch feat/race-diagnostic-mode
```

For Turbo, update the checkout and build directly into the Plugins folder.

```powershell
git pull --ff-only
.\scripts\build-op.ps1 diagnostics "$env:USERPROFILE\OpenplanetTurbo\Plugins"
```

For Next, use `.\scripts\build-op.ps1 diagnostics "$env:USERPROFILE\OpenplanetNext\Plugins"`. The script creates or replaces only `tm-webhooks-dev.op`. The readers for both games are in Git. PowerShell needs no extra build tools. The `all` target still produces the regular `tm-webhooks.op`.

## Start capture

1. Open [http://10.0.1.2:8766/](http://10.0.1.2:8766/). The inspector should be listening on `10.0.1.2:8765`.
2. Start the game. Press **F3** to open Openplanet. Under **Developer → Signature Mode**, select **Developer** for this unsigned build. Load **TM Webhooks (Development)** or reload plugins if necessary.
3. Select **TM Webhooks diagnostics → Start capture**. Enter a local race. Look for **Turbo · Local race** or **Next · Local race**, an advancing frame number and a count of readings. Capture starts off on each plugin load.

Diagnostics connect automatically when you start capture. Leave the normal webhook URL empty for diagnostics alone. To compare normal events in the **Webhooks** tab, set the development plugin's **Webhook → Endpoint URL** to `http://10.0.1.2:8766/webhook` and leave the authentication token empty. You can keep using your own normal webhook endpoint instead. Only normal events go there.

## Try a race

- Search for `Position`, `WorldVel`, `InputGasPedal` or `WheelsContactCount`. The class and indexed path distinguish local cars and different sources for the same car. Search for `DamageHullRatio` in Turbo. Try `OnVehicleCollision` and `OnVehicleVsVehicleCollision` in Next. The game decides whether an event is available. The probe never guesses a crash.
- An orange timeline mark indicates a frame with pending events. Select a frame or choose **Pause view**, then **Bytes** for a field's original payload. Pause holds the display while the plugin keeps sending. **Events** shows up to 150 recent event fields, including repeated codes. Select the frame number to see the source. **Availability** distinguishes null links, empty collections, failed casts, excluded fields, limits and failed reads.
- To discover an offline name field, open the game's offline setup screen, then choose **Inspect this offline setup screen**. Only approve a local screen. Look for `ControlId` or `CControlEntry.IdName`. Verify the focused name control with a disposable name. Enter its exact ID in **Settings → TM Webhooks (Development) → Local diagnostics → Verified name control ID**. Read `Value` or `String` alongside `EntrySubmit` and the player roster. The setting defaults to empty. Password controls are excluded. Changing the approved menu frame ends setup access. Some screens may expose only the resulting roster.
- For game-owned custom events, check the event's name and purpose first. Set **Verified race event name** to that exact name to include the corresponding extra argument fields during a local race. Clear both verification settings after testing. Unknown payloads, keyboard events, chat and account credentials stay out of diagnostics.
- Use **Read map again** to repeat the chunked map scan. **Stop capture** ends the connection. Save before reconnecting, switching games or closing the receiver.

## Save and inspect

**Save capture** downloads a binary `.tmw` file containing the current rolling buffer, including the native enum dictionary. The receiver holds at most 600 diagnostic frames or 32 MiB of frame bytes, whichever comes first. It keeps up to 40 normal webhook requests separately. Those requests are excluded from the binary download. A new diagnostic connection replaces the previous frame buffer. Nothing is logged to disk automatically.

The viewer formats values for reading and shows known enum names beside their numeric codes. It retains original bytes independently. Treat saved captures as private because they can contain player names and local map information.

## Troubleshooting and removal

- **Waiting for receiver** — Check that the gaming PC is on `10.0.1.0/24` and can open the inspector. Run `Test-NetConnection 10.0.1.2 -Port 8765` in PowerShell to check the diagnostic connection. Stop any other active game capture before connecting.
- **HTTP 403** — The Openplanet log identifies a rejected client address, Host or Origin. If the PC reaches the receiver through a private overlay network, its source IP can differ from its home LAN address. See the receiver option below. Keep using `http://10.0.1.2:8766/webhook`.
- **Waiting for local play** — Check the reason shown in the diagnostics menu or the latest `[diagnostics]` log entry. Try a local Arcade or campaign race with a controlled player. Network sessions and ambiguous contexts are excluded. The offline screen action requires a visible game menu frame outside a playground.
- **Missing fields** — Available classes, queues and screen controls vary by build and mode. Openplanet reads at render cadence. The game can consume an event between frames. A silent event list is a useful test result. If the plugin fails to load, check the Openplanet log for the first compiler error and confirm the three Next dependencies.
- **Dropped frames** — A stalled connection can exhaust the 4 MiB sender budget. The probe drops entire unsent frames and reports the count. Try a smaller map. Normal webhook delivery uses a separate queue.
- **Remove** — Stop capture, disable the development plugin and remove `tm-webhooks-dev.op` from each Plugins folder where you installed it. Restore your previous signature mode and re-enable the regular plugin.

## Receiver on Svetlana

Run `bun dev/inspect.ts` at the repository root on the server. It binds to `10.0.1.2`, accepts one game connection at a time on TCP 8765 and serves the inspector and optional normal webhook endpoint on HTTP 8766. By default the receiver accepts source addresses in `10.0.1.0/24`. Anyone on that LAN can read or submit data without a password. Keep the ports private and stop the process with Ctrl+C when testing is done.

If the gaming PC connects through Tailscale, use `bun dev/inspect.ts --sender=100.100.100.20` with the example address replaced by that PC’s exact IPv4 address as seen by the server. The additional address can send the binary stream and post normal webhooks. The inspector, downloaded captures and all other reads remain restricted to the LAN. The host and origin checks still apply. The option lasts for that receiver process.

To review a saved capture on the server, stop the live process and run `bun dev/inspect.ts path/to/race.tmw`. Replay serves the saved frames at the same inspector URL with the game connection closed. Restart without the filename for live tests.

## Updating the readers

After editing the [API inventory](race-diagnostics-apis.html) or generator, run `node dev/build.mjs --update-readers` and commit both generated AngelScript readers with the change. Run `node dev/build.mjs` to check for drift and package the development plugin under `dist/dev/`. These commands need the `zip` utility.

Run `node --test tests/diagnostics.mjs` with Node 22 or newer, Python 3, Bash, zip and unzip available. The release workflow checks the production archive against the release manifest and source files before uploading it.
