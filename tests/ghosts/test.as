void yield() {}

namespace RunGhost {
    void Drive(const string &in login, uint first)
    {
        auto event = FinishEvent();
        auto state = DriverState();
        event.entry.player.login = state.player.login = login;
        cast<CTrackManiaPlayer>(state.attempt.Driver()).CurRace.Checkpoints[0] = first;
        OnFinish(event, state, "track");
    }

    enum Eviction { DuringUpdate, BeforeFinish, FullQueue, AlreadyEvicted }

    void VerifyLateTie(Eviction when)
    {
        Configure(true);
        indexPath = "game/MapsGhosts/";
        string index = indexPath + "FileList.Gbx";
        IO::files[index] = load("before");
        Poll();
        auto event = FinishEvent();
        event.entry.attemptId = "old";
        OnFinish(event, DriverState(), "track");
        if (when == DuringUpdate) {
            Time::Now += LifetimeMs - 200;
        } else if (when == BeforeFinish) {
            Time::Now += LifetimeMs + 1;
            Poll();
        } else {
            uint count = when == FullQueue ? MaxPending - 1 : MaxPending;
            for (uint i = 0; i < count; i++) OnFinish(event, DriverState(), "other" + i);
        }
        auto result = ReadResult(load("ghost"), false);
        bool alreadyGone = when == BeforeFinish || when == AlreadyEvicted;
        check((FindFinish(result, Time::Now) is null) == alreadyGone, "first run before second finish");
        event.entry.attemptId = "new";
        OnFinish(event, DriverState(), "track");
        IO::files[index] = load("after");
        IO::files[indexPath + "1.Ghost.Gbx"] = load("ghost");
        Poll();
        Time::Now += 500;
        Poll();
        if (when == FullQueue || when == AlreadyEvicted)
            check(pending.Length == MaxPending && pending[0].map != "track", "oldest finish evicted");
        else check(pending.Length == 1, "oldest finish expired");
        check(processed == load("after"), "processed delayed leaderboard update");
        check(!IO::FileExists("storage/Ghosts/new-finish.Ghost.Gbx"), "late ghost tie");
        check(FindFinish(ReadResult(load("replay"), true), Time::Now) is null, "late replay tie");

        Drive("driver", 12346);
        result.splits[0]++;
        check(FindFinish(result, Time::Now) !is null, "same time with a different split remains eligible");
        Stop();
    }

    void VerifyHistoryLifetime()
    {
        Configure(true);
        OnFinish(FinishEvent(), DriverState(), "before");
        Setting_AuthenticationToken = "changed";
        OnFinish(FinishEvent(), DriverState(), "track");
        check(pending.Length == 1, "transition finish cannot be delivered to a different receiver");
        Configure(true);
        check(pending.Length == 0, "delivery change discards pending work");
        OnFinish(FinishEvent(), DriverState(), "track");
        check(FindFinish(pending[0], Time::Now) is null, "finish during delivery change preserves tie history");
        OnFinish(FinishEvent(), DriverState(), "before");
        check(FindFinish(pending[1], Time::Now) is null, "finish before delivery change preserves tie history");
        Stop();
        Configure(true);
        OnFinish(FinishEvent(), DriverState(), "track");
        check(FindFinish(pending[0], Time::Now) !is null, "new capture starts with empty history");
        Setting_AuthenticationToken = "temporary";
        Drive("driver", 12345);
        Setting_AuthenticationToken = "changed";
        check(Active() && pending.Length == 1, "setting reverted without a poll");
        check(FindFinish(pending[0], Time::Now) is null, "unqueued tie disqualifies the earlier pending finish");
        Stop();
    }

    void VerifyManualReplay()
    {
        Setting_UploadGhosts = true;
        Setting_ManualReplays = true;
        SyncSettings();
        indexPath = "game/MapsGhosts/";
        IO::unreadable = indexPath + "FileList.Gbx";
        IO::files[IO::unreadable] = load("before");
        IO::paths = {"old.Replay.Gbx"};
        Poll();
        IO::unreadable = "";
        auto event = FinishEvent();
        event.eventId = "manual";
        OnFinish(event, DriverState(), "track");
        string path = "game/Replays/Replays/new.Replay.Gbx";
        IO::paths.InsertLast("missing.Replay.Gbx");
        IO::paths.InsertLast(path);
        string bytes = load("replay");
        IO::files[path] = bytes.SubStr(0, 50);
        Poll();
        check(replayPaths.Length == 2, "retry missing replay, ignore existing replay");
        Time::Now += 11000; // The second save waited behind a slow decode.
        Poll();
        check(replayPaths.Length > 0, "retry partial replay after a long queue wait");
        IO::files[path] = bytes;
        for (uint i = 0; i < 4; i++) Poll();
        string archive = "storage/Ghosts/attempt-manual.Replay.Gbx";
        check(string(IO::files[archive]) == bytes, "completed manual save");
        Deliver();
        uploads[0].request.done = true;
        Deliver();
        IO::files.delete(archive);
        IO::paths.InsertLast("second.Replay.Gbx");
        IO::files["game/Replays/Replays/second.Replay.Gbx"] = bytes;
        Poll();
        check(uploads.Length == 0 && !IO::FileExists(archive), "do not resend a moved replay");
        Archive(pending[0], load("ghost"), false);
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
        Setting_UploadGhosts = true;
        SyncSettings();
        indexPath = "game/MapsGhosts/";
        string index = indexPath + "FileList.Gbx";
        string file = indexPath + "1.Ghost.Gbx";
        IO::files[index] = load("before");
        Poll();
        auto first = FinishEvent();
        OnFinish(first, DriverState(), "track");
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
            auto event = FinishEvent();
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
    VerifyDelivery();
    RunGhost::Verify();
    RunGhost::VerifyLateTie(RunGhost::DuringUpdate);
    RunGhost::VerifyLateTie(RunGhost::BeforeFinish);
    RunGhost::VerifyLateTie(RunGhost::FullQueue);
    RunGhost::VerifyLateTie(RunGhost::AlreadyEvicted);
    RunGhost::VerifyHistoryLifetime();
    RunGhost::VerifyArchive();
    RunGhost::VerifyManualReplay();
}
