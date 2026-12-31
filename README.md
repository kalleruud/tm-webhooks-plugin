<div align="center">
  <img src="assets/tm-wh.png" alt="TM Webhooks logo" width="480px">
</div>

<p align="center">
  An Openplanet plugin that emits race events from supported local modes in Trackmania Next (2020) and Trackmania Turbo.
</p>

---

See the [webhook contract](docs/webhook-contract.md) for field tables and JSON
examples, or use [OpenAPI](openapi.yaml) to generate receiver types.

## Supported play

- Trackmania Next local play, campaign, and split screen
- Trackmania Turbo campaign, hot seat, arcade, split screen, and secret modes

Capture requires a verified local playground. All modes emit race events
(`start`, `first_throttle`, `checkpoint`, `lap`, `respawn`, `finish`, `end`).
Two standard Turbo modes also emit names and scores.

- **Arcade** sends a [score](docs/webhook-contract.md#score)
  when the game saves a confirmed name for a turn with captured attempts.
- **Hot Seat** sends [name changes](docs/webhook-contract.md#player_name-standard-turbo-hot-seat)
  and a [score](docs/webhook-contract.md#score) for each completed attempt.

## Receiving events

One [round](docs/webhook-contract.md#round) is a timed race. Four split-screen
players share one round and have four [attempts](docs/webhook-contract.md#attempt).
Three solo runs in one Arcade turn have three rounds and three attempts.
Each [`start.entries`](docs/webhook-contract.md#entry) item pairs a `player`
with an `attempt`. Follow a run by `attempt.attemptId` and a
[local player](docs/webhook-contract.md#player-id-lifetime) by `player.playerId`.

Events can arrive out of order or more than once. Deduplicate by `eventId` and
sort by `sequence` within each `sessionId`. Rounds, names and scores share
one sequence until the local game, map or mode changes. Delivery retries
until a `2xx` response. Unloading the plugin or exiting discards pending events.

## Timing precision

Race events and Hot Seat scores use the in-game clock for `durationMs`.

- `start` uses zero. `end` uses the last observed race time.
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
`event-id`, and `event-sequence` headers matching the corresponding payload
fields. An empty token omits the authorization header. The plugin masks the
token and never logs it.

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
