<div align="center">
  <img src="assets/tm-wh.png" alt="TM Webhooks logo" width="480px">
</div>

<p align="center">
  An Openplanet plugin that emits race events from supported local modes in Trackmania Next (2020) and Trackmania Turbo.
</p>

---

See the [webhook guide](docs/webhook-contract.md) for event examples and
[OpenAPI](openapi.yaml) for the machine-readable contract.

## Supported play

- Trackmania Next local play, campaign, and split screen
- Trackmania Turbo campaign, hot seat, arcade, split screen, and secret modes

Capture requires a verified local playground. All modes emit race events
(`round_start`, `first_throttle`, `checkpoint`, `lap`, `respawn`, `finish`, `round_end`).
Two standard Turbo modes also emit names and scores.

- **Arcade** sends a [score](docs/webhook-contract.md#score)
  when the game saves a confirmed name for a turn with captured attempts.
- **Hot Seat** sends [name changes](docs/webhook-contract.md#player_name-standard-turbo-hot-seat)
  and a [score](docs/webhook-contract.md#score) for each completed attempt.

## Receiving events

One [round](docs/webhook-contract.md#round) is a timed race. Four split-screen
players share one `roundId` and have four [attempts](docs/webhook-contract.md#attempt).
Three solo runs in one Arcade turn share a top-level `turnId` with the score.
Each [`round_start.entries`](docs/webhook-contract.md#entry) item pairs a `player`
with an `attemptId`. Follow a run by `attemptId` and a
[local player](docs/webhook-contract.md#player-id-lifetime) by `player.playerId`.
Starting entries separate the confirmed `player.name` from the game's
`player.profile.name`. Later player race events send only `player.playerId`
and `attemptId` to identify the run.

Events can arrive out of order or more than once. Deduplicate by `eventId` and
sort by `sequence` within each `sessionId`. Rounds, names and scores share
one sequence until the local game, map, mode or Hot Seat roster changes. Delivery retries
until a `2xx` response. Unloading the plugin or exiting discards pending events.

## Timing precision

When present, `durationMs` uses the in-game clock.

- `round_start` omits `durationMs`. [`round_end`](docs/webhook-contract.md#round_end)
  keeps the highest race time for the starting roster.
- `first_throttle` and `respawn` use the first frame showing the change. Missing
  readings can delay detection. Holding throttle through the start suppresses
  `first_throttle` for that attempt.
- `checkpoint`, `lap`, and `finish` use stored game times, even when detected
  later. Turbo reads `CurCheckpointRaceTime` and `CurRace.Time`. Next uses MLFeed.
- Hot Seat scores use the verified finish time for the referenced attempt.

## Configuration

Open **Openplanet > Settings > TM Webhooks > Webhook** and set:

- **Endpoint URL**: destination for HTTP POST requests
- **Authentication token**: optional secret sent as `Authorization: Bearer <token>`

Capture and delivery are disabled while the URL is empty. Requests use
`Content-Type: application/json; charset=utf-8` plus `event-type`,
`event-id`, `event-sequence`, and `schema-version` headers matching the
corresponding payload fields. An empty token omits the authorization header.
The plugin masks the token and never logs it.

## Original run files

Set the normal webhook endpoint, then enable **Ghosts → Archive finished runs**
before starting. The plugin keeps a copy in its Openplanet storage folder under
`Ghosts/<attemptId>-<finishEventId>`. The suffix identifies the file.

- **Turbo Arcade** writes a `.Ghost.Gbx` for a qualifying best run. Leave the
  plugin running through results. The save can follow several more attempts.
  A run that Turbo never writes has no automatic file. To keep another finish,
  enable **Include manually saved replays** before racing and use **R** to
  save a new single-ghost `.Replay.Gbx` under `Replays/Replays`.
- **Next** requests a single-player `.Replay.Gbx` on each local finish when
  replay permissions and a matching player ghost are available. The game also
  keeps its file in `Replays/TMWebhooks`.

The plugin skips uncertain matches. Check the Openplanet log for
`[ghost] Archived`. Manage disk space yourself. Disabling capture leaves
existing files in place.

**File delivery URL** is optional and defaults to empty. Set it only for a
trusted HTTPS receiver that accepts [run files](docs/webhook-contract.md#optional-run-files).
Use a separate **File delivery token**. Original files can include player
identifiers, inputs, and map data. Anyone with the file may be able to read them.

## Dependencies

Trackmania Next requires `MLHook`, `MLFeedRaceData`, and `VehicleState` at
startup. The shared package marks them optional so Turbo can load without them.

## Build

Build the shared package on Windows:

```powershell
.\scripts\build-op.ps1
```

Or on a Unix-like shell:

```bash
bash scripts/build-op.sh
```

The output file is `dist/tm-webhooks.op`. The archive contains the root
`info.toml` and the shared `src` tree.

Unsigned builds require Openplanet Developer signature mode. Public
distribution requires the normal Openplanet review and signing process.
