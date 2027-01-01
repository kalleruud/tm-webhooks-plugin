# Webhook Contract

See [OpenAPI](../openapi.yaml) for the schema shared by both games.

## Events at a glance

Every event includes the [common fields](#common-fields). The table lists
the additional fields. A verified Turbo Arcade turn also has a top-level
`turnId` on every race event and its score.

| Event                                                                          | Scope         | Additional fields                                                                 |
| ------------------------------------------------------------------------------ | ------------- | --------------------------------------------------------------------------------- |
| [`round_start`](#round_start)                                                  | Round         | `roundId`, `entries`, `map`, `mode`                                               |
| [`first_throttle`](#first_throttle)                                            | Attempt       | `roundId`, `attemptId`, `player`, `durationMs`, optional `vehicle`                |
| [`checkpoint`, `lap`, `respawn`, `finish`](#checkpoint-lap-respawn-and-finish) | Attempt       | `roundId`, `attemptId`, `player`, `durationMs`, `checkpoint`, optional `vehicle`  |
| [`round_end`](#round_end)                                                      | Round         | `roundId`, `durationMs`, `endReason`, optional `entries`                          |
| [`player_name`](#player_name-standard-turbo-hot-seat)                          | Hot Seat slot | `player`                                                                          |
| [`score`](#score)                                                              | Player        | `player`, `attemptIds`, plus `durationMs` and optional `vehicle` only in Hot Seat |

## Transport

Set **Webhook → Base URL** once. Both routes use the same optional
**Authentication token**. With `https://example.org/api` as the base, the
plugin sends these requests.

| Payload                                | Destination                            | Requirement                          |
| -------------------------------------- | -------------------------------------- | ------------------------------------ |
| Race, name or score event              | `POST https://example.org/api/webhook` | Base URL set                         |
| [Ghost or replay](#optional-run-files) | `POST https://example.org/api/ghost`   | HTTPS, archiving and uploads enabled |

Use an HTTP or HTTPS base without a query or fragment. A trailing slash is
optional. Leave the base empty to pause capture.

**Upgrading from Endpoint URL**

- A saved URL migrates automatically if appending `/webhook` to the base reproduces it exactly. The token stays the same.
- Other saved endpoints, including `/webhook/`, stay paused. Check that your receiver handles `/webhook`, verify the token and set **Base URL**.

### Event request

```http
POST /api/webhook
Content-Type: application/json; charset=utf-8
event-type: <type>
event-id: <eventId>
event-sequence: <sequence>
schema-version: <schemaVersion>
[Authorization: Bearer <token>]
```

The three event headers and `schema-version` mirror the body and stay fixed
across retries. `Authorization` is present only when a token is configured.

The body is a single event. Use `type` to select its schema. Receivers should
allow additional properties. Unavailable strings are omitted.

### Responses

Any `2xx` response is successful; the plugin ignores its body. The documented
success responses are `200 OK` and `204 No Content`.

Errors use this forward-compatible shape:

| Field     | Type   | Description                       | Rules                          |
| --------- | ------ | --------------------------------- | ------------------------------ |
| `code`    | string | Identifier for the response error | Required machine-readable code |
| `message` | string | Explanation of the response error | Optional human-readable detail |

`503 Service Unavailable` with `code: "NO_ACTIVE_SESSION"` means the event was
valid but arrived outside an active receiver session. It is retryable and may
include `Retry-After` as integer seconds or an HTTP date.

The plugin retains events in memory until a `2xx` response and retries every
unsuccessful delivery, including network errors, timeouts, and all non-`2xx`
responses. Up to four requests run concurrently; retry delays never pause other
events. Retries honor `Retry-After`; otherwise backoff increases by five seconds
per failed attempt, capped at 60 seconds. There is no retry limit or queue size
limit. Plugin unload or game exit discards pending events.

Events may arrive before `round_start`, out of order or more than once.
Deduplicate by `eventId`. Retries keep the same [sequence](#common-fields).

## Optional run files

**Process each [`finish`](#checkpoint-lap-respawn-and-finish) immediately.**
Files can arrive before or after the event, or never. Each finish can have
at most one file per format, excluding retries.

| Game                        | `format` | When a file is available                                               |
| --------------------------- | -------- | ---------------------------------------------------------------------- |
| [Turbo](turbo-run-files.md) | `ghost`  | Turbo saves an Arcade record, sometimes several runs later             |
| [Turbo](turbo-run-files.md) | `replay` | The player saves a new single-ghost replay with manual capture enabled |
| Next                        | `replay` | The game saves a verified local ghost as a replay                      |

Next requires replay permissions. At finish the plugin checks the controlled
player, map, time, respawns and splits, then waits up to 60 seconds for the save.

### File request

Enable **Ghosts → Archive finished runs** to keep original files locally.
To send new archives to the [same receiver](#transport), also enable
**Upload archived files**. Uploads default to off and require HTTPS.

```http
POST /api/ghost
Content-Type: application/json; charset=utf-8
[Authorization: Bearer <token>]
```

Each request carries one original GBX file. It has no race event headers
or sequence number. All JSON fields are required.

| Field                               | Value                                                  |
| ----------------------------------- | ------------------------------------------------------ |
| `game`                              | `turbo` or `next`                                      |
| `sessionId`, `roundId`, `attemptId` | Same UUIDs as the finish                               |
| `playerId`                          | `finish.player.playerId`                               |
| `finishEventId`                     | `finish.eventId`                                       |
| `format`                            | `ghost` for `.Ghost.Gbx` or `replay` for `.Replay.Gbx` |
| `data`                              | Complete file encoded as standard base64               |
| `size`                              | Decoded length in bytes, 33 to 8,388,608 inclusive     |
| `sha256`                            | Lowercase hexadecimal SHA-256 of the decoded bytes     |

### Receiving a file

1. Decode `data` and verify `size` and `sha256`.
2. Deduplicate by `(finishEventId, format)`. Treat a different digest for the same key as an error.
3. Link the file by `finishEventId` when both requests have arrived. Check the game, session, round, attempt and player against the finish.

Restrict access and retention. Files can contain account identifiers, inputs and map data.

### File delivery and retries

| Condition                           | Plugin behavior                                                                    |
| ----------------------------------- | ---------------------------------------------------------------------------------- |
| Normal delivery                     | Sends one request at a time with a 30-second timeout                               |
| Any `2xx`                           | Marks the file delivered                                                           |
| Other status or network error       | Retries the file at least 60 seconds after starting the last attempt. No redirects |
| 128 files already queued in memory  | Keeps additional files local                                                       |
| Archive missing or changed          | Skips the file                                                                     |
| Capture stops or the plugin unloads | Cancels pending file work                                                          |

Changing the base URL, shared token, upload setting or manual replay setting
also cancels pending file work. The plugin never backfills old files or recalls sent files.

## Models

### Source

| Field           | Type   | Description                         | Rules                   |
| --------------- | ------ | ----------------------------------- | ----------------------- |
| `pluginName`    | string | Name of the producing plugin        | Required; `TM Webhooks` |
| `pluginVersion` | string | Version of the producing plugin     | Required plugin SemVer  |
| `game`          | enum   | Trackmania game producing the event | `turbo` or `next`       |

### Session

A session covers continuous local play on one map in one mode. All nine
event types share one sequence. A `player_name` can precede the first
`round_start`.

| Change                                                                 | `sessionId`               | `roundId` and `attemptId` |
| ---------------------------------------------------------------------- | ------------------------- | ------------------------- |
| Respawn or name edit                                                   | Same                      | Unchanged                 |
| Timer restart, Arcade turn change or Hot Seat handover                 | Same                      | Fresh on the next start   |
| Hot Seat roster replacement, map or mode change, exit or plugin reload | Fresh on the next capture | Fresh on the next start   |

### Round

Everyone starting the same timed race shares a top-level `roundId` (UUID v4).
Count captured players with `round_start.entries.length`. Each player has
a separate [attempt](#attempt). A `finish` records one player's result.
`round_end` closes the round. Next skips drivers with duplicate MLFeed
display names and emits no round if it cannot identify any starters.

| Example                                        | Rounds | Attempts |
| ---------------------------------------------- | -----: | -------: |
| One solo run                                   |      1 |        1 |
| Four players starting together in split screen |      1 |        4 |
| Two Hot Seat players driving once each         |      2 |        2 |
| One standard Arcade turn with three timed runs |      3 |        3 |

A timer restart creates a new round and new attempts. A respawn while the
timer continues preserves both IDs.

### Entry

`round_start.entries` lists players in starting order. Each entry has a unique
`playerId` and `attemptId` within the round. Later race events for that
player carry the same `attemptId` and only `player.playerId`, even if another
player leaves.

| Field       | Type                | Rules                                            |
| ----------- | ------------------- | ------------------------------------------------ |
| `player`    | [Player](#player)   | Full snapshot at start, only `playerId` at end   |
| `attemptId` | UUID string         | Required UUID v4, fresh per [attempt](#attempt)  |
| `vehicle`   | [Vehicle](#vehicle) | Optional at start, required on each ending entry |

### Vehicle

| Field      | Type                 | Description             | Rules                                                             |
| ---------- | -------------------- | ----------------------- | ----------------------------------------------------------------- |
| `speedKmh` | non-negative integer | Displayed speed in km/h | Required, including zero                                          |
| `position` | Position             | World coordinates       | Required, with finite numeric `x`, `y` and `z` in game axis order |

The plugin reads `DisplaySpeed` and `Position` from the spawned driver
when it observes the event, which can be after a timed crossing. It omits
`vehicle` for missing cars, invalid coordinates and mismatched attempts.
Name events and Arcade scores omit telemetry.

### Player

Use `playerId` to join events. Use the latest confirmed `name` by session
sequence for display, falling back to `profile.name` when available.
A shared profile can represent several people. A missing name never clears
a previously confirmed one.

| Field      | Meaning                                 | Where it appears                                                                   |
| ---------- | --------------------------------------- | ---------------------------------------------------------------------------------- |
| `playerId` | Local player UUID v4                    | Every player object                                                                |
| `name`     | Name explicitly confirmed by the player | `player_name`, Arcade scores and, when known, Hot Seat scores and starting entries |
| `profile`  | [Engine profile](#engine-profile)       | Starting entries only, when available                                              |

#### Engine profile

Omit unavailable fields and omit `profile` if all fields are unavailable.

| Field       | Type   | Meaning                                      |
| ----------- | ------ | -------------------------------------------- |
| `name`      | string | Display name from the game                   |
| `login`     | string | Game login                                   |
| `localId`   | string | Decimal engine-local login ID in Next        |
| `accountId` | string | Ubisoft/Nadeo WebServices account ID in Next |

#### Player ID lifetime

| Mode                                                | How long `playerId` identifies the same player                   |
| --------------------------------------------------- | ---------------------------------------------------------------- |
| Ordinary play in either game                        | While the engine racer remains present in the session            |
| Standard Turbo Arcade                               | One turn, across all its rounds                                  |
| Standard Turbo Hot Seat                             | One slot throughout the session, including handovers and renames |
| Unverified shared-racer Arcade or Hot Seat variants | One attempt                                                      |

### Attempt

An attempt is one player's run. A respawn keeps the same `attemptId`.
A timer restart gives each player a new `attemptId`. Use `player.playerId`
to connect runs by the same player.

### Map

| Field                 | Type                 | Description                                | Rules                                            |
| --------------------- | -------------------- | ------------------------------------------ | ------------------------------------------------ |
| `name`                | string               | Display name of the map                    | Required                                         |
| `uid`                 | string               | Unique identifier of the map               | Required                                         |
| `author`              | string               | Creator of the map                         | Required                                         |
| `environment`         | string               | Environment or setting used by the map     | Required                                         |
| `type`                | string               | Map type reported by the game              | Required                                         |
| `level`               | string               | Game-reported map difficulty               | Optional; white, green, blue, red, black, custom |
| `medalTimesMs`        | MedalTimes           | Target medal times in milliseconds         | Required; zero values mean unknown/not exposed   |
| `isLaps`              | boolean              | Whether the map uses multiple laps         | Required                                         |
| `totalLaps`           | positive integer     | Number of laps required to finish          | Optional; emitted only for lap maps when `> 0`   |
| `checkpointsPerLap`   | non-negative integer | Number of intermediate checkpoints per lap | Required; excludes start and finish              |
| `startPosition`       | Position             | Start line or sole player spawn            | Optional when unambiguous                        |
| `checkpointPositions` | Position[]           | Intermediate checkpoint landmarks          | Optional, non-empty                              |
| `finishPositions`     | Position[]           | Finish landmarks                           | Optional, non-empty                              |

Next reads `app.RootMap` and Turbo reads `app.Challenge`. Until the map is
available, `round_start.map` is `null`. Both games preserve `CollectionName` as
`environment` and normalize only the casing of the `TrackMania\` prefix in `type`.

In [Turbo](https://turbo.openplanet.dev/lookup/CGameCtnChallenge) and
[Next](https://next.openplanet.dev/lookup/CGameCtnChallenge), `Difficulty` values
0–5 map to the levels above in order. Unknown levels are omitted. Difficulty
alone does not establish campaign membership.

#### Map landmarks

Each position contains three finite numbers in game world coordinates, for
example `{"x": 32, "y": 0.5, "z": -12}`. The plugin reads these landmarks
once at round start. It omits unavailable positions and empty lists. A missing field
does not establish that the map has no such landmark.

- [Turbo race rules](https://turbo.openplanet.dev/TrackMania/CTrackManiaRaceRules)
  supply `MapStartLinePos`, `MapCheckpointPos` and `MapFinishLinePos`.
- [Next arena landmarks](https://next.openplanet.dev/Game/CGameScriptMapLandmark)
  supply `Position`. Exactly one landmark with `PlayerSpawn` supplies the
  start. The same landmark can also have a [waypoint](https://next.openplanet.dev/Game/CGameScriptMapWaypoint).
  `IsFinish` marks a finish, even on a lap gate. Only waypoints with both
  `IsFinish` and `IsMultiLap` false supply intermediate checkpoints.

Lists preserve game array order and appear once per map snapshot, even on
multilap maps. Linked alternatives can make the checkpoint list longer than
`checkpointsPerLap`. **Do not use a checkpoint index to look up a position.**
The game can list landmarks in a different order from the route a player drives.

### MedalTimes

| Field    | Type                 | Description             | Rules    |
| -------- | -------------------- | ----------------------- | -------- |
| `author` | non-negative integer | Author medal time in ms | Required |
| `gold`   | non-negative integer | Gold medal time in ms   | Required |
| `silver` | non-negative integer | Silver medal time in ms | Required |
| `bronze` | non-negative integer | Bronze medal time in ms | Required |

### Mode

| Field  | Type   | Description                  | Rules                                 |
| ------ | ------ | ---------------------------- | ------------------------------------- |
| `name` | enum   | Normalized local game mode   | Required                              |
| `type` | string | Specific mode or rule family | Optional; Not all types are supported |

Turbo emits `campaign`, `arcade`, `hot-seat`, `split-screen`, `secret`, or
`unknown` as `mode.name`. Next emits `campaign`, `solo`, or `split-screen`.
`unknown` is the Turbo fallback when the game does not expose enough information
to identify the local mode positively; the plugin never guesses another mode as
a fallback.

Turbo secret modes identify the activated rule set in `mode.type`:

| Secret family | `mode.type` values                                                                                                                                                                                                                                                                 |
| ------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Split screen  | `split-screen-classic-fun`, `split-screen-classic-pro`, `split-screen-smash-fun`, `split-screen-smash-pro`, `split-screen-mono-screen-fun`, `split-screen-mono-screen-pro`, `split-screen-stunt-fun`, `split-screen-stunt-pro`, `split-screen-bonus-fun`, `split-screen-bonus-pro` |
| Arcade        | `arcade-smash`, `arcade-stunt`                                                                                                                                                                                                                                                     |
| Hot seat      | `hot-seat-smash`, `hot-seat-stunt`                                                                                                                                                                                                                                                 |

Next split-screen play emits one of the six selectable local rule families as
`mode.type`. `unknown` is used if the game exposes neither a recognized rule
enum nor a recognizable script name. Its values are `time-attack`, `rounds`,
`laps`, `cup`, `royal-time-attack`, and `platform`.

Next solo play uses the same standard rule-family values and may additionally
emit `team` or `stunts` when exposed by the active game script. The optional
`mode.type` field is omitted when no meaningful rule family can be resolved.
Next campaign play emits `campaign` as `mode.name` without a `mode.type`.

### Checkpoint

Checkpoint fields describe a player's checkpoint position. Events include them
through a nested `checkpoint` object.

| Field                   | Type                 | Description                                | Rules                                              |
| ----------------------- | -------------------- | ------------------------------------------ | -------------------------------------------------- |
| `checkpointIndex`       | non-negative integer | Global checkpoint position across laps     | `0` at the start line; otherwise positive          |
| `checkpointLapIndex`    | non-negative integer | Checkpoint position within the current lap | See line-crossing convention below                 |
| `lapNumber`             | positive integer     | Current lap                                | Required and one-based                             |
| `theoreticalDurationMs` | non-negative integer | Checkpoint time without respawn losses     | Optional; Next-only MLFeed `LastTheoreticalCpTime` |
| `lostMs`                | non-negative integer | Dependency-provided time lost on respawn   | Optional, Next-only dependency value, unchanged    |

For a map with `N = map.checkpointsPerLap`, intermediate checkpoints use
`checkpointLapIndex` values `1..N`. A `lap` event describes the shared
start/finish line as the start of the newly entered lap and therefore uses `0`.
A `finish` event describes that same line as the end of the final lap and uses
`N + 1`. The same finish convention applies to point-to-point maps, so a
start-checkpoint-finish map with one intermediate checkpoint finishes at index
`2`.

## Events

### Common Fields

Each event has these seven required fields. Use the [session](#session)
sequence to order them, even when a name arrives before the first race.

| Field           | Type                 | Description                            | Rules                                                        |
| --------------- | -------------------- | -------------------------------------- | ------------------------------------------------------------ |
| `schemaVersion` | string               | Version of the webhook payload schema  | Required SemVer                                              |
| `type`          | string               | Kind of event represented              | Required event discriminator                                 |
| `eventId`       | UUID string          | Unique identity of the captured event  | Globally unique UUID v4; immutable across retries            |
| `sessionId`     | UUID string          | Local game session                     | Required on every event                                      |
| `sequence`      | non-negative integer | Capture order within the session       | Starts at zero, increments across all event types and rounds |
| `occurredAt`    | RFC 3339 string      | Wall-clock time of capture             | UTC with millisecond precision; immutable across retries     |
| `source`        | Source               | Metadata describing the event producer | Required producer metadata                                   |

Every race event carries `roundId`. All except `round_start` include
`durationMs`, the elapsed race time in milliseconds.
A score can span rounds, so scores and name
events omit `roundId`.

For verified Turbo Arcade turns, `turnId` (UUID v4) stays the same from
the first captured round through the score. All other events omit it.

In the examples, `<version>` stands for the shared `schemaVersion` and
`source.pluginVersion` from [the manifest](../info.toml) and [OpenAPI](../openapi.yaml).
The Hot Seat examples follow one player who confirmed `7777` while using
the profile `Player One`. Next uses `source.game: "next"` and omits
`player.name` because it has no verified name confirmation event.

### `round_start`

Emitted once per captured round. If a player event arrives first, keep it
until you can match its `attemptId` to a starting entry.

| Additional field | Type              | Description                         | Rules                           |
| ---------------- | ----------------- | ----------------------------------- | ------------------------------- |
| `entries`        | [Entry](#entry)[] | One player and attempt ID per entry | At least one, in starting order |
| `map`            | Map               | Map played during the round         | Nullable                        |
| `mode`           | Mode              | Game mode used during the round     | Nullable                        |

```json
{
  "schemaVersion": "<version>",
  "type": "round_start",
  "eventId": "4fda6f13-e003-47f6-a5df-32ec4e826749",
  "sessionId": "0e4cb220-49d7-4c84-a42b-e4d21c212947",
  "sequence": 1,
  "occurredAt": "2026-06-21T12:34:56.789Z",
  "roundId": "b979cde4-2ef3-49b6-9ae8-c8231ba701f2",
  "source": {
    "pluginName": "TM Webhooks",
    "pluginVersion": "<version>",
    "game": "turbo"
  },
  "entries": [
    {
      "player": {
        "playerId": "6799a01b-238b-44a4-9cb3-f9df73d5f5c7",
        "name": "7777",
        "profile": {
          "name": "Player One",
          "login": "player-one"
        }
      },
      "vehicle": { "speedKmh": 0, "position": { "x": 32, "y": 8, "z": 64 } },
      "attemptId": "657ac0da-d1d5-4071-94f8-99dc0917636b"
    }
  ],
  "map": {
    "name": "Example Map",
    "uid": "ExampleMapUid",
    "author": "Mapper",
    "environment": "Stadium",
    "type": "TrackMania\\TM_Race",
    "medalTimesMs": {
      "author": 25000,
      "gold": 28000,
      "silver": 32000,
      "bronze": 40000
    },
    "isLaps": true,
    "totalLaps": 2,
    "checkpointsPerLap": 5
  },
  "mode": {
    "name": "hot-seat"
  }
}
```

### `first_throttle`

Emitted once per player on the first positive throttle reading of the race
unless the last valid countdown sample or first valid race sample was
positive. A restart re-arms it. Laps and respawns do not. If Next confirms
a replacement spawn later, the sample still comes from the press.

| Additional field | Type                | Description                | Rules                                        |
| ---------------- | ------------------- | -------------------------- | -------------------------------------------- |
| `vehicle`        | [Vehicle](#vehicle) | Spawned car at observation | Optional                                     |
| `player`         | [Player](#player)   | Player reference           | Only `playerId`, matching the starting entry |
| `attemptId`      | UUID string         | Run by this player         | Required, matches the same starting entry    |

```json
{
  "schemaVersion": "<version>",
  "type": "first_throttle",
  "eventId": "652d3844-9e57-4528-94e4-1bfe20c0b194",
  "sessionId": "0e4cb220-49d7-4c84-a42b-e4d21c212947",
  "sequence": 2,
  "occurredAt": "2026-06-21T12:34:56.914Z",
  "durationMs": 125,
  "roundId": "b979cde4-2ef3-49b6-9ae8-c8231ba701f2",
  "source": {
    "pluginName": "TM Webhooks",
    "pluginVersion": "<version>",
    "game": "turbo"
  },
  "player": {
    "playerId": "6799a01b-238b-44a4-9cb3-f9df73d5f5c7"
  },
  "attemptId": "657ac0da-d1d5-4071-94f8-99dc0917636b"
}
```

### `checkpoint`, `lap`, `respawn`, and `finish`

| Event type   | Emitted when                                             | Rules                                                        |
| ------------ | -------------------------------------------------------- | ------------------------------------------------------------ |
| `checkpoint` | A player validates an intermediate checkpoint            | Both indices are positive                                    |
| `lap`        | A player starts a new lap after crossing the finish line | `checkpointLapIndex` is `0`; not emitted on the final finish |
| `respawn`    | A respawn action is detected for a player                | Indices identify the destination and are both `0` at start   |
| `finish`     | A player finishes the round                              | Once per finisher, with the final `durationMs`               |

| Additional field | Type                | Description                    | Rules                                        |
| ---------------- | ------------------- | ------------------------------ | -------------------------------------------- |
| `vehicle`        | [Vehicle](#vehicle) | Spawned car at observation     | Optional                                     |
| `player`         | [Player](#player)   | Player reference               | Only `playerId`, matching the starting entry |
| `attemptId`      | UUID string         | Run by this player             | Required, matches the same starting entry    |
| `checkpoint`     | Checkpoint          | Checkpoint state for the event | Required                                     |

The first `NbRespawns` (Turbo) or `CurrentRaceRespawns` (Next) sets the
baseline. Requests alone do not count. Only the last `respawn` in a jump
can include `vehicle.position`, the observed destination after the reset.

#### Example

```json
{
  "schemaVersion": "<version>",
  "type": "checkpoint",
  "eventId": "a86f8d3d-7a36-4ec4-a9c9-60c69932bfd1",
  "sessionId": "0e4cb220-49d7-4c84-a42b-e4d21c212947",
  "sequence": 3,
  "occurredAt": "2026-06-21T12:35:06.789Z",
  "durationMs": 10000,
  "roundId": "b979cde4-2ef3-49b6-9ae8-c8231ba701f2",
  "source": {
    "pluginName": "TM Webhooks",
    "pluginVersion": "<version>",
    "game": "turbo"
  },
  "player": {
    "playerId": "6799a01b-238b-44a4-9cb3-f9df73d5f5c7"
  },
  "checkpoint": {
    "checkpointIndex": 1,
    "checkpointLapIndex": 1,
    "lapNumber": 1
  },
  "vehicle": { "speedKmh": 180, "position": { "x": 32, "y": 8, "z": 256 } },
  "attemptId": "657ac0da-d1d5-4071-94f8-99dc0917636b"
}
```

### `round_end`

Match observable cars to starters by `attemptId`. The event preserves
starting order and omits `entries` when no cars are observable.

`durationMs` keeps the highest time for the starting roster even if the clock resets.
Next reads MLFeed during play and the matching driver's script at round end.

| Additional field | Type              | Description                     | Rules                                             |
| ---------------- | ----------------- | ------------------------------- | ------------------------------------------------- |
| `entries`        | [Entry](#entry)[] | Fresh vehicle samples           | Optional                                          |
| `endReason`      | enum              | Reason the captured round ended | `completed`, `restarted`, `aborted`, or `unknown` |

- **Turbo** reports elimination and an unfinished Arcade attempt that consumes
  a credit as `aborted`. The end-turn button also closes the entire turn.
  Arcade waits up to 250 ms for credit or phase changes before reporting
  `unknown`. The clock stops at the first inactive frame. The plugin samples
  the car when it confirms the outcome.
- **Next** reports a captured finish as `completed`, a stable replacement
  spawn as `restarted` and other exits as `aborted`.

```json
{
  "schemaVersion": "<version>",
  "type": "round_end",
  "eventId": "b0985c12-77ac-4f81-8f69-19e89f937df1",
  "sessionId": "0e4cb220-49d7-4c84-a42b-e4d21c212947",
  "sequence": 8,
  "occurredAt": "2026-06-21T12:35:24.790Z",
  "durationMs": 28000,
  "roundId": "b979cde4-2ef3-49b6-9ae8-c8231ba701f2",
  "source": {
    "pluginName": "TM Webhooks",
    "pluginVersion": "<version>",
    "game": "turbo"
  },
  "entries": [
    {
      "player": { "playerId": "6799a01b-238b-44a4-9cb3-f9df73d5f5c7" },
      "attemptId": "657ac0da-d1d5-4071-94f8-99dc0917636b",
      "vehicle": { "speedKmh": 92, "position": { "x": 37, "y": 8, "z": 96 } }
    }
  ],
  "endReason": "completed"
}
```

### `score`

Every score belongs to one player and references at least one captured attempt.
Match `player.playerId` and each ID in `attemptIds` to a [starting entry](#entry).
Read the map and mode from `round_start.map` and `round_start.mode`.

| Additional field  | Type                 | Description                     | Rules                                   |
| ----------------- | -------------------- | ------------------------------- | --------------------------------------- |
| `player.playerId` | UUID string          | Score owner                     | Required, even before name confirmation |
| `player.name`     | string               | Confirmed name                  | Omitted until confirmed in Hot Seat     |
| `attemptIds`      | UUID[]               | This player's captured attempts | Required, unique, in capture order      |
| `vehicle`         | [Vehicle](#vehicle)  | Fresh sample at score capture   | Optional for Hot Seat only              |
| `turnId`          | UUID string          | Arcade turn                     | Required only in Arcade                 |
| `durationMs`      | non-negative integer | Finish time in milliseconds     | Required only in Hot Seat               |

#### Arcade example

Standard Turbo Arcade emits one score when the game saves a confirmed name,
even if it repeats. Defaults, timeouts and stale triggers emit nothing.
The turn can span several rounds. Rank, time and best attempt are omitted
because the leaderboard match is unverified.

Each turn gets a fresh player ID. If capture starts late, the score lists only
the attempts observed in that turn. Zero or more than 256 captured attempts
suppress the score.

```json
{
  "schemaVersion": "<version>",
  "type": "score",
  "eventId": "e28f890d-eb39-4a70-8f69-ad139fe0e8f3",
  "sessionId": "08b71b17-dfa7-421b-895c-b28c2e55dbe3",
  "sequence": 19,
  "occurredAt": "2026-11-09T17:43:33.750Z",
  "source": {
    "pluginName": "TM Webhooks",
    "pluginVersion": "<version>",
    "game": "turbo"
  },
  "turnId": "1367e330-058b-4a5c-b816-c1ffd437d9a9",
  "player": {
    "playerId": "35340a39-0348-405f-85ba-d6e35ea8075d",
    "name": "2222"
  },
  "attemptIds": [
    "57ef73e9-9407-4219-a08f-f4dd8e79c558",
    "bc2d8fa8-2f06-4753-b102-62df6c17b543",
    "b019acd8-ed7f-439c-8596-d5a5f78a92e3"
  ]
}
```

#### Hot Seat example

Standard Turbo Hot Seat emits a score after `finish` for one completed attempt
with a verified time. Aborts and restarts emit none. A later
[`player_name`](#player_name-standard-turbo-hot-seat) can supply a missing
name. The same slot keeps its ID through handovers and renames.

```json
{
  "schemaVersion": "<version>",
  "type": "score",
  "eventId": "908e2de4-61dc-40e5-86c4-799a9a2175b4",
  "sessionId": "0e4cb220-49d7-4c84-a42b-e4d21c212947",
  "sequence": 7,
  "occurredAt": "2026-06-21T12:35:24.789Z",
  "source": {
    "pluginName": "TM Webhooks",
    "pluginVersion": "<version>",
    "game": "turbo"
  },
  "player": {
    "playerId": "6799a01b-238b-44a4-9cb3-f9df73d5f5c7",
    "name": "7777"
  },
  "attemptIds": ["657ac0da-d1d5-4071-94f8-99dc0917636b"],
  "vehicle": { "speedKmh": 95, "position": { "x": 36, "y": 8, "z": 95 } },
  "durationMs": 28000
}
```

### `player_name` (standard Turbo Hot Seat)

| Additional field  | Type        | Description                         | Rules                                          |
| ----------------- | ----------- | ----------------------------------- | ---------------------------------------------- |
| `player.playerId` | UUID string | Human slot whose name was confirmed | Required; stable across renames in the session |
| `player.name`     | string      | Explicitly confirmed name           | Required; nonempty                             |

The first explicit confirmation and each confirmed change emit a name,
even before a round starts. Typing, cancellation, unchanged names, default
labels, stale triggers and ambiguous slot switches emit nothing.

Match `player.playerId` across names, scores and race entries. Use the latest
confirmed name by session sequence for that player's earlier attempts.

#### Example

```json
{
  "schemaVersion": "<version>",
  "type": "player_name",
  "eventId": "0b2b5412-9da6-4700-8343-c92f512ccf97",
  "sessionId": "0e4cb220-49d7-4c84-a42b-e4d21c212947",
  "sequence": 0,
  "occurredAt": "2026-06-21T12:34:54.000Z",
  "source": {
    "pluginName": "TM Webhooks",
    "pluginVersion": "<version>",
    "game": "turbo"
  },
  "player": {
    "playerId": "6799a01b-238b-44a4-9cb3-f9df73d5f5c7",
    "name": "7777"
  }
}
```
