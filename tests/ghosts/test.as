void yield() {}
string tostring(uint i) { return "" + i; }

namespace RunGhost {
    void Drive(const string &in login, uint first)
    {
        CapturedEvent event;
        PlayerObservation state;
        event.entry.player.login = state.player.login = login;
        state.racer.CurRace.Checkpoints[0] = first;
        OnFinish(event, state, "track");
    }

    void VerifyEviction()
    {
        enabled = true;
        indexPath = "game/MapsGhosts/";
        string index = indexPath + "FileList.Gbx";
        IO::files[index] = load("before");
        Poll();
        CapturedEvent event;
        event.entry.attemptId = "first";
        OnFinish(event, PlayerObservation(), "track");
        Time::Now += 60000;
        event.entry.attemptId = "second";
        OnFinish(event, PlayerObservation(), "track");
        Time::Now += LifetimeMs - 60200;
        IO::files[index] = load("after");
        IO::files[indexPath + "1.Ghost.Gbx"] = load("ghost");
        Poll();
        Time::Now += 500;
        Poll();
        check(pending.Length == 1 && processed == load("after"), "expired during index stabilization");
        check(!IO::FileExists("storage/Ghosts/second-finish.Ghost.Gbx"), "tie survives expiry");

        Stop();
        Configure(true);
        OnFinish(event, PlayerObservation(), "track");
        for (uint i = 1; i < MaxPending; i++) {
            OnFinish(event, PlayerObservation(), "other" + i);
        }
        event.entry.attemptId = "third";
        OnFinish(event, PlayerObservation(), "track");
        check(pending.Length == MaxPending && pending[0].map != "track", "oldest finish evicted");
        check(FindFinish(ReadResult(load("ghost"), false), Time::Now) is null, "tie survives capacity eviction");
        Stop();
    }

    void VerifyLateTie(bool expire)
    {
        enabled = true;
        indexPath = "game/MapsGhosts/";
        string index = indexPath + "FileList.Gbx";
        IO::files[index] = load("before");
        Poll();
        CapturedEvent event;
        event.entry.attemptId = "old";
        OnFinish(event, PlayerObservation(), "track");
        if (expire) {
            Time::Now += LifetimeMs + 1;
            Poll();
        } else {
            for (uint i = 0; i < MaxPending; i++) {
                OnFinish(event, PlayerObservation(), "other" + i);
            }
        }
        auto result = ReadResult(load("ghost"), false);
        check(FindFinish(result, Time::Now) is null, "first run left queue before second finish");
        event.entry.attemptId = expire ? "after-expiry" : "after-capacity";
        OnFinish(event, PlayerObservation(), "track");
        IO::files[index] = load("after");
        IO::files[indexPath + "1.Ghost.Gbx"] = load("ghost");
        Poll();
        Time::Now += 500;
        Poll();
        check(processed == load("after"), "processed delayed leaderboard update");
        check(!IO::FileExists("storage/Ghosts/" + event.entry.attemptId + "-finish.Ghost.Gbx"),
            "late ghost with identical newer finish");
        check(FindFinish(ReadResult(load("replay"), true), Time::Now) is null, "late replay tie");

        PlayerObservation different;
        different.racer.CurRace.Checkpoints[0]++;
        OnFinish(event, different, "track");
        result.splits[0]++;
        check(FindFinish(result, Time::Now) !is null, "same time with a different split remains eligible");
        Stop();
    }

    void VerifyHistoryLifetime()
    {
        Configure(true);
        OnFinish(CapturedEvent(), PlayerObservation(), "before");
        Setting_GhostToken = "changed";
        OnFinish(CapturedEvent(), PlayerObservation(), "track");
        check(pending.Length == 1, "transition finish cannot be delivered to a different receiver");
        Configure(true);
        check(pending.Length == 0, "delivery change discards pending work");
        OnFinish(CapturedEvent(), PlayerObservation(), "track");
        check(FindFinish(pending[0], Time::Now) is null, "finish during delivery change preserves tie history");
        OnFinish(CapturedEvent(), PlayerObservation(), "before");
        check(FindFinish(pending[1], Time::Now) is null, "finish before delivery change preserves tie history");
        Stop();
        Configure(true);
        OnFinish(CapturedEvent(), PlayerObservation(), "track");
        check(FindFinish(pending[0], Time::Now) !is null, "new capture starts with empty history");
        string original = Setting_GhostToken;
        Setting_GhostToken = "temporary";
        CapturedEvent other;
        other.entry.attemptId = "other";
        other.eventId = "other-finish";
        OnFinish(other, PlayerObservation(), "track");
        Setting_GhostToken = original;
        check(Active() && pending.Length == 1, "setting reverted without a poll");
        check(FindFinish(ReadResult(load("ghost"), false), Time::Now) is null,
            "unqueued tie disqualifies the earlier pending finish");
        Stop();
    }

