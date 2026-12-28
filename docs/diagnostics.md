# Race diagnostics on the LAN

Run **TM Webhooks (Development)** on the gaming PC and the receiver on Svetlana. Turbo and Next use the same development plugin. It includes the seven normal webhooks and a separate, opt-in raw race probe. Recording works without a browser. An agent can [read the files directly](#read-a-recording-directly) even after the receiver stops.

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

1. Make sure the [receiver on Svetlana](#receiver-on-svetlana) is listening on `10.0.1.2:8765`. The current [race inspector](http://10.0.1.2:8766/) is optional.
2. Start the game. Press **F3** to open Openplanet. Under **Developer → Signature Mode**, select **Developer** for this unsigned build. Load **TM Webhooks (Development)** or reload plugins if necessary.
3. Select **TM Webhooks diagnostics → Start capture**. Enter a local race. Look for **Turbo · Local race** or **Next · Local race**, an advancing frame number and a count of readings. Capture starts off on each plugin load.

Diagnostics connect automatically when you start capture. Leave the normal webhook URL empty for diagnostics alone. To compare normal events in the **Webhooks** tab, set the development plugin's **Webhook → Endpoint URL** to `http://10.0.1.2:8766/webhook` and leave the authentication token empty. You can keep using your own normal webhook endpoint instead. Only normal events go there.

## Try a race

- Search for `Position`, `WorldVel`, `InputGasPedal` or `WheelsContactCount`. The class and indexed path distinguish local cars and different sources for the same car. Search for `DamageHullRatio` in Turbo. Try `OnVehicleCollision` and `OnVehicleVsVehicleCollision` in Next. The game decides whether an event is available. The probe never guesses a crash.
- An orange timeline mark indicates a frame with pending events. Select a frame or choose **Pause view**, then **Bytes** for a field's original payload. Pause holds the display while the plugin keeps sending. **Events** shows up to 150 recent event fields, including repeated codes. Select the frame number to see the source. **Availability** distinguishes null links, empty collections, failed casts, excluded fields, limits and failed reads.
- For a name field in a separate offline setup menu, choose **Inspect this offline setup screen**. Look for `ControlId` or `CControlEntry.IdName`. Verify the focused name control with a disposable name. Enter its exact ID in **Settings → TM Webhooks (Development) → Local diagnostics → Verified name control ID**. That ID allows names of other lengths on the approved setup frame or local results screen. The setting defaults to empty. Password controls are excluded. Changing the approved menu frame ends setup access.
- For game-owned custom events, check the event's name and purpose first. Set **Verified race event name** to that exact name to include the corresponding extra argument fields during a local race. Clear both verification settings after testing. Unknown payloads, keyboard events, chat and account credentials stay out of diagnostics.
- Use **Read map again** to repeat the chunked map scan. **Stop capture** ends the connection and closes the recording. A reconnect or game switch starts a separate recording.

## Test event timing

Use the matching receiver and development plugin for this test. The updated receiver can still read earlier recordings. The test starts automatically with local race capture on both games. It leaves the normal webhook path alone.

1. In Turbo Arcade, start capture before the countdown. Cross a checkpoint, respawn once after it and finish. To exercise the score table, finish the remaining attempts and register a name. Stop capture after the results appear.
2. In the saved recording, choose **Jump to sample → Race event** and open **Events**. This mark identifies the start of a run of samples with race rules events in the extra callbacks. The orange **Game event** indicator also covers UI events and ordinary render-time observations. The webhook markers use delivery time.
3. Check the callback, frame and time beside each event. Select its frame number to inspect the fields and original bytes. In **Availability**, search for `PendingEvents` to see empty queues or read problems. An early `WayPoint` followed by an empty queue at the same path in `Render` is evidence that render-only capture missed an event. A callback with no recorded read gives no evidence about that queue.

The probe checks race rules in `BeforeScripts`, `MainLoop`, `GameLoop`, `AfterScripts` and `SimulationStep`, in addition to `Render`. The script boundaries also check playground UI handlers and visible local result pages. Each reading carries the clocks from its own callback. Several physics steps can share a frame number. The same event can appear at multiple times or through multiple paths. The inspector preserves these observations separately. A game build can leave a callback unused or never expose a pending event.

## Test initials and ghosts

1. Start capture before entering a local race. In Turbo Arcade, complete all attempts. Leave the initials visible for a moment, confirm three uppercase letters such as `OLE`, and stay on the results screen for a few seconds before stopping capture. No manual setup action or control ID is needed for this test.
2. Open the saved recording. Under **Jump to sample**, look for **Local results**, **Entry text**, **Short label** and **EntrySubmit**. Search for the initials, `SelectedName`, `SelectedNickname` or `GhostNickname`. Compare with another set of initials on a second run. A visible label can also be a menu word. Only the game can confirm whether it accepted the name.
3. To test a built-in ghost, also try a solo or campaign map with a medal or author opponent selected if available. Look for **Medal ghost**, **Validation ghost** or **Author ghost**. In **Availability**, check `MedalGhosts`, `ChallengeGhostInfos` and `RaceValidateGhost` if those marks are absent. Next tries `Map_GetAuthorGhost` once when the map is loaded. **Read map again** repeats the query.

During local results the probe checks visible plain entries for three uppercase letters and display labels for one or three letters, including styled letters. It sends each original string, control path and index separately. The probe also reads selected names, ghost nicknames and Next trigrams. It skips passwords, keystrokes and chat. Only test with names you are comfortable sharing on the receiver LAN.

Ghost data consists of exposed game fields, including race times, identity, recording context and any available result splits. Player replays, embedded clip ghosts, validation ghosts and medal slots have separate paths. The probe never assigns a medal from an array index. It does not download ghosts or save playable GBX files.

## Record and review a full race

1. Choose **Start capture** before the countdown. Check that **Recording** shows a growing sample count in the [inspector](http://10.0.1.2:8766/). Recording works with the browser closed and with the normal webhook URL empty.
2. Drive one or more races. Choose **Stop capture** after the last finish. The receiver saves all complete diagnostic frames from the connection, including the countdown, restarts and approved offline screens. Anything the game skipped or the sender dropped is unavailable.
3. Choose the session by game and date in **Recording**. The timeline spans the entire connection. Drag the slider, enter a sample number, or use the arrows to advance one frame at a time. **Bytes** shows the original field payload. **Events** shows the selected frame's pending events. **Back to live** resumes the rolling view.
4. **Download .tmw** streams the full binary recording, including the enum dictionary. The live timeline still shows up to 600 frames or 32 MiB. You can review a recording in progress and choose **Load latest frames** to refresh the timeline. Downloads include complete packets up to the start of the download.

**Jump to sample** marks the first frame of each continuous observation. These marks work without normal webhooks. When the same PC also sends normal webhooks, the list includes the sample most recently received at delivery time. Network delay and retries can shift those marks relative to the game event. The receiver stores only the webhook type and sample number in a separate file. It keeps up to 40 normal request bodies in memory for the live **Webhooks** tab. Those bodies and authentication headers are excluded from recordings.

### Server storage

Recordings live under `~/.local/share/tm-webhooks/recordings/` on Svetlana, outside Git. Each connection gets a new file. A `.tmw` contains the unmodified wire packets in order. The `.tmw.idx` file speeds up seeking and the optional `.tmw.marks` holds navigation marks. Keep the three together when moving a session. An interrupted final packet is excluded from replay. A standalone `.tmw` can be reindexed when opened.

The original Turbo sample used about 230 MB per minute. Actual usage depends on the map, frame rate and available fields. Files remain until removed on the server. The receiver checks free space before recording and every 32 MiB, reserving 5 GiB. If a write fails or space runs low, the inspector reports the error and live reception continues. Free space and restart capture to begin a new recording.

Treat captures as private. They can contain player names, approved offline name fields and local map data. The LAN inspector can read saved sessions even after the game disconnects.

## Troubleshooting and removal

- **Waiting for receiver** — Check that the gaming PC is on `10.0.1.0/24` and can open the inspector. Run `Test-NetConnection 10.0.1.2 -Port 8765` in PowerShell to check the diagnostic connection. Stop any other active game capture before connecting.
- **HTTP 403** — The Openplanet log identifies a rejected client address, Host or Origin. If the PC reaches the receiver through a private overlay network, its source IP can differ from its home LAN address. See the receiver option below. Keep using `http://10.0.1.2:8766/webhook`.
- **Waiting for local play** — Check the reason shown in the diagnostics menu or the latest `[diagnostics]` log entry. Try a local Arcade or campaign race with a controlled player. Network sessions and ambiguous contexts are excluded. The offline screen action requires a visible game menu frame outside a playground.
- **Missing fields** — Available classes, queues and screen controls vary by build and mode. The game can consume an event between callbacks. A silent event list is a useful test result. Check the Openplanet log for `[diagnostics]` warnings about unavailable timing contexts or failed queue reads. If the plugin fails to load, check the first compiler error and confirm the three Next dependencies.
- **Dropped frames** — A stalled connection can exhaust the 4 MiB sender budget. The probe drops entire unsent frames and reports the count. Try a smaller map. Normal webhook delivery uses a separate queue.
- **Remove** — Stop capture, disable the development plugin and remove `tm-webhooks-dev.op` from each Plugins folder where you installed it. Restore your previous signature mode and re-enable the regular plugin.

## Receiver on Svetlana

Run `bun dev/inspect.ts` at the repository root on the server. It binds to `10.0.1.2`, accepts one game connection at a time on TCP 8765 and serves the inspector and optional normal webhook endpoint on HTTP 8766. By default the receiver accepts source addresses in `10.0.1.0/24`. Anyone on that LAN can read or submit data without a password. Keep the ports private and stop the process with Ctrl+C when testing is done.

If the gaming PC connects through Tailscale, use `bun dev/inspect.ts --sender=100.100.100.20` with the example address replaced by that PC’s exact IPv4 address as seen by the server. The additional address can send the binary stream and post normal webhooks. The inspector, downloaded captures and all other reads remain restricted to the LAN. The host and origin checks still apply. The option lasts for that receiver process.

The **Recording** menu lets you review saved sessions without stopping live reception. To open a standalone file instead, stop the receiver and run `bun dev/inspect.ts path/to/race.tmw`. This mode serves just that file with the game socket closed. Restart without the filename for live tests.

## Updating the readers

After editing the [API inventory](race-diagnostics-apis.html) or generator, run `node dev/build.mjs --update-readers` and commit both generated AngelScript readers with the change. Run `node dev/build.mjs` to check for drift and package the development plugin under `dist/dev/`. These commands need the `zip` utility.

Run `node --test tests/diagnostics.mjs` with Node 22 or newer, Python 3, Bash, zip and unzip available. The release workflow checks the production archive against the release manifest and source files before uploading it.

## Read a recording directly

Run this from the repository root on Svetlana. It opens the newest Turbo recording, reads the first webhook marker or the last saved sample, and prints each matching field with its original bytes. Set `TMW_GAME=next` for Next. To reproduce a finding, set `TMW_ID` to the filename without `.tmw`, `TMW_SAMPLE` to a one-based sample number and `TMW_FIELD` to the exact field name.

```bash
bun - <<'JS'
import { homedir } from 'node:os'
import { join } from 'node:path'
import { catalog } from './dev/catalog.mjs'
import { Recordings } from './dev/receiver/recordings.mjs'
import { decode } from './dev/receiver/protocol.mjs'

const api = catalog(await Bun.file('docs/race-diagnostics-apis.html').text())
const directory = join(homedir(), '.local/share/tm-webhooks/recordings')
const archive = new Recordings({ directory, api })
const game = process.env.TMW_GAME || 'turbo'
const id = process.env.TMW_ID || archive.list().find(r => r.game === game && !r.clip)?.id
if (!id) throw Error('No recording for ' + game)
const session = await archive.open(id)
if (!session?.index.count) throw Error('Unknown or empty recording ' + id)
const sample = Number(process.env.TMW_SAMPLE || session.markers[0]?.id || session.index.count)
const packet = archive.read(session, sample)
if (!packet) throw Error('Unknown sample ' + sample)
const { rows, summary } = decode(packet, session.api, session.codes, true)
console.log({ id, sample, total: session.index.count, partial: !!session.partial, summary })
for (const row of rows) {
  if (row.name !== (process.env.TMW_FIELD || 'DisplaySpeed')) continue
  const bytes = row.status ? undefined : packet.subarray(row.offset, row.offset + row.length)
  console.log({ ...row, hex: bytes?.toString('hex') })
}
JS
```

For a full scan, iterate from 1 through `session.index.count` and decode one packet at a time. Keep the indexed path, callback, field type and sample number with each finding. The decoder formats `row.value` for display. Compare the byte slices for exact equality. An unavailable reading has a status instead of bytes.

Check `session.partial` for an incomplete tail and `summary.dropped` for sender loss. A clean file can still have missed frames. The current `session.markers` record arrival positions only. Older recordings cannot recover webhook bodies from these markers.

The [recorder proposal](race-recorder-concept.html) describes saving every accepted webhook body alongside the raw diagnostics. That storage change is pending.
