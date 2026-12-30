# Webhook Contract

**Receiver migration.** Read `round.roundId` and `round.totalPlayers` in place
of `game.gameId` and `game.totalPlayers`. Use the `event-type` header instead of
`event_type`. `source.game` still identifies the title.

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
Deduplicate by `eventId` and sort by [sequence](#common-fields) within each stream.

## Models

### Source

| Field           | Type   | Description                         | Rules                   |
| --------------- | ------ | ----------------------------------- | ----------------------- |
| `pluginName`    | string | Name of the producing plugin        | Required; `TM Webhooks` |
| `pluginVersion` | string | Version of the producing plugin     | Required plugin SemVer  |
| `game`          | enum   | Trackmania game producing the event | `turbo` or `next`       |

### Round

A round is one timed race. Everyone who starts together shares the same
`round.roundId`, roster size and race event sequence. Each participant has a
separate [attempt](#attempt). A `finish` records one participant's result.
The `end` event closes the round for everyone.

| Example                                        | Rounds | Attempts |
| ---------------------------------------------- | -----: | -------: |
| One solo run                                   |      1 |        1 |
| Four players starting together in split screen |      1 |        4 |
| Two Hot Seat participants driving once each    |      2 |        2 |
| One standard Arcade turn with three timed runs |      3 |        3 |

A timer restart creates a new round and new attempts. A respawn while the
timer continues preserves both IDs.

| Field          | Type             | Description                    | Rules                                                |
| -------------- | ---------------- | ------------------------------ | ---------------------------------------------------- |
| `roundId`      | UUID string      | Identity of the captured round | Required UUID v4, shared by all events in the round  |
| `totalPlayers` | positive integer | Number of players in the round | Required and constant; equals `start.players.length` |

### Player

| Field         | Type                 | Description                          | Rules                                         |
| ------------- | -------------------- | ------------------------------------ | --------------------------------------------- |
| `playerIndex` | non-negative integer | Position of the player in the roster | Required, zero-based, stable within the round |
| `name`        | string               | Display name of the player           | Optional; omitted when unavailable            |
| `login`       | string               | Game login of the player             | Optional; omitted when not exposed            |
| `localId`     | string               | Decimal engine-local login ID        | Optional; Next-only                           |
| `accountId`   | string               | Ubisoft/Nadeo WebServices account ID | Optional; Next-only                           |

`start.players` contains metadata in roster order (`players[i].playerIndex == i`).
Next reads login, login MwId and WebServices user ID from MLFeed.
Turbo reads name and login from `CTrackManiaPlayer`.

### Attempt

An attempt is one participant's run within a round. Use `attemptId` to follow
that run and `participantId` to connect runs by the same local participant
within the [identity lifetime](#participant-lifetime).

| Field           | Type                 | Description                                | Rules                                                     |
| --------------- | -------------------- | ------------------------------------------ | --------------------------------------------------------- |
| `playerIndex`   | non-negative integer | Joins the reference to player metadata     | Required; equals the corresponding player's index         |
| `attemptId`     | UUID string          | Identity of one captured run               | Required UUID v4; fresh per run, retained across respawns |
| `participantId` | UUID string          | Local participant associated with this run | Required UUID v4; lifetime depends on the observed mode   |
| `sessionId`     | UUID string          | Local session containing the run           | Optional; verified standard Turbo arcade or Hot Seat      |
| `turnId`        | UUID string          | Arcade turn containing the run             | Optional; verified standard Turbo arcade only             |

Join `start.attempts[i]` to `start.players[i]`. Each player event repeats the
same `attempt` through checkpoints, laps and respawns. `end` closes the round.

#### Sessions and turns

Standard Turbo Arcade and Hot Seat sessions span rounds. A session resets
on exit, map/script/UI replacement or roster reset. Arcade groups runs by
the observed turn boundary, regardless of how many attempts finish.
Hot Seat scores refer to a single attempt.

#### Participant lifetime

| Mode                                                | How long `participantId` identifies the same participant        |
| --------------------------------------------------- | --------------------------------------------------------------- |
| Ordinary play in either game                        | While the engine racer remains present on the same map and mode |
| Standard Turbo Arcade                               | One turn                                                        |
| Standard Turbo Hot Seat                             | One human slot for the session, including handovers and renames |
| Unverified shared-racer Arcade or Hot Seat variants | One attempt                                                     |

Plugin reload clears all identities. Join results by ID. Names, accounts and
times can repeat, and a controller can change hands without a game signal.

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

All events include the fields below except that session events (`player_name`
and `score`) replace `round` and `durationMs` with `sessionId`.

| Field           | Type                 | Description                             | Rules                                                    |
| --------------- | -------------------- | --------------------------------------- | -------------------------------------------------------- |
| `schemaVersion` | string               | Version of the webhook payload schema   | Required SemVer                                          |
| `type`          | string               | Kind of event represented               | Required event discriminator                             |
| `eventId`       | UUID string          | Unique identity of the captured event   | Globally unique UUID v4; immutable across retries        |
| `sequence`      | non-negative integer | Event position in the stream            | Zero-based capture order within a round or session       |
| `occurredAt`    | RFC 3339 string      | Wall-clock time of capture              | UTC with millisecond precision; immutable across retries |
| `durationMs`    | non-negative integer | Race-clock time of capture              | Race events only                                         |
| `round`         | Round                | Identity and player count for the round | Race events only                                         |
| `source`        | Source               | Metadata describing the event producer  | Required producer metadata                               |

Each `round.roundId` has its own sequence, starting at zero even for partial
captures. Name and score events share a separate sequence per `sessionId`.

In the examples, `<version>` stands for the shared `schemaVersion` and
`source.pluginVersion` from [the manifest](../info.toml) and [OpenAPI](../openapi.yaml).
The race examples show one Turbo round. Next uses `source.game: "next"`.

### `start`

Emitted exactly once when a fully captured round begins.

| Additional field | Type      | Description                        | Rules                                                    |
| ---------------- | --------- | ---------------------------------- | -------------------------------------------------------- |
| `players`        | Player[]  | Players participating in the round | Required; ordered and length equals `round.totalPlayers` |
| `attempts`       | Attempt[] | Attempt and participant references | Required; same indices and length as `players`           |
| `map`            | Map       | Map played during the round        | Nullable;                                                |
| `mode`           | Mode      | Game mode used during the round    | Nullable;                                                |

```json
{
  "schemaVersion": "<version>",
  "type": "start",
  "eventId": "4fda6f13-e003-47f6-a5df-32ec4e826749",
  "sequence": 0,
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
  "players": [
    {
      "playerIndex": 0,
      "name": "Player One",
      "login": "player-one"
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
    "name": "campaign"
  },
  "attempts": [
    {
      "playerIndex": 0,
      "attemptId": "657ac0da-d1d5-4071-94f8-99dc0917636b",
      "participantId": "91852b93-8e35-4567-a049-2b7e16a04187"
    }
  ]
}
```

### `first_throttle`

Emitted once per player on the first positive throttle reading of the race
unless the last valid countdown sample or first valid race sample was
positive. A restart re-arms it. Laps and respawns do not.

| Additional field | Type    | Description                         | Rules                                                  |
| ---------------- | ------- | ----------------------------------- | ------------------------------------------------------ |
| `player`         | Player  | Full snapshot of the event's player | Required; matches `start.players[player.playerIndex]`  |
| `attempt`        | Attempt | Run and participant reference       | Required; matches `start.attempts[player.playerIndex]` |

```json
{
  "schemaVersion": "<version>",
  "type": "first_throttle",
  "eventId": "652d3844-9e57-4528-94e4-1bfe20c0b194",
  "sequence": 1,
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
    "playerIndex": 0,
    "name": "Player One",
    "login": "player-one"
  },
  "attempt": {
    "playerIndex": 0,
    "attemptId": "657ac0da-d1d5-4071-94f8-99dc0917636b",
    "participantId": "91852b93-8e35-4567-a049-2b7e16a04187"
  }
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

| Additional field | Type       | Description                         | Rules                                                  |
| ---------------- | ---------- | ----------------------------------- | ------------------------------------------------------ |
| `player`         | Player     | Full snapshot of the event's player | Required; matches `start.players[player.playerIndex]`  |
| `attempt`        | Attempt    | Run and participant reference       | Required; matches `start.attempts[player.playerIndex]` |
| `checkpoint`     | Checkpoint | Checkpoint state for the event      | Required                                               |

#### Example

```json
{
  "schemaVersion": "<version>",
  "type": "checkpoint",
  "eventId": "a86f8d3d-7a36-4ec4-a9c9-60c69932bfd1",
  "sequence": 2,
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
    "playerIndex": 0,
    "name": "Player One",
    "login": "player-one"
  },
  "checkpoint": {
    "checkpointIndex": 1,
    "checkpointLapIndex": 1,
    "lapNumber": 1
  },
  "attempt": {
    "playerIndex": 0,
    "attemptId": "657ac0da-d1d5-4071-94f8-99dc0917636b",
    "participantId": "91852b93-8e35-4567-a049-2b7e16a04187"
  }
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
  "sequence": 6,
  "occurredAt": "2026-06-21T12:36:46.789Z",
  "durationMs": 110000,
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

### `score` (standard Turbo arcade)

| Additional field  | Type        | Description                                       | Rules                                                                |
| ----------------- | ----------- | ------------------------------------------------- | -------------------------------------------------------------------- |
| `sessionId`       | UUID string | Local arcade session                              | Required                                                             |
| `turnId`          | UUID string | Turn whose name was confirmed                     | Required                                                             |
| `mode`            | string      | Score variant                                     | Required; `arcade`                                                   |
| `mapUid`          | string      | Map identifier                                    | Required; nonempty                                                   |
| `player`          | object      | Entered player metadata                           | Required; nonempty `name`                                            |
| `attemptIds`      | UUID[]      | Captured attempts belonging to this turn          | Required; unique, in capture order; may be empty for partial capture |
| `participantIds`  | UUID[]      | Participants associated with captured turn racers | Required; unique, in first-capture order                             |
| `captureComplete` | boolean     | Whether the whole turn was captured               | Required; false for missing lifecycle/attempt observations           |

A score follows explicit name confirmation and commit, even if the name
matches a previous turn. Stale triggers, defaults and timeouts emit nothing.
The score can arrive after the referenced rounds end. Rank, time and best
attempt are omitted because the leaderboard match is unverified.

`captureComplete` measures coverage. An aborted run can be fully captured.
Late attachment or gaps can leave a partial list. A new turn clears pending
associations. More than 256 attempts suppresses the score.

#### Example

```json
{
  "schemaVersion": "<version>",
  "type": "score",
  "eventId": "e28f890d-eb39-4a70-8f69-ad139fe0e8f3",
  "sequence": 0,
  "occurredAt": "2026-11-09T17:43:33.750Z",
  "source": {
    "pluginName": "TM Webhooks",
    "pluginVersion": "<version>",
    "game": "turbo"
  },
  "sessionId": "08b71b17-dfa7-421b-895c-b28c2e55dbe3",
  "turnId": "1367e330-058b-4a5c-b816-c1ffd437d9a9",
  "mode": "arcade",
  "mapUid": "ExampleMapUid",
  "player": {
    "name": "2222"
  },
  "attemptIds": [
    "57ef73e9-9407-4219-a08f-f4dd8e79c558",
    "bc2d8fa8-2f06-4753-b102-62df6c17b543",
    "b019acd8-ed7f-439c-8596-d5a5f78a92e3"
  ],
  "captureComplete": true,
  "participantIds": ["35340a39-0348-405f-85ba-d6e35ea8075d"]
}
```

### `player_name` (standard Turbo Hot Seat)

| Additional field | Type        | Description                         | Rules                                          |
| ---------------- | ----------- | ----------------------------------- | ---------------------------------------------- |
| `sessionId`      | UUID string | Local Hot Seat session              | Required                                       |
| `participantId`  | UUID string | Human slot whose name was confirmed | Required; stable across renames in the session |
| `name`           | string      | Explicitly confirmed name           | Required; nonempty                             |

The first explicit confirmation and each confirmed change emit a name,
even before a round starts. Typing, cancellation, unchanged names, default
labels, stale triggers and ambiguous slot switches emit nothing.

Apply the latest name by session sequence to that participant's earlier
attempts. Previously serialized events stay unchanged.

#### Example

```json
{
  "schemaVersion": "<version>",
  "type": "player_name",
  "eventId": "0b2b5412-9da6-4700-8343-c92f512ccf97",
  "sequence": 0,
  "occurredAt": "2026-11-09T19:20:00.000Z",
  "source": {
    "pluginName": "TM Webhooks",
    "pluginVersion": "<version>",
    "game": "turbo"
  },
  "sessionId": "0e4cb220-49d7-4c84-a42b-e4d21c212947",
  "participantId": "d2d1593a-ae5b-4fcf-9cdc-ecfd2530bce2",
  "name": "7777"
}
```

### `score` (standard Turbo Hot Seat)

| Additional field | Type                 | Description                              | Rules                                                    |
| ---------------- | -------------------- | ---------------------------------------- | -------------------------------------------------------- |
| `sessionId`      | UUID string          | Local Hot Seat session                   | Required                                                 |
| `participantId`  | UUID string          | Human slot that owns the attempt         | Required                                                 |
| `mode`           | string               | Score variant                            | Required; `hot-seat`                                     |
| `mapUid`         | string               | Map identifier                           | Required; nonempty                                       |
| `attemptId`      | UUID string          | Completed captured attempt               | Required; matches the race's `attempt.attemptId`         |
| `result`         | object               | Completed-attempt result                 | Required; fields below                                   |
| `result.status`  | string               | Result status                            | Required; `finished`                                     |
| `result.timeMs`  | non-negative integer | Authoritative final time in milliseconds | Required                                                 |
| `player`         | object               | Entered player metadata                  | Optional; contains nonempty `name`; omitted when unknown |

A completed attempt with an authoritative finish time emits one score after
`finish` in capture order. Aborts and restarts emit none. The time belongs to
that run, even if the player has a faster personal best.

`player` is omitted until the participant confirms a name. A later
[`player_name`](#player_name-standard-turbo-hot-seat) can resolve earlier
scores. Handing the controller back to a known slot preserves its ID.

#### Example

```json
{
  "schemaVersion": "<version>",
  "type": "score",
  "eventId": "908e2de4-61dc-40e5-86c4-799a9a2175b4",
  "sequence": 1,
  "occurredAt": "2026-11-09T19:20:00.000Z",
  "source": {
    "pluginName": "TM Webhooks",
    "pluginVersion": "<version>",
    "game": "turbo"
  },
  "sessionId": "0e4cb220-49d7-4c84-a42b-e4d21c212947",
  "participantId": "d2d1593a-ae5b-4fcf-9cdc-ecfd2530bce2",
  "mode": "hot-seat",
  "mapUid": "ExampleMapUid",
  "attemptId": "8d11a937-9e19-4382-97b7-0fcea4f1b10b",
  "result": {
    "status": "finished",
    "timeMs": 26398
  },
  "player": {
    "name": "7777"
  }
}
```