    void VerifyManualReplay()
    {
        Setting_GhostUrl = "https://receiver.invalid";
        Setting_ManualReplays = true;
        SyncSettings();
        IO::paths = {"old.Replay.Gbx"};
        PollReplays("game/");
        OnFinish(CapturedEvent(), PlayerObservation(), "track");
        string path = "game/Replays/Replays/new.Replay.Gbx";
        IO::paths.InsertLast("missing.Replay.Gbx");
        IO::paths.InsertLast(path);
        string bytes = load("replay");
        IO::files[path] = bytes.SubStr(0, 50);
        for (uint i = 0; i < 8; i++) {
            if (i == 4) {
                check(replayPaths.Length == 2, "retry partial replay, ignore existing replay");
                IO::files[path] = bytes;
            }
            PollReplays("game/");
            Time::Now += 500;
        }
        check(string(IO::files["storage/Ghosts/attempt-finish.Replay.Gbx"]) == bytes, "completed manual save");
        Deliver();
        auto request = uploads[0].request;
        Setting_ArchiveGhosts = false;
        SyncSettings();
        Setting_ArchiveGhosts = true;
        SyncSettings();
        check(request.cancelled && uploads.Length == 0 && pending.Length == 0, "settings cancel in-flight work");
        Stop();
    }

    void VerifyArchive()
    {
        enabled = true;
        destination = Setting_GhostUrl = "https://receiver.invalid";
        indexPath = "game/MapsGhosts/";
        string index = indexPath + "FileList.Gbx";
        string file = indexPath + "1.Ghost.Gbx";
        IO::files[index] = load("before");
        Poll();
        CapturedEvent first;
        OnFinish(first, PlayerObservation(), "track");
        first.entry.player.playerId = "new-player";
        first.entry.attemptId = "new-attempt";
        IO::files[index] = load("after");
        IO::files[file] = load("stale");
        Poll();
        Poll();
        check(uploads.Length == 0, "ignore stale file with correct size");
        IO::files[file] = load("ghost");
        Poll();
        check(uploads.Length == 1, "retry replacement without index change");
        check(string(IO::files["storage/Ghosts/attempt-finish.Ghost.Gbx"]) == load("ghost"), "exact archive");

        for (uint i = 1; i <= 2; i++) {
            CapturedEvent event;
            event.eventId += i;
            Archive(Finish(event, "track"), load("ghost"), false);
        }
        for (uint i = 0; i < 3; i++) {
            Deliver();
            check(uploads[i].request !is null, "earlier timeouts must not starve later files");
            if (i == 0) {
                check(string(Json::sent["sessionId"]) == "session" && string(Json::sent["roundId"]) == "round" &&
                    string(Json::sent["attemptId"]) == "attempt" && string(Json::sent["playerId"]) == "owner" &&
                    string(Json::sent["finishEventId"]) == "finish", "upload keeps the frozen finish identity");
            }
            Time::Now += 30000;
        }
        uploads[2].request.done = true;
        Deliver();
        check(uploads.Length == 2 && uploads[0].request !is null, "acknowledge and retry oldest");
        Stop();
    }

    void Verify()
    {
        Reader decoder;
        string expanded = decoder.Unpack(load("long"), 0x03092000);
        check(expanded.Length == 2052 && expanded.SubStr(2049) == "abc", "long LZO match");
        auto old = ReadIndex(load("before"));
        auto current = ReadIndex(load("after"));
        check(old.Length == 1 && current.Length == 2, "ignore non-Arcade and unsafe filenames");
        check(current[0].file == old[0].file && !Known(old, current[0]), "replacement in first slot");
        check(Known(old, current[1]), "ignore promoted or demoted existing times");
        check(current[0].size == uint(load("ghost").Length), "GBX index byte count");

        auto result = ReadResult(load("ghost"), false);
        check(result !is null && result.map == current[0].map && result.time == current[0].time, "index match");
        Configure(true);
        Drive("guest", 12345);
        Drive("driver", 12345);
        Drive("driver", 12346);
        check(FindFinish(result, Time::Now) is pending[1], "earlier attempt, split screen and repeated times");
        check(FindFinish(ReadResult(load("replay"), true), Time::Now) is pending[1], "manual replay");
        result.respawns = 0;
        check(FindFinish(result, Time::Now) is null, "respawn mismatch");
        result.respawns = 1;
        result.map = "another";
        check(FindFinish(result, Time::Now) is null, "map mismatch");
        result.map = "track";
        Drive("driver", 12345);
        check(FindFinish(result, Time::Now) is null, "ambiguous run");
        Stop();
        check(ReadResult(load("multi"), true) is null, "multi-ghost replay");
        check(ReadResult(load("ghost"), true) is null, "wrong container");
        check(ReadResult(load("partial"), false) is null, "incomplete save");
        check(ReadIndex(load("bad")) is null, "invalid LZO reference");
    }
}

void test()
{
    RunGhost::Verify();
    RunGhost::VerifyEviction();
    RunGhost::VerifyLateTie(true);
    RunGhost::VerifyLateTie(false);
    RunGhost::VerifyHistoryLifetime();
    RunGhost::VerifyArchive();
    RunGhost::VerifyManualReplay();
}
