# Run files

A **ghost** records one run you can race against. A **replay** is a playback
file that can contain the map and one or more ghosts. TM Webhooks sends the
original game file intact, including the ghost inside a replay.

## Which file gets sent?

| Game and finish                      | File sent     | Why                                                                                        |
| ------------------------------------ | ------------- | ------------------------------------------------------------------------------------------ |
| Turbo Arcade, qualifying best run    | `.Ghost.Gbx`  | Turbo writes a standalone ghost when it saves the leaderboard record.                      |
| Turbo, manual replay capture enabled | `.Replay.Gbx` | Saving with **R** preserves the run in a replay, even if it missed the Arcade leaderboard. |
| Next, controlled local player        | `.Replay.Gbx` | The plugin asks Next to save the verified player ghost and map together as a replay.       |

**Turbo can send both files for one finish.** Each goes to [`/ghost`](webhook-contract.md#run-files)
in its own request with the same `finishEventId` and a different `format`.
The plugin sends the `finish` event even when no file is available.

## Capture and upload

Before racing, set [Webhook → Base URL](webhook-contract.md#transport) and
enable **Ghosts → Archive finished runs**. To send files, also enable
**Upload archived files**. All three switches default to off.

| Setting                                    | What enabling it does                                                                                           |
| ------------------------------------------ | --------------------------------------------------------------------------------------------------------------- |
| **Archive finished runs**                  | Copies matched files to Openplanet storage under `Ghosts/<attemptId>-<finishEventId>` with the original suffix. |
| **Include manually saved replays** (Turbo) | Also checks new replay filenames for a single matching ghost.                                                   |
| **Upload archived files**                  | Sends newly archived files over HTTPS. Leave it off to keep files local.                                        |

### Turbo

To keep a specific finish, enable manual replays before racing, then press
**R** and save under a new name before retrying. Keep the plugin running
through results and look for `[ghost] Archived` in the Openplanet log.

| Under `TrackmaniaTurbo/` | What the plugin checks                                                    |
| ------------------------ | ------------------------------------------------------------------------- |
| `<profile>/MapsGhosts/`  | New Arcade map and time pairs in one profile's `FileList.Gbx`.            |
| `Replays/Replays/`       | New single-ghost replays. Overwrites and multi-ghost replays are skipped. |

For either GBX v6 format, the map, login, exact finish time, respawns and
every split must match one of the last 128 captured finishes within 15 minutes.
The plugin remembers identical finishes until capture stops, even after they leave the queue.

**Why timestamps can mislead.** After **24 s → 21 s → 23 s**, Turbo can save
the second run last and renumber older ghosts. The plugin skips uncertain matches.

### Next

With replay permissions, the plugin checks the player, map, finish time,
respawns and splits, then waits up to 60 seconds for the save. Uploading
leaves both the game copy in `Replays/TMWebhooks/` and the plugin archive on disk.
