# Ghosts and replays in Trackmania Turbo

**To keep a specific finish, press R and save a replay before you retry.**
Turbo can save an Arcade record automatically, but many finishes have no ghost file.

|                                   | Ghost (`.Ghost.Gbx`)                                           | Replay (`.Replay.Gbx`)                                               |
| --------------------------------- | -------------------------------------------------------------- | -------------------------------------------------------------------- |
| Contents                          | One recorded run you can race against on the map               | A playback container that can include the map and one or more ghosts |
| How it appears                    | Turbo updates the Arcade leaderboard for a qualifying best run | You press **R** and save the replay under a new filename             |
| Location under `TrackmaniaTurbo/` | `<profile>/MapsGhosts/<number>.Ghost.Gbx`                      | `Replays/Replays/<name>.Replay.Gbx`                                  |

## Keep a run with TM Webhooks

1. **Before racing**, set the [base URL](webhook-contract.md#transport) and enable **Ghosts → Archive finished runs**.
2. **For manual saves**, also enable **Include manually saved replays** before racing. Save a replay with exactly one ghost. The plugin skips overwritten filenames and multi-ghost replays.
3. **After finishing**, keep the plugin running through results. Look for `[ghost] Archived` in the Openplanet log.

The plugin copies the entire GBX v6 file to Openplanet storage under
`Ghosts/<attemptId>-<finishEventId>` with the original suffix.
[Uploads](webhook-contract.md#file-request) are off by default.

## Why the newest ghost can be the wrong one

Suppose you finish three runs in **24 s → 21 s → 23 s**. If Turbo saves the
21 s record after the third finish, the file belongs to the **second** attempt.
Turbo can also renumber older ghosts during the same update.

- **Find new records.** The plugin reads `MapsGhosts/FileList.Gbx` for a single profile. It ignores map and time pairs already in the index, even if the slot number changes.
- **Match the run.** For either file type, the map UID, profile login, exact milliseconds, respawn count and every checkpoint time must match one of the last 128 captured finishes within 15 minutes.
- **Skip uncertain matches.** Identical finishes remain ambiguous after queue eviction or delivery settings changes. The plugin keeps their fingerprints until capture stops or the plugin unloads.
