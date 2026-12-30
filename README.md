<div align="center">
  <img src="assets/tm-wh.png" alt="TM Webhooks logo" width="480px">
</div>

<p align="center">
  An Openplanet plugin that emits race events from supported local modes in Trackmania Next (2020) and Trackmania Turbo.
</p>

---

The plugin sends a separate webhook for `start`, `first_throttle`,
`checkpoint`, `lap`, `respawn`, `finish`, and `end`. Every event carries a UUID,
an in-round sequence number, an RFC 3339 UTC timestamp, the in-game duration,
and stable game/source metadata. See [the webhook contract](docs/webhook-contract.md)
or [the OpenAPI description](openapi.yaml) for the complete payload model.

## Supported play

- Trackmania Next local play, campaign, and split screen
- Trackmania Turbo campaign, hot seat, arcade, split screen, and secret modes

Capture is conservative: it stays disabled unless a local playground can be
identified. Pending events share one memory-only queue across rounds. Failed deliveries retry
until a `2xx` response, independently of other events. Delivery may arrive out of
order; receivers must use `game.gameId`, `sequence`, and `eventId` to reconstruct
and deduplicate events. Pending events are lost on plugin unload or game exit.

## Timing precision

`durationMs` uses the in-game race clock, not wall-clock or webhook delivery
time. Its precision depends on how the game exposes each event:

- `first_throttle` and `respawn` are detected by polling game state once per
  rendered frame. Their true transition happened sometime after the previous
  poll and before the current poll, so `durationMs` can be late by up to roughly
  one frame. This also applies when throttle is held through the countdown:
  Turbo may not expose the positive input until the first frame after the timer
  starts. The plugin does not subtract an estimated frame delay because the
  exact transition time is unavailable and any correction would fabricate
  precision.
- `checkpoint`, `lap`, and `finish` are not stamped with the frame in which the
  plugin notices them. The game records their authoritative race-clock times;
  the plugin reads those stored values (`CurCheckpointRaceTime`/`CurRace.Time`
  in Turbo and MLFeed checkpoint/finish times in Trackmania Next). A later
  observation can delay webhook creation and delivery, but it does not change
  these events' `durationMs`.
- `start` is defined at race-clock `0`. `end` uses the race clock when the end
  condition is observed.

## Configuration

Open **Openplanet > Settings > TM Webhooks > Webhook** and set:

- **Endpoint URL**: destination for HTTP POST requests
- **Authentication token**: optional secret sent as `Authorization: Bearer <token>`

Capture and delivery are disabled while the URL is empty. Requests use
`Content-Type: application/json; charset=utf-8` plus `event-type`,
`event-id`, and `event-sequence` headers matching the corresponding payload
fields. When
the token is empty, the request is sent without authentication. The token is
masked and never logged.

## Dependencies

The plugin now ships as one package with one root `info.toml`.

For Trackmania Next, `MLHook`, `MLFeedRaceData`, and `VehicleState` must be
installed. They are declared as optional plugin dependencies so the same
package can still load in Trackmania Turbo, but the plugin intentionally probes
them during startup in Trackmania Next and fails during load if any of them are
missing.

Trackmania Turbo does not require those helper plugins.

## Local race diagnostics

Use the separate [development plugin and receiver](docs/diagnostics.md) to
inspect raw readings from both games. The [API inventory](docs/race-diagnostics-apis.html)
lists the fields, event types and source paths. The [test plan](docs/race-diagnostics-research.md)
explains what to check in each mode.

From PowerShell on the gaming PC, build straight into Turbo's Plugins folder.

```powershell
.\scripts\build-op.ps1 diagnostics "$env:USERPROFILE\OpenplanetTurbo\Plugins"
```

For Next use `OpenplanetNext` in the path. Both targets write `tm-webhooks.op`.
The latest build replaces the previous one. Close the game before switching.

Run `bun dev/inspect.ts` on the [receiver machine](docs/diagnostics.md#start-the-receiver).
It prints two URLs. In **TM Webhooks (Development)** settings, paste the
`tcp://` URL into **Local diagnostics → Receiver URL**. To record normal events
too, clear any authentication token and paste the `http://` URL into
**Webhook → Endpoint URL**. Select **TM Webhooks diagnostics → Start capture**,
play through name registration, then choose **Stop capture** and wait for **Off**.

To [choose fields](docs/diagnostics.md#choose-what-to-record), edit
[dev/capture.json](dev/capture.json) on the receiver and restart capture in
the plugin. Run `bun dev/inspect.ts --list` to preview the selection. The
default includes every eligible field.

Agents can [read the recordings directly](docs/diagnostics.md#read-a-recording-directly)
after the receiver stops. See [recording and storage](docs/diagnostics.md#record-and-review-a-full-race)
for file formats, retention and disk usage. The production package and normal
webhook contract are unchanged.

## Build

Build the shared package on Windows:

```powershell
.\scripts\build-op.ps1 all
```

Or on a Unix-like shell:

```bash
./scripts/build-op.sh all
```

The output file is `dist/tm-webhooks.op`. The archive contains the root
`info.toml` and the shared `src` tree.

Unsigned builds require Openplanet Developer signature mode. Public
distribution requires the normal Openplanet review and signing process.
