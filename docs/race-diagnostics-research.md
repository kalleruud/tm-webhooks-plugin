# Local race diagnostics for Turbo and Next

[Open the API inventory](race-diagnostics-apis.html) to search every candidate field, method, object link and documented event label by game. Select a class to see its access paths and Openplanet reference. **Export CSV** saves the current selection with blank columns for build, mode, observed status and notes. Clear the filters for the full test sheet.

See the [installation guide](diagnostics.md) for the implemented development kit and the [original design](race-diagnostics.html) for its scope. Both readers have run with simulated bindings. Live Turbo Arcade testing confirmed normal webhooks and raw diagnostics after revising the local race check. The original eight-second buffer held 600 frames with 4,168 readings each. The car was stationary in those retained frames. Full runs now use [continuous recording](diagnostics.md#record-and-review-a-full-race). Live Next coverage still needs verification. The inventory uses the [Turbo reference build from 2016-11-07](https://turbo.openplanet.dev/TrackMania/CTrackManiaPlayer) and the [Next reference build from 2026-01-26](https://next.openplanet.dev/ShootMania/CSmScriptPlayer). A documented member can be unavailable, inactive or unsafe to read in a particular game mode.

## What the probe would read

The inventory includes **2,142 candidate fields**, **six scalar queries** and **362 object links** across 129 different class names. The links include the Next map author ghost query. A class in both games has two entries. Count fields once per game, class and member, including inherited fields. Several classes can expose the same underlying state. The totals describe the test list. They do not predict the number of distinct events or readings per frame.

| Area                         | Turbo fields | Next fields | What to look for                                                               |
| ---------------------------- | -----------: | ----------: | ------------------------------------------------------------------------------ |
| Drivers and vehicles         |          161 |         237 | Each car's position, orientation, motion, inputs, handling, damage and stunts  |
| Pending events               |           56 |         102 | Native event codes and event-specific fields, including simultaneous entries   |
| Offline setup and roster     |          145 |         101 | Menu state, names, focus, result labels, hot-seat slots and teams              |
| Sessions and rules           |          230 |         262 | Start, warm-up, round, lap, respawn, local rules, loading and performance      |
| Clocks, screens and cameras  |          151 |         103 | Per-screen time and rank, sequence, countdown, camera, replay and overlays     |
| Results and ghosts           |           97 |          62 | Checkpoints, scores, medals, previous and best runs, ghost and replay metadata |
| Map and campaign             |          120 |         115 | Selection, objectives, vehicle, map size, collection, mood and water           |
| Track geometry and landmarks |           65 |         117 | Blocks, items, paths, gates, sectors, waypoints and dynamic map objects        |
| Scene physics                |            0 |          18 | Collision geometry counters and moving scenery in Next                         |
| **Total**                    |    **1,025** |   **1,117** | **88 Turbo and 100 Next class entries**, including access-only classes         |

### Offline names

The first full Turbo Arcade recording showed a transition from `Finished` to `BeforeStart` before `CustomMTClip_WithUIInteraction`, then `EndRound` and the replay context `Arcade_0`. Turbo used the same interactive clip before the first start. The probe remembers a finish in the same local playground to distinguish the two. Next can signal `Finish` directly. Both readers check for the podium, round end and solo record sequence.

During local results, compare `SelectedName` and `SelectedNickname` with visible entries, submitted control IDs and ghost nicknames. The UI may use one label per letter. Preserve each separate `CGameManialinkLabel.Value` or `CControlLabel.Label`, its index and any game formatting. The automatic filter admits three uppercase letters in plain entries and one or three on display labels. Other entry text requires the verified name ID. A visible word or selected name alone cannot prove registration.

For a separate offline setup screen, the manual workflow still applies.

Arm capture before entering the local setup screen. Begin reading only when the local screen is recognized. Follow the [Turbo](https://turbo.openplanet.dev/Game/CGameCtnMenusManiaPlanet) or [Next](https://next.openplanet.dev/Game/CGameCtnMenusManiaPlanet) menu's `ManialinkScriptHandlerMenus` and any verified local layer's `LocalPage.ScriptHandler`. The [Next page](https://next.openplanet.dev/Game/CGameManialinkPage) exposes a generic handler. A cast can fail.

1. Use a disposable name. Identify the offline screen and the name control by their IDs, visibility and type before reading text. Treat password, unrelated and unidentified controls as out of scope.
2. While that exact control is visible, read `CGameManialinkEntry.Value` or `CControlEntry.String` at its own path. Keep both if both exist. The [Turbo](https://turbo.openplanet.dev/Game/CGameManialinkScriptEvent) and [Next](https://next.openplanet.dev/Game/CGameManialinkScriptEvent) event lists include `EntrySubmit`. Observe the control ID and event code separately. The entry can change or disappear before the next frame. Also check `CGameCtnMenusManiaPlanet.SelectedName` on that screen in both games. Verify what it refers to before treating it as a player name.
3. In [Turbo local multiplayer](https://turbo.openplanet.dev/TrackMania/CTrackManiaRaceMultiLocal), inspect all eight `PlayerName` and best-score slots, `MultiLocalPlayerInfos` and the four [race interface](https://turbo.openplanet.dev/TrackMania/CTrackManiaRaceInterface) slots. In [Next](https://next.openplanet.dev/Game/CGameTerminal), follow `ControlledPlayer.User.Name` and `GUIPlayer.User.Name` separately. Retain each source index, even if two names are identical. A roster value alone cannot establish submission.

### Official and recorded ghosts

- On both games, inspect `ChallengeParameters.RaceValidateGhost` on the active map every frame because it can be null at load. Compare its path and `RaceTime` with `PlayerRecordedGhost`, `PlayerBestGhost`, `ReplayRecord.Ghosts`, `PrevReplayRecord.Ghosts` and any clip track's `GhostModel`. Keep `GhostNickname` and `RecordingContext` unchanged. Ghost identity and the player's current display name can differ.
- Turbo's [single-player ghost playground](https://turbo.openplanet.dev/TrackMania/CTrackManiaRace1PGhosts) exposes `MedalGhosts` and `ChallengeGhostInfos`. Check these alongside `RaceGhosts` and the medal visibility flags. A failed cast in another mode is expected. Retain the native slots without assigning medals. A personal replay cannot by itself establish an official result.
- In Next, [DataFileMgr.Map_GetAuthorGhost](https://next.openplanet.dev/Game/CGameDataFileManagerScript) can return a script ghost for the loaded map. Read its `Nickname`, `Trigram` and `Result`. Recheck via **Read map again**. Inspect the existing recorder and race ghost lists separately. The diagnostic stream contains exposed fields, with no playable replay serialization.

### Position, inputs and contact

- In Turbo, compare [CTrackManiaPlayer](https://turbo.openplanet.dev/TrackMania/CTrackManiaPlayer) with [CTmRaceRulesPlayer](https://turbo.openplanet.dev/TrackMania/CTmRaceRulesPlayer). Keep each `Position` as the returned `vec3`. `SpawnLoc`, `AimDirection`, `Speed`, `DisplaySpeed` and the four speed displays have distinct meanings. Inspect co-op controller assignments, bonus timers, jump mode, gear, RPM, skids, water, air time and wheel counts.
- In Next, follow [CSmPlayer.ScriptAPI](https://next.openplanet.dev/ShootMania/CSmPlayer) to [CSmScriptPlayer](https://next.openplanet.dev/ShootMania/CSmScriptPlayer). Check `IsEntityStateAvailable` before entity-dependent reads. Try [CGameScriptVehicle](https://next.openplanet.dev/Game/CGameScriptVehicle) separately. Use [VehicleState::GetVis](https://openplanet.dev/docs/reference/vehiclestate) only to locate the given player's native `CSceneVehicleVis` through `GetApp().GameScene`. Never substitute the viewed car. Read [AsyncState](https://next.openplanet.dev/Scene/CSceneVehicleVisState) directly for `Position`, `WorldVel`, axes, pedals, wheel materials, slip, wear, icing, reactor, wetness and roof contact. Script and visual state can represent different instants.
- Use the coordinates exactly as exposed at each read. Keep block grid coordinates, spawn transforms and [landmark positions](https://next.openplanet.dev/ShootMania/CSmScriptMapLandmark) separate. Never project onto the track, interpolate between frames or compute a distance to a crash.
- Turbo exposes `DamageHullRatio`, `DamageWindowRatio` and [event Damages](https://turbo.openplanet.dev/TrackMania/CTmRaceRulesEvent). Its race event enum has no general collision entry. Check Next for [OnVehicleCollision and OnVehicleVsVehicleCollision](https://next.openplanet.dev/ShootMania/CSmArenaRulesEvent). Either can remain silent in an ordinary race. [Wreck](https://next.openplanet.dev/MetaNotPersistent/NSceneVehiclePhy_SStuntFigure) belongs to a stunt figure. [Scene counters](https://next.openplanet.dev/MetaNotPersistent/NHmsCollision_SMgr) and [moving item velocities](https://next.openplanet.dev/MetaNotPersistent/NSceneDyna_SItemState) do not identify a collision or a specific car. The probe emits no crash verdict.

### Event queues

In the Turbo Arcade recording with three finished attempts, both race rules paths reported empty queues in every one of the 12,143 local gameplay and result samples taken at render time. The [archived Arcade script](https://github.com/openplanet-nl/turbo-scripts/blob/8feeae6f8c1aabd32edfe790c1b67252526d1ad3/Scripts/Modes/TrackMania/TMC_LocalArcade.Script.txt#L595-L691) iterates `PendingEvents`, passes on waypoints and discards give-ups. The [score table](https://github.com/openplanet-nl/turbo-scripts/blob/8feeae6f8c1aabd32edfe790c1b67252526d1ad3/Scripts/Libs/Openplanet/TMConsole/Ingame/ScoresTable.Script.txt#L749-L833) handles `MenuNavigation` on a local page. The [results script](https://github.com/openplanet-nl/turbo-scripts/blob/8feeae6f8c1aabd32edfe790c1b67252526d1ad3/Scripts/Modes/TrackMania/TMC_LocalArcade.Script.txt#L1064-L1073) copies score table names into ghost nicknames. A name change can therefore be observable even when no `EntrySubmit` appears.

The [timing test](diagnostics.md#test-event-timing) uses [Meta::StartWithRunContext](https://openplanet.dev/docs/api/Meta/StartWithRunContext) with four [execution contexts](https://openplanet.dev/docs/api/Meta/RunContext) and the [SimulationStep callback](https://openplanet.dev/docs/reference/plugin-callbacks). `BeforeScripts` runs before ManiaScript, but the event may still be created and handled entirely inside a script pass. The published API gives no guarantee that any callback overlaps the populated queue on either game.

Read each available `PendingEvents` buffer without consuming, passing on or discarding entries. Preserve its order, indices and repeated observations over multiple frames. Copy the eligible values before returning from the callback. An event with the same code and payload can occur twice. An entry can also persist. Leave that distinction open.

| Where to read                                                                                                                                                                        | What to test                                                                                                                                                                                                                                                |
| ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Turbo [CTrackManiaRaceRules](https://turbo.openplanet.dev/TrackMania/CTrackManiaRaceRules) via `Network.TmRaceRules` and `PlaygroundScript`                                          | `StartLine`, `WayPoint`, `GiveUp`, `Respawn`, `Stunt`, `OnPlayerAdded` and `OnPlayerRemoved`. Check `IsEndLap` and `IsEndRace` on waypoint entries.                                                                                                         |
| Next [CSmArenaRulesMode](https://next.openplanet.dev/ShootMania/CSmArenaRulesMode) via `PlaygroundScript` and `Arena.Rules.RulesMode`                                                | Player addition, removal, respawn request, give-up flags, sector and waypoint triggers, items, collisions, hits, fall damage and stunt figures. Check the event's referenced player, object and landmark while still available.                             |
| [Turbo](https://turbo.openplanet.dev/Game/CGameManiaAppPlaygroundScriptEvent) and [Next](https://next.openplanet.dev/Game/CGameManiaAppPlaygroundScriptEvent) client playground apps | `PlaygroundScriptEventType` and local custom event names. In Next, read `Type` and `PlaygroundType` separately. Look for records, ghosts, waypoint times and special blocks including reactor, roulette, no grip, no brakes, cruise and vehicle transforms. |
| Both games' title apps, menu handlers, local page handlers and playground interface handlers                                                                                         | Verified local navigation, named local events, control focus and submission. A menu may use a different UI system.                                                                                                                                          |
| Next [UI manager](https://next.openplanet.dev/Game/CGamePlaygroundUIConfigEvent) and [local server plugin](https://next.openplanet.dev/Game/CGameServerPluginEvent)                  | Race module visibility and local custom events, map load and unload, match and round boundaries, end ranks and callback types. The local host may expose neither queue.                                                                                     |

The inventory includes documented enum labels for the selected event types. These are search aids. Record native codes, including unfamiliar codes on eligible race queues. Skip keyboard, chat, external messages, purchases and unrelated entries. For an identified game-owned local race event, include its original `PlaygroundScriptEventData`, `CustomEventData`, module data, action parameters, `ModeCallbackData` or typed command arguments where present. Verify the source and payload purpose before reading them. Keep arrays intact, including empty strings and duplicate entries. If the payload is unknown or mixes in private data, withhold the entire payload and report the omission separately. Preserve the original indices across skipped entries. Never send passwords, account identifiers, login names, credentials, private messages or unreviewed UI text.

## Exact-copy rule

**Every game value the probe sends must round-trip unchanged as the type exposed by Openplanet.** The accessible value is the boundary of this guarantee. The game or its public binding may already have formatted text, calculated statistics or interpolated a visual position. The probe cannot recover unavailable engine state.

| Reading                        | Required behavior                                                                                                                                                                                                                                                                                                                                                                                                                                                                         |
| ------------------------------ | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Source                         | Use the actual API member, declared type, object path and original array indices. Copy every successful read, including repeated values and aliases. Keep `Speed` and `DisplaySpeed` independently even if they disagree.                                                                                                                                                                                                                                                                 |
| Integers, flags, enums and IDs | Preserve width, signedness, zero, sentinel values, boolean state and underlying enum code. Carry the enum type separately. Keep [MwId.Value](https://openplanet.dev/docs/api/global/MwId) as the original unsigned value with the `MwId` type. Never resolve it to a name. A separately exposed `IdName` remains a separate reading.                                                                                                                                                      |
| Floats, vectors and matrices   | Require a bit-for-bit round trip at the binding's precision. Test negative zero, subnormal values and nonfinite patterns. Keep component order, including all 12 [iso4 components](https://openplanet.dev/docs/api/global/iso4). No normalization, rounding, unit changes or derived magnitudes.                                                                                                                                                                                          |
| Strings                        | Preserve empty values, original code units, whitespace, case, game formatting, embedded zeros and Unicode. Use explicit lengths. [wstring](https://openplanet.dev/docs/api/global/wstring) reports length differently across generations. [MemoryBuffer](https://openplanet.dev/docs/api/global/MemoryBuffer) documents a `string` writer. Verify an exact `wstring` path independently on both games before enabling wide text. Withhold any text that would require a lossy conversion. |
| Arrays and references          | Preserve native container type, length, order, repeats, null references and original indices. A referenced object supplies its own fields under that path. Never serialize pointers. Follow only listed links along finite paths. Stop cycles within the current path. Preserve separate routes to the same object.                                                                                                                                                                       |
| Unavailable readings           | Distinguish missing binding, failed cast, null link, unreadable value, unsupported representation, excluded scope, empty collection and dropped frame. Keep failure information outside game values. Never fill a field with a default or the previous reading.                                                                                                                                                                                                                           |

Three Next fields have opaque types in the reviewed references. Withhold `CSmPlayer.FocusableEntitySceneUId`, `CSmArenaClient.PredictionSmoothFromExtrapolationDuration` and `CGameCtnGhost.ModelIdentCollection_Text` until their representations are verified. Apply the same rule to any other type that fails a round-trip test. Compile against each game separately. A member that fails compilation stays in the test sheet with its status and stays out of that reader.

### Transport and timing

1. The development folder adds a read-only [Render callback](https://openplanet.dev/docs/reference/plugin-callbacks) and a `RenderMenu` start/stop control. Start disabled. Require a verified offline setup screen or confirmed local session before reading game values. Require a local terminal and reject internet multiplayer. Turbo excludes network races and recognizes the single-player and local multiplayer playgrounds, with the normal adapter’s driver checks for other playgrounds. Next requires `IsServerOrSolo`. A single flag cannot distinguish all local and network cases. Stop on loss of local context. Never broaden capture to an unknown menu.
2. Read live state and queues every rendered frame. Between renders, copy the extra local queue observations into a bounded buffer. A reserved field tag (`0xffff`) precedes a callback ID and its two original 64-bit clocks. ID zero restores the render clocks from the header. Discard staged data on loss of local eligibility, playground change or disconnect. Read setup, scores, ghosts and replay sources each frame while available in their local context. Copy large map arrays in bounded chunks on capture start, selection or load. Label each chunk with the actual read frame. Read event-linked landmarks immediately. Keep live gates, gauges and objects in the frame loop. Cancel pending map work when the map changes.
3. Put the game, API paths, typed descriptors, lengths, original indices and [Time::FrameCount](https://openplanet.dev/docs/api/Time/get_FrameCount) in framing separate from value bytes. This is the Openplanet frame count. Include [Time::Now](https://openplanet.dev/docs/api/Time/get_Now) as read, with no elapsed-time calculation. Keep health records separate. No tracker ID, normalized race time, inferred slot, deltas, estimated events or plugin-generated labels enter the readings.
4. Use a dedicated [nonblocking TCP socket](https://openplanet.dev/docs/api/Net/Socket) and length-delimited `MemoryBuffer` frames to the Bun receiver on Svetlana at `10.0.1.2:8765`. The [inspector](http://10.0.1.2:8766/) accepts LAN clients in `10.0.1.0/24`. The receiver can also [allow a single additional game sender](diagnostics.md#receiver-on-svetlana) for submissions. This avoids JSON numeric conversion and string formatting. Check readiness and write success. Keep at most 4 MiB in flight or queued. Drop entire unsent frames when full, report gaps separately and discard incomplete frames on disconnect. Close on a failed write. Never block gameplay, retry, redirect, forward credentials or send through the production webhook queue. Stop clears transient buffers. The receiver writes validated packets to a session file before dropping older frames from the live preview.
5. The inspector can show enum labels and counts beside a raw view. Read the original bytes from the live buffer or a saved recording. The exported API sheet contains definitions only. It never contains captured names or race data.

### Implemented limits

Each game uses its own generated readers. Three opaque Next fields produce status records. The source catalog and receiver share an inventory identifier. The receiver rejects mismatched live senders. For older saved recordings the decoder reconstructs and checks the original inventory before reading any samples. A separate connection header supplies native numeric codes for selected enum labels. Mode 4 identifies local result frames. The seek index stores availability flags for navigation without copying names into the index.

The probe processes at most 1,800 object visits per callback and follows paths to depth 16. It reads four elements per rendered frame from each large geometry, landmark and campaign array. Ordinary object lists are limited to 512 entries, or 128 for control children and scene item states. Value arrays over 16,384 elements produce a status instead of a partial value. Repeated readings are separate records. The inspector samples the display independently of reception. The live Events view is a recent index. In recorded sessions, Events shows the selected frame. The complete binary stream is stored independently of the live view.

## Complete class list

The [field inventory](race-diagnostics-apis.html) contains every selected member and its declared type. Each object link shows its declared target type and the class to try after a cast. `[]` means each original array slot. Routes are relative to the named owner. Begin at [GetApp()](https://openplanet.dev/docs/api/global/GetApp) and cast the application to `CTrackMania`. The only helper used to locate a vehicle is the Next `VehicleState::GetVis(sceneVis, player)` call.

### Drivers and vehicles

- **Turbo only** · `CTrackManiaPlayer`, `CTmRaceRulesPlayer`, `CGameMobil`, `CSceneMobil`
- **Next only** · `CSmScriptPlayer`, `CSceneVehicleVisState`, `CSceneVehicleVis`, `CSmPlayer`, `CGameScriptVehicle`, `NSceneVehiclePhy_SStuntStatus`, `NSceneVehiclePhy_SStuntFigure`

### Pending events

- **Both games** · `CGameManiaAppPlaygroundScriptEvent`, `CGameManialinkScriptEvent`, `CGameManiaAppScriptEvent`
- **Turbo only** · `CTmRaceRulesEvent`
- **Next only** · `CSmArenaRulesEvent`, `CGamePlaygroundUIConfigEvent`, `CGameServerPluginEvent`, `CGameScriptEntity`

### Offline setup and roster

- **Both games** · `CGameManialinkFrame`, `CGamePlayerInfo`, `CGameCtnMenusManiaPlanet`, `CGameMenu`, `CGameMenuFrame`, `CGameManiaAppTitle`, `CGameUILayer`, `CGameManialinkPage`, `CGameManialinkScriptHandler`, `CGameManialinkEntry`, `CControlEntry`, `CGameManialinkLabel`, `CControlLabel`, `CGameTeamProfile`
- **Turbo only** · `CTrackManiaRaceMultiLocal`, `CTrackManiaPlayerInfo`, `CTrackManiaMenus`

### Sessions and rules

- **Both games** · `CTrackMania`, `CGamePlayground`, `CTrackManiaNetwork`, `CGamePlaygroundScript`, `CPlugFileTextScript`, `CGamePlaygroundClientScriptAPI`, `CTrackManiaMatchSettings`, `CTrackManiaNetworkServerInfo`, `CGameAnalyzer`, `CMwStatsValue`
- **Turbo only** · `CTrackManiaRaceRules`, `CTrackManiaRace`
- **Next only** · `CSmArenaRulesMode`, `CSmArenaRules`, `CSmArenaClient`, `CGameServerPlugin`, `NGameLoadProgress_SMgr`

### Clocks, screens and cameras

- **Both games** · `CGameTerminal`, `CGameScriptHandlerPlaygroundInterface`, `CGameManiaAppPlayground`, `CGamePlaygroundUIConfig`, `CGameCtnMediaClipPlayer`, `CGameCtnMediaClip`
- **Turbo only** · `CGameHud3d`, `CTrackManiaRaceInterface`, `CGamePlaygroundUIConfigMgr`, `CGamePlayerCameraSet`, `CGameControlCameraMaster`, `CGameControlCamera`, `CGameCamera`, `CSceneCamera`
- **Next only** · `CGamePlaygroundUIConfigMgrScript`, `ISceneVis`

### Results and ghosts

- **Both games** · `CTmRaceResultNod`, `CGamePlaygroundControlScores`, `CGameCtnGhost`, `CGameCtnReplayRecord`, `CGameCtnMediaTrack`
- **Turbo only** · `CGameOfficialRecord`, `CTrackManiaScore`, `CTmRaceRulesScore`, `CTrackManiaControlPlayerInfoCard`, `CTrackManiaControlRaceScoreCard`, `CGameHighScore`, `CTrackManiaRace1PGhosts`, `CGameCtnGhostInfo`, `CGameCtnMediaBlockGhost`
- **Next only** · `CSmArenaScore`, `CGameGhostScript`, `CGameDataFileManagerScript`, `CGameCtnMediaBlockGhostTM`

### Map and campaign

- **Both games** · `CGameCtnChallenge`, `CGameCtnChallengeInfo`, `CGameCtnChallengeParameters`, `CGameCtnCampaign`, `CGameCtnChallengeGroup`, `CGameCtnCollection`, `CGameCtnDecoration`, `CGameCtnDecorationMood`

### Track geometry and landmarks

- **Both games** · `CGameCtnBlock`, `CGameCtnBlockInfo`, `CGameCtnBlockUnit`, `CGameCtnAnchoredObject`, `CGameItemModel`, `CGameWaypointSpecialProperty`, `CSceneVehicleCarMarksSamples`
- **Turbo only** · `CGameCtnChallengeTrafficElemDesc`
- **Next only** · `CSmScriptMapLandmark`, `CGameScriptMapWaypoint`, `CGameScriptMapSpawn`, `CGameScriptMapObjectAnchor`, `CGameScriptMapVehicleAnchor`, `CGameScriptMapSector`, `CSmScriptMapBase`, `CSmScriptMapGate`, `CSmScriptMapGauge`, `CSmObject`

### Scene physics

- **Next only** · `NHmsCollision_SMgr`, `NSceneDyna_SItemState`, `NSceneDyna_SKinematicSharedSignal`, `NPlugDyna_SKinematicConstraint`

### Object access

- **Both games** · `CGameCtnApp`, `CGamePlayer`, `CGameCtnPlayground`, `CGamePlaygroundInterface`, `CControlContainer`, `CGameCtnMediaClipGroup`
- **Turbo only** · `CGamePodium`
- **Next only** · `CSmArena`, `CSmArenaPhysics`, `IScenePhy`, `NSceneDyna_SMgr`, `NSceneDyna_SItemArrayDyn`

The additional Next calls are [GetValueType()](https://next.openplanet.dev/Game/CGameManialinkEntry), [GetSpectatorCameraType() and GetSpectatorTargetType()](https://next.openplanet.dev/Game/CGamePlaygroundClientScriptAPI), [CanRespawnPlayer(CSmScriptPlayer@ Player)](https://next.openplanet.dev/ShootMania/CSmArenaRulesMode), [GetMapGroupCount()](https://next.openplanet.dev/Game/CGameCtnCampaign) and [IsGhostBlock()](https://next.openplanet.dev/Game/CGameCtnBlock). First verify that each query is read-only and safe in its context. Preserve the native return value and the argument's source path. Avoid gameplay commands, setters and general object dumps.

## Test plan for the real games

Record the game build, mode and test action in the sheet. Mark each entry as observed, available but silent, unavailable, excluded, unsupported or untested. Retain silent candidates until the relevant exercise has run.

| Exercise                                                                                                                                                                              | Evidence to check                                                                                                                                                                                              |
| ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Submit, cancel and repeat a test name. Try spaces, formatting codes, a non-ASCII name and two identical names. Switch hot-seat turns and split-screen slots where available.          | Check the control, native event and eventual roster independently. Compare the returned text byte for byte. Record when a field disappears.                                                                    |
| Idle, coast, steer, brake hard, jump, land, scrape a wall, hit it head on, flip, respawn twice and restart.                                                                           | Compare native event codes, damage, velocities, contacts, stunt fields and car positions in the inspector. Check which sources also fire on a clean landing or reset.                                          |
| Drive multiple cars across one checkpoint. Try multi-lap, alternate routes, special blocks, Turbo bonuses and co-op. Pause, spectate locally, finish, replay and switch maps.         | Confirm paths and original indices survive identical names, simultaneous events and repeated array entries. Separate visual, ghost and controlled player readings. Verify that stale state never carries over. |
| Run the same exercises at different frame rates. Load a large map, stall the listener, cut a frame in half and disconnect.                                                            | Check timing, frame cost, bounded memory, visible gaps and unaffected normal webhooks. Verify diagnostics with an empty normal URL and verify silence after leaving local play.                                |
| Feed known native test values through each game's writer and receiver. Include signed limits, large unsigned values, float edge cases, repeated arrays, empty buffers and null links. | Compare type, length, order and bits. A failing type produces only a status. An unchanged field appears again on the next read.                                                                                |
| Stage development files, then build both production archives.                                                                                                                         | Verify exact paths and contents before upload. Load the release without the inspector and check that it has no capture controls or local connection.                                                           |

## Release boundary and evaluation

`bun dev/inspect.ts` runs the receiver on Svetlana. The [PowerShell diagnostics target](diagnostics.md) packages both checked-in game readers on the gaming PC. `bun dev/build.mjs` stages a clean unpacked plugin under `dist/dev/tm-webhooks-dev/` from the manifest, `src/` and the separate `dev/probe/` tree. [Openplanet loads the folder as one module](https://openplanet.dev/docs/tutorials/writing-plugins). Disable the installed release before loading this copy in Developer mode. Preserve [Main.as](../src/Main.as), its dependency checks and its single update loop. The probe reads the game directly. The existing adapters, [RoundTracker](../src/services/RoundTracker.as) and [WebhookDelivery](../src/services/WebhookDelivery.as) continue to handle the normal webhooks independently. Existing Next dependencies retain their normal roles. The diagnostic stream excludes MLFeed calculations, MLHook interpretations and helper-derived vehicle metrics.

The [shell](../scripts/build-op.sh) and [PowerShell](../scripts/build-op.ps1) production targets include only `info.toml` and `src/`. A runtime switch inside `src/` would ship the diagnostic source. Keep the entire reader, controls, field list and sender outside that tree. The [publish workflow](../.github/workflows/publish.yml) runs an [archive check](../scripts/check-release.py) to compare the final archive's allowed members and bytes against release inputs, reject probe symbols and refuse unexpected files before upload. The seven webhook events and schema 1.1.0 in [OpenAPI](../openapi.yaml) and the [webhook contract](webhook-contract.md) remain unchanged.

In a temporary copy, placing dummy AngelScript files in both `dev/probe/` and the development staging folder left all 11 files in the Bash package identical to the baseline. All 12 normal webhook fixtures passed. PowerShell 7 on Linux produced matching development archives for the Turbo and Next installation paths. Both production builds passed the archive check. Simulated game readings survived a byte-for-byte round trip through the LAN receiver. Live availability still needs testing in both games.

### Original scale estimate

Allow **+1,680 / -0 LOC** of handwritten logic. Allocate 290 for Turbo object access, 350 for Next, 220 for local capture and scope checks, 270 for typed writers and verification, 180 for bounded streaming and 370 for staging, field reader generation and the terminal inspector. These estimates use the existing [Turbo](../src/adapters/TurboGameAdapter.as) and [Next](../src/adapters/NextGameAdapter.as) adapters and delivery service as comparisons. Assume the staging script generates member reads from the explicit inventory and a single in-memory inspector. Exclude generated code, data declarations, tests, configuration and documentation. The total of 1,680 exceeds 1,000 and gives Scale `10+`.

### Original complexity estimate

Use the highest supported area from [COCOMO II, Table 19](https://www.rose-hulman.edu/class/csse/csse372/201310/Homework/CII_modelman2000.pdf#page=31) under the konsept scoring convention.

| Area            | Class    | Evidence                                                                                                   |
| --------------- | -------- | ---------------------------------------------------------------------------------------------------------- |
| Control         | High     | Queue control and frame deadlines determine which complete frames survive overload.                        |
| Computation     | Very Low | Length checks, indices and simple predicates suffice. The probe performs no vehicle calculations.          |
| Device I/O      | Nominal  | A single nonblocking client checks readiness, write results and disconnection.                             |
| Data management | High     | Complex restructuring of typed, nested containers into framed records must preserve every value and index. |
| Interface       | Nominal  | Standard menu controls and a terminal display use existing widgets.                                        |

Queue control and typed framing set the High rating, mapped to 7. Assume a bounded iterative walk of the selected object paths and a single frame loop without recursion or worker synchronization.
