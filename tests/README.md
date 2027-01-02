# Tests

| File                                | What it checks                                                      |
| ----------------------------------- | ------------------------------------------------------------------- |
| `bun tests/run.mjs [filter]`        | The plugin: plays each [scenario](#scenarios) through all of `src/` |
| `node --test tests/diagnostics.mjs` | The development tools: recorder, receiver and build scripts         |

Scenarios need Linux, Bun, `g++` and `angelscript-dev` (Debian or Ubuntu).
Set `CXXFLAGS` and `LDFLAGS` if the library is somewhere else. `SHOW=1` also
prints each payload and the plugin lines that no scenario reached.

## Scenarios

A scenario describes a race as the game would show it and lists everything that
the plugin must send, save or warn about. Nothing else may come out.

- `scenarios/*.yaml` runs in both games. Start here.
- `scenarios/turbo/` and `scenarios/next/` hold what only one game can do.

```yaml
# One sentence about what matters here.
call: Campaign(); Track(0, 1)
steps:
  - start: 1000
  - at: 9000
    call: Finish(0, 7990)
    emits:
      - type: finish
        durationMs: 7990
        checkpoint.checkpointIndex: 1
```

| Key     | Meaning                                                                                                                              |
| ------- | ------------------------------------------------------------------------------------------------------------------------------------ |
| `cars`  | Number of drivers, one by default                                                                                                    |
| `call`  | Commands from `fakes/`, such as `Checkpoint(0, 8990)` for the first car. Runs before `set`                                           |
| `set`   | Game fields, settings and `Net::status`. A value with `::` is an enum and `null` clears an object                                    |
| `files` | Ghosts, replays and indexes from `gbx.mjs`. Each name is a variable for `call`                                                       |
| `steps` | One game frame each, `at` a time in ms. Times in `call` count from the start of the race. `repeat` and `every` replay a list of them |
| `start` | `start: 1000` runs `Countdown()` at 900 and `Go()` at 1000. It expects a `round_start` unless it has its own `emits`                 |
| `emits` | What comes out in that frame, in order                                                                                               |
| `cases` | Runs the scenario once per entry, with its own `call`, `set` and `files`. An event type adds expected fields to **every** such event |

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

## What every scenario checks

You do not have to write these down:

1. Each payload matches [`openapi.yaml`](../openapi.yaml) and has no unknown fields.
2. Events fit together: sequence, IDs, rounds, owners, progress and clocks.
   These rules are in `contract.mjs`.
3. The examples in [the contract](../docs/webhook-contract.md) are valid.
4. Value fields in the fakes exist in [`dev/api`](../dev/api). MLFeed,
   VehicleState and the `uncatalogued` fields in `run.mjs` are not listed there,
   so check those by hand.

The fakes show what the games are known to do. When a recording proves one
wrong, correct the fake and add the scenario that shows the bug.
