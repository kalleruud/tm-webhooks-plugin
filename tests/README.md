# Tests

- `bun tests/run.mjs [filter]` plays [scenarios](#scenarios) through all of `src/`.
- `node --test tests/diagnostics.mjs` tests the recorder, receiver and build scripts.

Scenarios need Linux, Bun, `g++` and `angelscript-dev` (Debian or Ubuntu).
Set `CXXFLAGS` and `LDFLAGS` if the library is somewhere else.

Both games play at the same time. Each scenario is a process, and each game runs
as many at once as there are CPU cores. Results are printed as soon as they are
ready, so the order varies. `#2` is the second of the `cases`. A failure shows its file and
reason, and the summary at the end lists all failures again. `SHOW=1` also prints
each payload and the plugin lines that no scenario reached.

## Scenarios

A scenario describes a race as the game would show it and lists everything that
the plugin must send, save or warn about. Nothing else may come out.

- `scenarios/*.yaml` runs in both games. Start here.
- `scenarios/turbo/` and `scenarios/next/` hold what only one game can do.

[This short scenario](scenarios/laps-without-checkpoints.yaml) shows the format.

| Key     | Meaning                                                                                                                                                              |
| ------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `cars`  | Number of drivers, one by default                                                                                                                                    |
| `call`  | Commands from `fakes/`, such as `Checkpoint(0, 8990)` for the first car. `Track(laps, checkpoints)` sets up the map, which has neither by default. Runs before `set` |
| `set`   | Game fields, settings and `Net::status`. A value with `::` is an enum and `null` clears an object                                                                    |
| `files` | Ghosts, replays and indexes from `gbx.mjs`. Each name is a variable for `call`                                                                                       |
| `steps` | One game frame each, `at` a time in ms. Times in `call` count from the start of the race. `repeat` and `every` replay a list of them                                 |
| `start` | `start: 1000` runs `Countdown()` at 900 and `Go()` at 1000. It expects a `round_start` unless it has its own `emits`                                                 |
| `emits` | What comes out in that frame, in order                                                                                                                               |
| `cases` | Runs the scenario once per entry, with its own `call`, `set` and `files`. An event type adds expected fields to **every** such event                                 |

The receiver is `https://receiver.test/api`. After the last step the plugin gets
another minute, in which nothing else may come out.

An expected event needs only the fields that the scenario is about:

- `without: [vehicle]` says that a field must be missing.
- `$name` stands for a generated ID. The same name is the same ID and
  another name is another ID.
- `retry: true` marks a payload that was sent before.
- `url` and `token` check the request and `file` checks the bytes of an
  `archive` or `upload`. A warning is its tag, such as `'[http]'`, and
  `cancel` is a request that the plugin stopped.

## Shared checks

Every payload must match [`openapi.yaml`](../openapi.yaml) without unknown
fields. Sequence, IDs, rounds, owners, progress and clocks must fit together, as
`contract.mjs` describes.

Each run also checks the examples in [the contract](../docs/webhook-contract.md)
and the value fields in the fakes against [`dev/api`](../dev/api). It cannot check
MLFeed, VehicleState and the `uncatalogued` fields in `run.mjs`.

When a recording contradicts a fake, correct the fake and add a scenario.
