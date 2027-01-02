# Trackmania Webhook Plugin

The plugin sends [webhooks](webhook-contract.md) for local Trackmania races.
Standard Turbo Arcade and Hot Seat also report confirmed names and scores.

## Glossary

| Term    | Definition                                     | Example                                          |
| ------- | ---------------------------------------------- | ------------------------------------------------ |
| Session | Continuous local play on one map in one mode.  | Two friends alternate runs in Hot Seat.          |
| Turn    | The rounds that count toward one Arcade score. | Three runs, one leaderboard entry.               |
| Round   | One timed race shared by all starting players. | Four split-screen players share one round.       |
| Attempt | One player's run in a round.                   | Four split-screen players make four attempts.    |
| Player  | A local racer or human player slot.            | A Hot Seat player keeps their ID after a rename. |
| Entry   | A player and their attempt ID for one round.   | A two-player start has two entries.              |

## Supported Games and Modes

Both games share race tracking, serialization and delivery.
[Supported modes](../README.md#supported-play) require a verified local
playground. When mode metadata is unavailable, `round_start.mode` is `null`.
Next checks its [dependencies](../README.md#dependencies) at startup.

## Architecture

`src/Main.as` coordinates the game adapters and `src/services`. Keep
game-specific detection behind adapter interfaces and guard integration
points with the appropriate game define.

### Session and player identity

Both adapters keep a `LocalSession` across timer restarts. A change of local
game, map or mode starts a new session. Replacing the Hot Seat roster also
starts a new session. Renaming a slot or handing over the controller keeps
the session.

Each session assigns [player IDs](webhook-contract.md#player-id-lifetime)
and sequences every event. `RoundTracker` keeps the original session and
matches attempts by engine handle, engine ID and start time.

### Player metadata

Starting entries carry the engine `player.profile` and any confirmed
`player.name` separately. Later player race events reference the starting
entry by `roundId`, `attemptId` and `player.playerId`.

### Turbo names and scores

The standard modes below read UI state before the tracker freezes attempts.
Secret and unverified multi-racer variants skip name and score capture. A read
exception disables the affected service until reload. Race capture continues.

- **Arcade** tracks phases and credits across rounds. A changed name trigger
  followed by a cleared insertion index confirms a score. The transient
  `ScoreWritten` flag alone is insufficient. A lifecycle gap clears pending
  associations. Each turn owns one player ID across engine racer changes.
  Only turns with 1 to 256 captured attempts emit a score.
- **Hot Seat** uses `Net_NbPlayer` for up to 16 human slots sharing one engine
  player (`Net_NbPlayers`). Replacing the roster resets the session and slot IDs.
  A name trigger requires stable slot and handover counters. Scores use the frozen owner and finish time after `finish`.

## Configuration

[Base URL and token changes](webhook-contract.md#transport) apply to
event retries immediately. Clearing the base URL pauses capture and delivery,
preserves queued events and drops pending file work.
An active run keeps its owner across a pause. The plugin
tracks turn and roster changes but skips events observed while paused.
Enabling capture mid-round can yield a partial round.
Request failures follow the normal retry policy.

## Time

Both games use `Time::Stamp` and `Time::FormatStringUTC` for `occurredAt`,
with milliseconds from `Time::Now`. [Race durations](../README.md#timing-precision)
follow the in-game timer, including pauses. Delivery delays affect neither.

## Round Lifecycle

- Freeze identity and any Arcade `turnId` at `round_start`. Sample the vehicle at each event.
- Emit [`first_throttle`](webhook-contract.md#first_throttle) once per eligible attempt.
- Emit [checkpoint and lap events](webhook-contract.md#checkpoint-lap-respawn-and-finish)
  only on validation changes. Use the [checkpoint indices](webhook-contract.md#checkpoint)
  for the current lap.
- Count increases after the first valid respawn reading, including repeats
  at the same destination. Respawns preserve the attempt while the timer runs.
- Emit at most one `finish` per player on the final crossing. Some modes
  allow only the winner to finish.
- Close the round with one [`round_end`](webhook-contract.md#round_end) after all observed
  finishes. Delivery on shutdown is best effort.

Within a frame, process players in observation order. For each player, capture
throttle first, then checkpoint, lap or finish, then respawns.

## Delivery

The in-memory event queue follows the [transport and retry rules](webhook-contract.md#transport).
Each event retains its serialized payload, request, retry count and deadline.
Poll every 50 ms, cancel requests after 10 seconds and keep other slots
available during backoff. Log the event ID, attempt count, status and a
bounded response excerpt. Never log the token.

[Run files](webhook-contract.md#run-files) use a separate
queue and share the event receiver's base URL and token. Copy the finish IDs
from the tracked entry before the roster changes. Poll uploads independently while Turbo decodes delayed saves.

## Contract

Update [OpenAPI](../openapi.yaml) and the [webhook contract](webhook-contract.md)
together for changes to payloads, headers, authentication or responses.
For a release, bump `meta.version` in [`info.toml`](../info.toml) and
`info.version` in OpenAPI together. CI checks that they match.

Use major releases for breaking changes, minor releases for optional additions
and patches for corrections that preserve the accepted JSON.

## Build and Release

- [Both build scripts](../README.md#build) package the root `info.toml` and
  `src` as `tm-webhooks.op` for both games.
- The manifest supplies both `schemaVersion` and `source.pluginVersion`.
- `.github/workflows/publish.yml` publishes the artifact on merge into `main`.

CI checks OpenAPI, the [scenarios](../tests/README.md) and the shared build.
Scenarios play the real plugin source for both games and check everything it
sends against OpenAPI. A scenario that fits both games runs in both.
