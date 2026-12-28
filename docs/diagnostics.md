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

1. Make sure the [recorder on Svetlana](#receiver-on-svetlana) is running. The plugin sends diagnostics to `10.0.1.2:8765` automatically.
2. Start the game. Press **F3** to open Openplanet. Under **Developer → Signature Mode**, select **Developer** for this unsigned build. Load **TM Webhooks (Development)** or reload plugins if necessary.
3. To save normal webhooks too, set **Webhook → Endpoint URL** to `http://10.0.1.2:8766/webhook` and leave the token empty. A blank URL disables only normal webhooks. If you use your own endpoint, that endpoint receives the webhooks.
4. Select **TM Webhooks diagnostics → Start capture** before the countdown. Capture starts off on each plugin load. Look for **Local race** in the plugin menu. It also shows the sender's dropped frame count.
5. Play through a finish, including restarts, initials and the results screen. Choose **Stop capture** after the last action. A new connection or game switch creates a new recording. The normal webhook endpoint continues accepting deliveries independently.

For a Turbo Arcade test, cross a checkpoint, respawn, finish all attempts and submit a disposable name. Stay on the results screen for a few seconds. To repeat the map scan, select **Read map again**.

## Receiver on Svetlana

Run this from the repository root. Keep the process running while playing.

```bash
bun dev/inspect.ts
```

The recorder binds to `10.0.1.2`. It accepts one diagnostic connection at a time on TCP 8765. HTTP 8766 accepts only `POST /webhook`. There are no pages, downloads or HTTP read routes. Keep both ports private. The recorder accepts submissions from `10.0.1.0/24` without authentication and checks the HTTP Host and Origin.

If the gaming PC connects through Tailscale, use `bun dev/inspect.ts --sender=100.100.100.20` with the example address replaced by the sender's exact IPv4 address. The option lasts for that process. The receiver logs the session ID at start, the sample count at close and any errors. Ctrl+C closes the current recording.

## Record and review a full race

The recorder uses `~/.local/share/tm-webhooks/recordings/` on Svetlana. Recordings stay outside Git. Treat them as private. They may contain player names, offline initials, local map data and full webhook bodies. The receiver creates private files and directories. It has no automatic deletion policy.

| File                       | Contents                                                                                                                             |
| -------------------------- | ------------------------------------------------------------------------------------------------------------------------------------ |
| `<id>.tmw`                 | Exact TCP dictionary and complete game packets in order, including clocks, repeated observations, status codes and unchanged values. |
| `<id>.tmw.idx`             | One 32-byte entry per sample. The reader can rebuild missing entries in memory.                                                      |
| `<id>.tmw.json`            | Game, schema, start and stop times, samples, bytes, initial and latest sender drop counters and any recording error.                 |
| `catalogs/<schema>.json`   | Matching field definitions shared by recordings. Keep this file with the session when moving it.                                     |
| `hooks/<time>-<uuid>.json` | Original request body for one delivery, including whitespace. A retry gets its own file. HTTP headers are excluded.                  |
| `receipts.jsonl`           | One line per saved delivery with its relative file path, receipt time and optional recording ID and sample.                          |

Times in the metadata and receipts use Unix milliseconds. The recorder updates metadata at start, after the first sample, roughly every five seconds while packets arrive, and at close. A null `stopped` means the recording is open or the writer exited before finalization. Use the actual sample count from the reader when investigating an interrupted session.

TCP acknowledgements follow packet and index writes. The receiver returns HTTP 204 after writing the body and receipt. These are filesystem writes without a power-loss guarantee. On failure the recorder logs an error and closes the affected TCP connection or returns HTTP 503. A crash between writes may leave a body without a receipt. Check the log and available space. The receiver keeps a 5 GiB reserve and checks available space before starting, every 32 MiB and before webhook writes. An early Turbo test used about 230 MB per minute.

## Read a recording directly

Run the following at the repository root on Svetlana. It opens the newest Turbo session and reads its last complete sample. For Next, set `TMW_GAME=next`. Set `TMW_ID` to a specific filename without `.tmw`, `TMW_SAMPLE` to a one-based sample number and `TMW_FIELD` to the exact field name. These settings are optional.

```bash
bun - <<'JS'
import { homedir } from 'node:os'
import { join } from 'node:path'
import { catalog } from './dev/catalog.mjs'
import { Recordings } from './dev/receiver/recordings.mjs'
import { decode } from './dev/receiver/protocol.mjs'

const directory = join(homedir(), '.local/share/tm-webhooks/recordings')
const api = catalog(await Bun.file('docs/race-diagnostics-apis.html').text())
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
for (const row of rows) {
  if (row.name !== (process.env.TMW_FIELD || 'DisplaySpeed')) continue
  const bytes = row.status ? undefined : packet.subarray(row.offset, row.offset + row.length)
  console.log({ ...row, hex: bytes?.toString('hex') })
}
JS
```

- `archive.list()` lists files found at construction. For a standalone file use `new Recordings({ replayFile: path, api })` and `open('replay')`. The reader prefers the verified saved catalog. The repository inventory supports older recordings.
- `session.index.bookmarks()` locates the first sample of each continuous observation such as local results, entry text, race events or ghost sources. `session.markers` contains only legacy `.tmw.marks` entries. Those files contain webhook type and arrival sample. They cannot recover old request bodies.
- For a full scan, iterate from 1 through `session.index.count` and decode one packet at a time. Preserve the indexed path, callback, clocks, field type and sample number. Compare byte slices for exact equality. The decoder formats `row.value` for display. A failed or unavailable read carries a status instead of bytes.
- Check `session.partial`, `session.metadata?.error` and increases in `summary.dropped`. A clean file may still have missed frames. The sender drops entire unsent frames when its 4 MiB budget is exhausted. The drop counter resets when the user starts capture and can span reconnects.

## Compare webhooks with game data

Each line of `receipts.jsonl` gives a `file` relative to the recordings directory and a `received` timestamp. The recorder adds `recordingId` only for a matching connected sender and game. It adds `sample` once that connection has saved a sample. This is the latest saved sample at delivery time. Retries and network delay can shift the marker across attempts.

Read the original body to compare `eventId` and `sequence` with the observed game state. Include unlinked receipts when checking late arrivals. This example prints a compact delivery list. Run it on Svetlana after capture.

```bash
bun - <<'JS'
import { createReadStream, existsSync, readFileSync } from 'node:fs'
import { homedir } from 'node:os'
import { join } from 'node:path'
import { createInterface } from 'node:readline'

const dir = join(homedir(), '.local/share/tm-webhooks/recordings')
const journal = join(dir, 'receipts.jsonl')
if (!existsSync(journal)) process.exit(0)
const input = createReadStream(journal)
for await (const line of createInterface({ input })) {
  const receipt = JSON.parse(line)
  const body = readFileSync(join(dir, receipt.file))
  const { type, eventId, sequence } = JSON.parse(body)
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
- **Custom events** — Verify the purpose and exact name before setting **Verified race event name** to allow the corresponding argument fields. Clear both verification settings after testing. Unknown payloads, keyboard events, chat and credentials stay out of the probe.

## Troubleshooting and removal

- **Waiting for receiver** — Check the source address and use `Test-NetConnection 10.0.1.2 -Port 8765` in PowerShell. Stop other active game captures before connecting.
- **HTTP 403** — Verify the endpoint, client address, Host and Origin. Use the extra sender option above for an overlay address.
- **No readings** — Check the diagnostics menu or the latest `[diagnostics]` log entry. Network sessions and ambiguous contexts are excluded. Test local play with a controlled player. Check the first compiler error and Next dependencies if the plugin fails to load.
- **Removal** — Stop capture, disable the development plugin and remove `tm-webhooks-dev.op` from each Plugins folder where you installed it. Restore your previous signature mode and re-enable the regular plugin.

## Updating the readers

After editing the [API inventory](race-diagnostics-apis.html) or generator, run `node dev/build.mjs --update-readers` and commit both generated AngelScript readers with the change. Run `node dev/build.mjs` to check for drift and package the development plugin under `dist/dev/`. These commands need the `zip` utility.

Run `node --test tests/diagnostics.mjs` with Node 22 or newer, Python 3, Bash, zip and unzip available. The release workflow checks the production archive against the release manifest and source files before uploading it.
