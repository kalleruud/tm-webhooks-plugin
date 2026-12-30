# Race diagnostics on the LAN

Run **TM Webhooks (Development)** on the gaming PC and the recorder on a machine running Bun on your private network. Turbo and Next use the same development plugin. It includes the seven normal webhooks and a separate, opt-in raw race probe. Recording works without a browser. An agent can [read the files directly](#read-a-recording-directly) even after the receiver stops.

## Install on the gaming PC

Install Openplanet for the game and launch it once. Close the game before replacing the archive. Turbo needs no helper plugins. Next requires MLHook, MLFeedRaceData and VehicleState.

From the repository root in PowerShell, update your checkout and build directly into Turbo's Plugins folder. Use the `develop` branch for the latest merged changes.

```powershell
git pull --ff-only
.\scripts\build-op.ps1 diagnostics "$env:USERPROFILE\OpenplanetTurbo\Plugins"
```

For Next, use `.\scripts\build-op.ps1 diagnostics "$env:USERPROFILE\OpenplanetNext\Plugins"`. Both `diagnostics` and `all` write **tm-webhooks.op**. Installing one replaces the other. The development build still appears as **TM Webhooks (Development)** in Openplanet. The build script moves any old `tm-webhooks-dev.op` in the destination to a `.disabled` backup to prevent duplicate loading. Disable any additional manually installed copies.

## Start the receiver

Run this from the repository root on the machine that will store the files. Keep it running while playing.

```bash
bun dev/inspect.ts
```

The recorder selects one private IPv4 interface, preferring a LAN adapter over virtual bridges. Copy the actual URLs it prints. For example, a receiver with address `192.168.1.20` prints these two settings.

```text
Local diagnostics → Receiver URL   tcp://192.168.1.20:8765
Webhook → Endpoint URL             http://192.168.1.20:8766/webhook
```

- To choose an interface, run `bun dev/inspect.ts --host=192.168.1.20` with the receiver's own address. For same-machine testing use `--host=127.0.0.1`. Loopback is the fallback when there is no private IPv4 adapter.
- The recorder accepts submissions from the selected interface's subnet. If the gaming PC reaches the receiver from another subnet or through Tailscale, append `--sender=100.100.100.20` with the PC's exact source address. This allows that one extra sender for the life of the process.
- Keep both ports private. The recorder accepts one TCP connection at a time on 8765 and only `POST /webhook` on HTTP 8766. There are no browser pages or download routes. It checks the sender, HTTP Host and Origin. It does not require a token.
- The receiver logs the session ID at start, the sample count at close and any errors. Ctrl+C closes the recording.

## Start capture

1. Start the game. Press **F3** to open Openplanet. Under **Developer → Signature Mode**, select **Developer** for this unsigned build. Load **TM Webhooks (Development)**.
2. In plugin settings, paste the printed `tcp://` URL into **Local diagnostics → Receiver URL**. Stop and restart capture after changing it. A missing or invalid address leaves capture off.
3. Check **Webhook** settings when switching builds. To save normal webhooks locally, clear the authentication token before pasting the printed `http://` URL into **Endpoint URL**. A blank webhook URL disables only normal webhooks. You can also keep a separate webhook destination.
4. Select **TM Webhooks diagnostics → Start capture** before the countdown. Capture starts off on each plugin load. Look for **Local race** in the plugin menu. **Queued samples** are waiting to be sent. **Unconfirmed bytes** have been sent and are awaiting a reply. **Dropped samples** counts capture losses, not game FPS.
5. Play through a finish, including restarts, initials and the results screen. Choose **Stop capture** after the last action. The plugin stops reading game data immediately. Keep the game open until the status reads **Off** so the recorder can acknowledge the last samples. **Discard remaining samples** closes early and can lose the end of a recording. The normal webhook endpoint continues accepting deliveries independently.

For a Turbo Arcade test, cross a checkpoint, respawn, finish all attempts and submit a disposable name. Stay on the results screen for a few seconds. To repeat the map scan, select **Read map again**.

## Choose what to record

Edit [dev/capture.json](../dev/capture.json) **on the receiver**. Each connection reads the file once. In the plugin, choose **Stop capture**, wait for **Off**, then **Start capture**. You can keep the game and recorder running. An automatic reconnect also starts a new recording with the latest settings.

The default records all eligible fields. Restore it at any time.

```json
{ "include": ["*"], "exclude": [] }
```

For a crash investigation, combine exact names from the [searchable inventory](race-diagnostics-apis.html) with wildcards. This records player positions in both games plus speed, damage and wheel readings, skipping window damage.

```json
{
  "include": [
    "CTrackManiaPlayer.Position",
    "CSmScriptPlayer.Position",
    "*.Speed",
    "*.Damage*",
    "*.Wheels*"
  ],
  "exclude": ["*.DamageWindowRatio"]
}
```

- Patterns are case-sensitive. `*` matches any part of a class or field name. Exclusions win. Omit `include` to start with every field. Use the method name without parentheses for queries. Object links are routes to other classes. Excluding a class omits its own fields while selected children remain reachable.
- Validate before driving with `bun dev/inspect.ts --check`. Run `bun dev/inspect.ts --list` to print matching fields and types. Both commands exit without starting a listener. To use a separate file, append `--capture=/path/to/test.json` to either command or the recorder command.
- Every pattern must match at least one field in either game. A game with zero selected fields cannot start a recording. Invalid files and unknown patterns reject the new connection and log the problem. Webhook delivery is independent.
- Selection only narrows the reviewed inventory. Availability, privacy checks, verified control IDs and event permissions still apply. The plugin can read dependencies such as visibility or race state for checks without transmitting their values. Clocks, section paths and status information accompany the selected data. Opaque fields only report a status.
- For missing readings, retry with full capture. A filter can hide status markers on the way to a selected field. For example, selecting only `CSmArenaRulesMode.CanRespawnPlayer` omits the `CSmScriptPlayer` markers that distinguish an empty player list from a failed read.
- Rebuild older development plugins once to use filtering. An old sender can still record with a full selection. Update the receiver before using a new sender.

## Record and review a full race

The recorder uses `~/.local/share/tm-webhooks/recordings/` on the receiver machine. Recordings stay outside Git. Treat them as private. They may contain player names, offline initials, local map data and full webhook bodies. Recorded webhooks can include player logins and Next account IDs even when the authentication token is blank. The receiver creates private files and directories. It has no automatic deletion policy.

| File                       | Contents                                                                                                                             |
| -------------------------- | ------------------------------------------------------------------------------------------------------------------------------------ |
| `<id>.tmw`                 | Exact TCP dictionary and complete game packets in order, including clocks, repeated observations, status codes and unchanged values. |
| `<id>.tmw.idx`             | One 32-byte entry per sample. The reader can rebuild missing entries in memory.                                                      |
| `<id>.tmw.json`            | Game, schema, capture patterns and selected count, start and stop times, samples, bytes, drop counters and any recording error.      |
| `catalogs/<schema>.json`   | Matching field definitions shared by recordings. Keep this file with the session when moving it.                                     |
| `hooks/<time>-<uuid>.json` | Original request body for one delivery, including whitespace. A retry gets its own file. HTTP headers are excluded.                  |
| `receipts.jsonl`           | One line per saved delivery with its relative file path, receipt time and optional recording ID and sample.                          |

Times in the metadata and receipts use Unix milliseconds. The recorder updates metadata at start, after the first sample, roughly every five seconds while packets arrive, and at close. A null `stopped` means the recording is open or the writer exited before finalization. Use the actual sample count from the reader when investigating an interrupted session.

TCP acknowledgements follow packet and index writes. The receiver returns HTTP 204 after writing the body and receipt. These are filesystem writes without a power-loss guarantee. On failure the recorder logs an error and closes the affected TCP connection or returns HTTP 503. A crash between writes may leave a body without a receipt. Check the log and available space. The receiver targets 5 GiB of free space. It checks before starting, after each 32 MiB of game packets and before webhook writes. Index and metadata writes also use space between checks. An early Turbo test used about 230 MB per minute.

## Read a recording directly

Run the following at the repository root on the receiver machine. It opens the newest Turbo session and reads its last complete sample. For Next, set `TMW_GAME=next`. Set `TMW_ID` to a specific filename without `.tmw`, `TMW_SAMPLE` to a one-based sample number and `TMW_FIELD` to a bare name such as `Speed` or a `Class.Field` from `--list`. These settings are optional. In older scripts, replace `catalog(html)` with `catalog()`.

```bash
bun - <<'JS'
import { homedir } from 'node:os'
import { join } from 'node:path'
import { catalog } from './dev/catalog.mjs'
import { fieldName } from './dev/selection.mjs'
import { Recordings } from './dev/receiver/recordings.mjs'
import { decode } from './dev/receiver/protocol.mjs'

const directory = join(homedir(), '.local/share/tm-webhooks/recordings')
const api = catalog()
const archive = new Recordings({ directory, api })
const game = process.env.TMW_GAME || 'turbo'
const id = process.env.TMW_ID || archive.list().find(r => r.game === game && !r.clip)?.id
if (!id) throw Error('No recording for ' + game)
const session = await archive.open(id)
if (!session?.index.count) throw Error('Unknown or empty recording ' + id)
const sample = Number(process.env.TMW_SAMPLE || session.index.count)
const packet = archive.read(session, sample)
if (!packet) throw Error('Unknown sample ' + sample)
const { rows, summary } = decode(packet, session.api, session.codes, true)
console.log({ id, sample, total: session.index.count, partial: session.partial, summary })
const field = process.env.TMW_FIELD || 'DisplaySpeed'
for (const row of rows) {
  const wanted = field.includes('.') ? field : row.c + '.' + field
  if (!row.name || (row.name !== field && fieldName(row) !== wanted)) continue
  const bytes = row.status ? undefined : packet.subarray(row.offset, row.offset + row.length)
  console.log({ ...row, hex: bytes?.toString('hex') })
}
JS
```

- `archive.list()` lists files found at construction. For a standalone file use `new Recordings({ replayFile: path, api })` and `open('replay')`. The reader prefers the verified saved catalog. The repository inventory supports older recordings.
- `session.index.bookmarks()` locates the first sample of each continuous observation such as local results, entry text, race events or ghost sources. `session.markers` contains only legacy `.tmw.marks` entries. Those files contain webhook type and arrival sample. They cannot recover old request bodies.
- Older indexes may lack bookmarks for events seen only at `Render`. Use `await archive.open(id, { rebuildIndex: true })` to rescan the raw packets in memory without modifying any files.
- For a full scan, iterate from 1 through `session.index.count` and decode one packet at a time. Preserve the indexed path, callback, clocks, field type and sample number. Compare byte slices for exact equality. The decoder formats `row.value` for display. A failed or unavailable read carries a status instead of bytes.
- Check `session.metadata?.capture` for the exact include and exclude lists and selected count. Older files may lack this property. Check `session.partial`, `session.metadata?.error` and increases in `summary.dropped`. A clean file may still have missed samples. The drop counter resets at capture start and can span reconnects. Only a later packet can report a loss. Check the plugin log for unsent samples and unconfirmed bytes on disconnect.

The plugin allows up to 4 MiB in flight. During brief stalls it holds up to 32 MiB or 1,024 more complete samples in memory, whichever limit comes first. It sends them in order with their original clocks, catching up by at most eight queued packets per render. If the queue fills it drops new samples. A disconnect clears the queue. Each new connection starts a separate recording.

## Compare webhooks with game data

Each line of `receipts.jsonl` gives a `file` relative to the recordings directory and a `received` timestamp. The recorder adds `recordingId` only for a matching connected sender and game. It adds `sample` once that connection has saved a sample. This is the latest saved sample at delivery time. Queued diagnostics, webhook retries and network delay can shift the marker across attempts.

Read the original body to compare `eventId` and `sequence` with the observed game state. Include unlinked receipts when checking late arrivals. This example prints a compact delivery list. Run it on the receiver machine after capture.

```bash
bun - <<'JS'
import { existsSync, readFileSync } from 'node:fs'
import { homedir } from 'node:os'
import { join } from 'node:path'

const dir = join(homedir(), '.local/share/tm-webhooks/recordings')
const journal = join(dir, 'receipts.jsonl')
if (!existsSync(journal)) process.exit(0)
const lines = readFileSync(journal, 'utf8').split('\n')
if (lines.pop()) console.warn('Skipping an incomplete final receipt')
for (const line of lines) {
  const receipt = JSON.parse(line)
  const body = readFileSync(join(dir, receipt.file))
  const { type, eventId, sequence } = JSON.parse(new TextDecoder().decode(body))
  console.log({ ...receipt, type, eventId, sequence })
}
JS
```

## Investigation examples

- **Cars and crashes** — Compare `Position`, `WorldVel`, `InputGasPedal` and `WheelsContactCount` by player and source path. Try `DamageHullRatio` in Turbo and `OnVehicleCollision` or `OnVehicleVsVehicleCollision` in Next. The probe never infers a crash.
- **Event timing** — Check `PendingEvents` in `BeforeScripts`, `MainLoop`, `GameLoop`, `AfterScripts`, `SimulationStep` and `Render`. An earlier `WayPoint` followed by an empty queue at the same path during `Render` can explain a missing event. An unobserved callback gives no evidence about that queue. Several physics steps can share one frame number.
- **Initials** — Search through results for the test name, `SelectedName`, `SelectedNickname`, `GhostNickname` and `EntrySubmit`. Compare a second name on another run. A visible label alone cannot establish that the game accepted a name.
- **Offline setup** — For a separate name menu, choose **Inspect this offline setup screen**. Identify `ControlId` or `CControlEntry.IdName` in the recording. Verify the focused control before entering its exact ID in **Settings → TM Webhooks (Development) → Local diagnostics → Verified name control ID**. Password controls stay excluded. Changing the menu frame ends setup access.
- **Ghosts** — Check `MedalGhosts`, `ChallengeGhostInfos`, `RaceValidateGhost` and replay paths independently. Next tries `Map_GetAuthorGhost` on map load. The recorder stores exposed fields only. It does not download ghosts or save playable GBX files.
- **Custom events** — Verify the event source, name and argument purpose. Set **Verified race event name** to `Class.Field=Name`, for example `CGameManiaAppPlaygroundScriptEvent.CustomEventType=TestRace`. This matches every occurrence on that class and field during local play. A bare name no longer enables arguments. Clear both verification settings after testing. Unknown payloads, keyboard events, chat and credentials stay out of the probe.

## Troubleshooting and removal

- **Waiting for receiver** — Check the source address and use `Test-NetConnection 192.168.1.20 -Port 8765` in PowerShell with the printed receiver address. Stop other active game captures before connecting.
- **HTTP 403** — Verify the endpoint, client address, Host and Origin. Use the extra sender option above for an overlay address.
- **No readings** — Check the diagnostics menu or the latest `[diagnostics]` log entry. Network sessions and ambiguous contexts are excluded. Test local play with a controlled player. Check the first compiler error and Next dependencies if the plugin fails to load.
- **Removal** — Stop capture, wait for **Off** and close the game. Build `all` into the same Plugins folder or reinstall the signed release. Check the webhook URL, authentication token and signature mode before normal play.

## Updating the readers

For fields already listed, [change capture settings](#choose-what-to-record). For a **new binding**, find the class in [turbo.json](../dev/api/turbo.json) or [next.json](../dev/api/next.json). Append the reviewed member and exact Openplanet type to `fields`. Preserve class IDs and the order of existing fields and methods. Filters leave IDs unchanged. Member IDs belong to a catalog version because appending a field can shift method IDs. New classes use the next free ID across both files and need a route from the application. Add any required access checks to [the generator](../dev/generate.mjs).

```bash
node dev/build.mjs --update-readers --readers-only
npx prettier -w .
```

Commit the JSON, generated inventory and both generated readers together. Restart the receiver and rebuild the development plugin on the gaming PC. The receiver refuses an incompatible live catalog. Keep the saved catalog alongside archived recordings. To check for drift and package the plugin under `dist/dev/`, run `node dev/build.mjs` with the `zip` utility available.

Run `node --test tests/diagnostics.mjs` with Node 22 or newer, Python 3, Bash, zip and unzip available. The release workflow checks the production archive against the release manifest and source files before uploading it.
