# Webhook Contract

**Receiver migration.** Read `sessionId` at the event root. Order all events
by `sequence` within that session, including events from different rounds.
Read `round.roundId` and `round.totalPlayers` in place
of `game.gameId` and `game.totalPlayers`. Use the `event-type` header instead of
`event_type`. `source.game` still identifies the title. Read `attemptId` beside
`player` and `turnId` at the event root for verified Arcade turns.

## Transport

The plugin sends each event directly to the configured URL:

```http
POST /
Content-Type: application/json; charset=utf-8
event-type: <type>
event-id: <eventId>
event-sequence: <sequence>
[Authorization: Bearer <token>]
```

The three event headers mirror the body and stay fixed across retries.
`Authorization` is present only when a token is configured.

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

Events may arrive before `start`, out of order or more than once.
Deduplicate by `eventId`. Retries keep the same [sequence](#common-fields).

## Models

### Source

| Field           | Type   | Description                         | Rules                   |
| --------------- | ------ | ----------------------------------- | ----------------------- |
| `pluginName`    | string | Name of the producing plugin        | Required; `TM Webhooks` |
| `pluginVersion` | string | Version of the producing plugin     | Required plugin SemVer  |
| `game`          | enum   | Trackmania game producing the event | `turbo` or `next`       |

### Round

A round is one timed race. Everyone who starts together shares the same
`round.roundId` and roster size. Each player has a
separate [attempt](#attempt). A `finish` records one player's result.
The `end` event closes the round for everyone.

| Example                                        | Rounds | Attempts |
| ---------------------------------------------- | -----: | -------: |
| One solo run                                   |      1 |        1 |
| Four players starting together in split screen |      1 |        4 |
| Two Hot Seat players driving once each         |      2 |        2 |
| One standard Arcade turn with three timed runs |      3 |        3 |

A timer restart creates a new round and new attempts. A respawn while the
timer continues preserves both IDs.

| Field          | Type             | Description                    | Rules                                                |
| -------------- | ---------------- | ------------------------------ | ---------------------------------------------------- |
| `roundId`      | UUID string      | Identity of the captured round | Required UUID v4, shared by all events in the round  |
| `totalPlayers` | positive integer | Number of players in the round | Required and constant; equals `start.entries.length` |

### Entry

`start.entries` lists players in starting order. Later race events for a
player repeat both fields at the event root, even if another player leaves.

| Field       | Type              | Description                            | Rules                           |
| ----------- | ----------------- | -------------------------------------- | ------------------------------- |
| `player`    | [Player](#player) | Player at round start                  | Required, frozen for the round  |
| `attemptId` | UUID string       | One [attempt](#attempt) by this player | Required UUID v4, fresh per run |

### Player

| Field       | Type        | Description                          | Rules                                                                  |
| ----------- | ----------- | ------------------------------------ | ---------------------------------------------------------------------- |
| `playerId`  | UUID string | Local player identity                | Required UUID v4, with a [mode-specific lifetime](#player-id-lifetime) |
| `name`      | string      | Display name of the player           | Optional; omitted when unavailable                                     |
| `login`     | string      | Game login of the player             | Optional; omitted when not exposed                                     |
| `localId`   | string      | Decimal engine-local login ID        | Optional; Next-only                                                    |
| `accountId` | string      | Ubisoft/Nadeo WebServices account ID | Optional; Next-only                                                    |

Next reads login, login MwId and WebServices user ID from MLFeed.
Turbo reads name and login from `CTrackManiaPlayer`.

#### Player ID lifetime

| Mode                                                | How long `playerId` identifies the same player                  |
| --------------------------------------------------- | --------------------------------------------------------------- |
| Ordinary play in either game                        | While the engine racer remains present on the same map and mode |
| Standard Turbo Arcade                               | One turn                                                        |
| Standard Turbo Hot Seat                             | One slot until roster reset, including handovers and renames    |
| Unverified shared-racer Arcade or Hot Seat variants | One attempt                                                     |

Plugin reload clears all identities. Join results by ID. Names, accounts and
times can repeat, and a controller can change hands without a game signal.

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
available, `start.map` is `null`. Both games preserve `CollectionName` as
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

A session covers continuous local play on one map in one mode. Restarts,
respawns, new Arcade turns and Hot Seat handovers keep the same `sessionId`.
Leaving local play, changing map or mode, or reloading the plugin starts a
new session on the next capture.

| Field           | Type                 | Description                            | Rules                                                        |
| --------------- | -------------------- | -------------------------------------- | ------------------------------------------------------------ |
| `schemaVersion` | string               | Version of the webhook payload schema  | Required SemVer                                              |
| `type`          | string               | Kind of event represented              | Required event discriminator                                 |
| `eventId`       | UUID string          | Unique identity of the captured event  | Globally unique UUID v4; immutable across retries            |
| `sessionId`     | UUID string          | Local game session                     | Required on every event                                      |
| `sequence`      | non-negative integer | Capture order within the session       | Starts at zero, increments across all event types and rounds |
| `occurredAt`    | RFC 3339 string      | Wall-clock time of capture             | UTC with millisecond precision; immutable across retries     |
| `source`        | Source               | Metadata describing the event producer | Required producer metadata                                   |

Race events also include [`round`](#round) and `durationMs` (elapsed race
time in milliseconds). A name can precede the first `start`.

For a verified Turbo Arcade turn, every race event from `start` through `end`
and the resulting `score` share one top-level `turnId` (UUID v4). It stays the
same across rounds in the turn. Other events omit it.

In the examples, `<version>` stands for the shared `schemaVersion` and
`source.pluginVersion` from [the manifest](../info.toml) and [OpenAPI](../openapi.yaml).
The Hot Seat examples share one session. Next uses `source.game: "next"`.

### `start`

Emitted exactly once when a fully captured round begins.

| Additional field | Type              | Description                         | Rules                                                          |
| ---------------- | ----------------- | ----------------------------------- | -------------------------------------------------------------- |
| `entries`        | [Entry](#entry)[] | One player and attempt ID per entry | Required in starting order, length equals `round.totalPlayers` |
| `map`            | Map               | Map played during the round         | Nullable                                                       |
| `mode`           | Mode              | Game mode used during the round     | Nullable                                                       |

```json
{
  "schemaVersion": "<version>",
  "type": "start",
  "eventId": "4fda6f13-e003-47f6-a5df-32ec4e826749",
  "sessionId": "0e4cb220-49d7-4c84-a42b-e4d21c212947",
  "sequence": 1,
  "occurredAt": "2026-06-21T12:34:56.789Z",
  "durationMs": 0,
  "round": {
    "roundId": "b979cde4-2ef3-49b6-9ae8-c8231ba701f2",
    "totalPlayers": 1
  },
  "source": {
    "pluginName": "TM Webhooks",
    "pluginVersion": "<version>",
    "game": "turbo"
  },
  "entries": [
    {
      "player": {
        "playerId": "6799a01b-238b-44a4-9cb3-f9df73d5f5c7",
        "name": "Player One",
        "login": "player-one"
      },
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
positive. A restart re-arms it. Laps and respawns do not.

| Additional field | Type        | Description                         | Rules                                              |
| ---------------- | ----------- | ----------------------------------- | -------------------------------------------------- |
| `player`         | Player      | Full snapshot of the event's player | Required, matches the player in the starting entry |
| `attemptId`      | UUID string | Run by this player                  | Required, matches the same starting entry          |

```json
{
  "schemaVersion": "<version>",
  "type": "first_throttle",
  "eventId": "652d3844-9e57-4528-94e4-1bfe20c0b194",
  "sessionId": "0e4cb220-49d7-4c84-a42b-e4d21c212947",
  "sequence": 2,
  "occurredAt": "2026-06-21T12:34:56.914Z",
  "durationMs": 125,
  "round": {
    "roundId": "b979cde4-2ef3-49b6-9ae8-c8231ba701f2",
    "totalPlayers": 1
  },
  "source": {
    "pluginName": "TM Webhooks",
    "pluginVersion": "<version>",
    "game": "turbo"
  },
  "player": {
    "playerId": "6799a01b-238b-44a4-9cb3-f9df73d5f5c7",
    "name": "Player One",
    "login": "player-one"
  },
  "attemptId": "657ac0da-d1d5-4071-94f8-99dc0917636b"
}
```

### `checkpoint`, `lap`, `respawn`, and `finish`

These event types share one contract:

| Event type   | Emitted when                                             | Rules                                                        |
| ------------ | -------------------------------------------------------- | ------------------------------------------------------------ |
| `checkpoint` | A player validates an intermediate checkpoint            | Both indices are positive                                    |
| `lap`        | A player starts a new lap after crossing the finish line | `checkpointLapIndex` is `0`; not emitted on the final finish |
| `respawn`    | A respawn action is detected for a player                | Indices identify the destination and are both `0` at start   |
| `finish`     | A player finishes the round                              | Once per finisher, with the final `durationMs`               |

| Additional field | Type        | Description                         | Rules                                              |
| ---------------- | ----------- | ----------------------------------- | -------------------------------------------------- |
| `player`         | Player      | Full snapshot of the event's player | Required, matches the player in the starting entry |
| `attemptId`      | UUID string | Run by this player                  | Required, matches the same starting entry          |
| `checkpoint`     | Checkpoint  | Checkpoint state for the event      | Required                                           |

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
  "round": {
    "roundId": "b979cde4-2ef3-49b6-9ae8-c8231ba701f2",
    "totalPlayers": 1
  },
  "source": {
    "pluginName": "TM Webhooks",
    "pluginVersion": "<version>",
    "game": "turbo"
  },
  "player": {
    "playerId": "6799a01b-238b-44a4-9cb3-f9df73d5f5c7",
    "name": "Player One",
    "login": "player-one"
  },
  "checkpoint": {
    "checkpointIndex": 1,
    "checkpointLapIndex": 1,
    "lapNumber": 1
  },
  "attemptId": "657ac0da-d1d5-4071-94f8-99dc0917636b"
}
```

### `end`

Emitted when capture of the round ends. It adds `endReason` and contains no
player fields.

| Additional field | Type | Description                     | Rules                                             |
| ---------------- | ---- | ------------------------------- | ------------------------------------------------- |
| `endReason`      | enum | Reason the captured round ended | `completed`, `restarted`, `aborted`, or `unknown` |

- **Turbo** reports elimination and an unfinished Arcade attempt that consumes
  a credit as `aborted`. The end-turn button also closes the entire turn.
  Phase and credit updates can lag a reset, so the plugin waits up to 250 ms
  to distinguish an abort from a restart. It retains the last race time and
  reports `unknown` if the evidence remains inconclusive.
- **Next** reports a captured finish as `completed`, a stable replacement
  spawn as `restarted` and other exits as `aborted`.

```json
{
  "schemaVersion": "<version>",
  "type": "end",
  "eventId": "b0985c12-77ac-4f81-8f69-19e89f937df1",
  "sessionId": "0e4cb220-49d7-4c84-a42b-e4d21c212947",
  "sequence": 8,
  "occurredAt": "2026-06-21T12:35:24.790Z",
  "durationMs": 28000,
  "round": {
    "roundId": "b979cde4-2ef3-49b6-9ae8-c8231ba701f2",
    "totalPlayers": 1
  },
  "source": {
    "pluginName": "TM Webhooks",
    "pluginVersion": "<version>",
    "game": "turbo"
  },
  "endReason": "completed"
}
```

### `score`

Every score belongs to one player and references at least one captured attempt.
Match `player.playerId` and each ID in `attemptIds` to a [start entry](#entry).
Read the map and mode from `start.map` and `start.mode`.

| Additional field  | Type                 | Description                     | Rules                                   |
| ----------------- | -------------------- | ------------------------------- | --------------------------------------- |
| `player.playerId` | UUID string          | Score owner                     | Required, even before name confirmation |
| `player.name`     | string               | Confirmed name                  | Omitted until confirmed in Hot Seat     |
| `attemptIds`      | UUID[]               | This player's captured attempts | Required, unique, in capture order      |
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
