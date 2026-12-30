# Trackmania Webhook Plugin

The plugin sends [webhooks](webhook-contract.md) for local Trackmania races.
Standard Turbo Arcade and Hot Seat also report confirmed names and scores.

## Glossary

| Term         | Definition                                             | Example                                          |
| ------------ | ------------------------------------------------------ | ------------------------------------------------ |
| Session      | A series of rounds in Turbo Arcade or Hot Seat.        | Two friends alternate runs in Hot Seat.          |
| Turn         | The rounds that count toward one Arcade score.         | Three runs, one leaderboard entry.               |
| Round        | One timed race shared by all starting players.         | Four split-screen players share one round.       |
| Attempt      | One participant's run in a round.                      | Four split-screen players make four attempts.    |
| Participant  | A local racer or human player slot.                    | A Hot Seat player keeps their ID after a rename. |
| Player index | A player's zero-based position in the starting roster. | The second player has index `1`.                 |

## Supported Games and Modes

Both games share race tracking, serialization and delivery.
[Supported modes](../README.md#supported-play) require a verified local
playground. Unknown mode metadata can be omitted when local play is certain.
Next checks its [dependencies](../README.md#dependencies) at startup.

## Architecture

`src/Main.as` coordinates the game adapters and `src/services`. Keep
game-specific detection behind adapter interfaces and guard integration
points with the appropriate game define.

### Participant identity

Both adapters use `ParticipantRegistry` to assign local UUIDs to engine
players. `RoundTracker` freezes player metadata and attempts at start, then
matches engine handles even when the roster shrinks. See [participant
lifetimes](webhook-contract.md#participant-lifetime) for the mode-specific rules.

### Turbo session events

The standard modes below read UI state before the tracker freezes attempts.
Secret and unverified multi-racer variants skip session capture. A read
exception disables the affected service until reload. Race capture continues.

- **Arcade** tracks phases and credits across rounds. A changed name trigger
  followed by a cleared insertion index confirms a score. The transient
  `ScoreWritten` flag alone is insufficient. A lifecycle gap clears pending
  associations. Overflow beyond 256 attempts or 16 participants suppresses
  the score.
- **Hot Seat** uses `Net_NbPlayer` for up to 16 human slots sharing one engine
  player (`Net_NbPlayers`). Roster selection, restart, generation or size
  changes reset the session. A name trigger requires stable slot and handover
  counters. Scores use the frozen owner and finish time after `finish`.

## Configuration

[Endpoint and token changes](../README.md#configuration) take effect immediately,
including on retries. Clearing the URL pauses capture and delivery without
clearing the queue. Enabling capture mid-round can yield a partial round.
Request failures follow the normal retry policy.

## Time

Both games use `Time::Stamp` and `Time::FormatStringUTC` for `occurredAt`,
with milliseconds from `Time::Now`. [Race durations](../README.md#timing-precision)
follow the in-game timer, including pauses. Delivery delays affect neither.

## Round Lifecycle

- At timer zero, freeze the roster and emit `start` before any player events.
- Emit [`first_throttle`](webhook-contract.md#first_throttle) once per eligible attempt.
- Emit [checkpoint and lap events](webhook-contract.md#checkpoint-lap-respawn-and-finish)
  only on validation changes. Use the [checkpoint indices](webhook-contract.md#checkpoint)
  for the current lap.
- Count every respawn, including repeats at the same destination. Respawning
  at the start with the timer running preserves the attempt.
- Emit at most one `finish` per player on the final crossing. Some modes
  allow only the winner to finish.
- Close the round with one [`end`](webhook-contract.md#end) after all observed
  finishes. Delivery on shutdown is best effort.

Within a frame, process players in observation order. For each player, capture
throttle first, then checkpoint, lap or finish, then respawns.

## Delivery

One in-memory queue implements the [transport and retry rules](webhook-contract.md#transport).
Each event retains its serialized payload, request, retry count and deadline.
Poll every 50 ms, cancel requests after 10 seconds and keep other slots
available during backoff. Log the event ID, attempt count, status and a
bounded response excerpt. Never log the token.

## Contract

Update [OpenAPI](../openapi.yaml) and the [webhook contract](webhook-contract.md)
together for changes to payloads, headers, authentication or responses.
The unpublished 1.1.0 includes a breaking round rename as an exception to
the usual schema versioning rules. Plugin versions are independent.

- Major versions cover breaking changes.
- Minor versions add optional fields or event variants.
- Patches correct documentation or schemas without changing accepted JSON.

## Build and Release

- [Both build scripts](../README.md#build) package the root `info.toml` and
  `src` as `tm-webhooks.op` for both games.
- The manifest version supplies `source.pluginVersion`.
- `.github/workflows/publish.yml` publishes the artifact on merge into `main`.

## Automated Verification

CI must:

- Validate `openapi.yaml`.
- Verify representative JSON fixtures against every event schema.
- Build the shared plugin artifact.
- Run shared service tests against both game adapters where practical.
