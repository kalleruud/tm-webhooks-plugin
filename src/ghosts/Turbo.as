#if TURBO
namespace RunGhost {
    uint generation;
    array<Finish@> pending;
    dictionary finishHistory;
    array<Slot@>@ previous;
    string indexPath, observed, processed;
    uint64 observedAt;
    bool manual;
    class Replay
    {
        string path;
        uint64 found, retryUntil;
    }
    array<Replay@> replayPaths;
    dictionary seen;
    bool replayBaseline;

    void Reset()
    {
        generation++;
        pending.Resize(0);
        if (!enabled) finishHistory.DeleteAll();
        @previous = null;
        indexPath = observed = processed = "";
        replayPaths.Resize(0);
        manual = Setting_ManualReplays;
        seen.DeleteAll();
        replayBaseline = false;
    }

    // Length prefixes separate arbitrary strings.
    string Fingerprint(Attempt@ run)
    {
        string key = "" + run.map.Length + ":" + run.map + run.login.Length + ":" + run.login;
        key += ":" + run.time + ":" + run.respawns;
        for (uint i = 0; i < run.splits.Length; i++) key += ":" + run.splits[i];
        return Crypto::Sha256(key);
    }

    void OnFinish(CapturedEvent@ event, PlayerObservation@ state, const string &in uid)
    {
        if (state.attempt is null) return;
        auto player = cast<CTrackManiaPlayer>(state.attempt.Driver());
        if (!Setting_ArchiveGhosts || !CaptureEnabled() || uid.Length == 0 || event.entry.player.login.Length == 0 ||
            event.entry.player.login != state.player.login || player is null || player.CurRace is null ||
            player.CurRace.Checkpoints.Length == 0 || player.CurRace.Checkpoints.Length > 4096) return;
        Finish run(event, uid);
        run.respawns = state.respawnCount;
        for (uint i = 0; i < player.CurRace.Checkpoints.Length; i++) {
            run.splits.InsertLast(uint(player.CurRace.Checkpoints[i]));
        }
        if (run.splits[run.splits.Length - 1] != event.durationMs) return;
        // A delayed file can belong to a finish that already left the FIFO.
        // Only its digest survives eviction, until capture stops.
        run.fingerprint = Fingerprint(run);
        bool repeated = finishHistory.Exists(run.fingerprint);
        finishHistory[run.fingerprint] = repeated;
        // Keep ambiguity evidence across a delivery change, but never queue
        // that finish for a receiver whose settings have not been applied.
        if (!Active()) return;
        if (pending.Length >= MaxPending) pending.RemoveAt(0);
        pending.InsertLast(run);
    }

    Finish@ FindFinish(Attempt@ result, uint64 found)
    {
        if (result is null) return null;
        string key = Fingerprint(result);
        bool repeated;
        if (!finishHistory.Get(key, repeated) || repeated) return null;
        for (uint i = 0; i < pending.Length; i++) {
            auto run = pending[i];
            if (run.created <= found && Time::Now - run.created <= LifetimeMs && run.fingerprint == key) return run;
        }
        return null;
    }

    bool Wanted(Slot@ entry)
    {
        for (uint i = 0; i < pending.Length; i++) {
            if (pending[i].map == entry.map && pending[i].time == entry.time) return true;
        }
        return false;
    }

    string Leaf(string path)
    {
        if (path.EndsWith("/") || path.EndsWith("\\")) path = path.SubStr(0, path.Length - 1);
        path = path.SubStr(path.LastIndexOf("/") + 1);
        return path.SubStr(path.LastIndexOf("\\") + 1);
    }

    string Profile(const string &in root)
    {
        string folder;
        auto entries = IO::IndexFolder(root, false);
        for (uint i = 0; i < entries.Length; i++) {
            string name = Leaf(entries[i]);
            if (name.Length != 36 || name.Contains("..")) continue;
            if (!IO::FolderExists(root + name)) continue;
            if (folder.Length > 0) return ""; // Never choose between accounts.
            folder = root + name + "/MapsGhosts/";
        }
        return folder;
    }

    void PollIndex(const string &in root)
    {
        if (indexPath.Length == 0) indexPath = Profile(root);
        if (indexPath.Length == 0) return;
        string path = indexPath + "FileList.Gbx";
        if (!IO::FolderExists(indexPath) || !IO::FileExists(path)) {
            if (previous is null) @previous = array<Slot@>();
            return;
        }
        string raw = ReadFile(path);
        if (raw.Length == 0 || raw == processed) {
            observed = "";
            return;
        }
        if (previous !is null && observed != raw) {
            observed = raw;
            observedAt = Time::Now;
            return;
        }
        uint started = generation;
        auto slots = ReadIndex(raw);
        if (generation != started || slots is null) return;
        bool unresolved = false;
        if (previous !is null) {
            for (uint i = 0; i < slots.Length; i++) {
                auto slot = slots[i];
                if (!Wanted(slot) || Known(previous, slot)) continue;
                // The index can lead a replacement even when both files have the same length.
                string bytes;
                Attempt@ result;
                try {
                    bytes = ReadFile(indexPath + slot.file);
                    if (uint(bytes.Length) == slot.size) @result = ReadResult(bytes, false);
                } catch {}
                if (generation != started) return;
                if (result is null || result.map != slot.map || result.time != slot.time) {
                    unresolved = true;
                    continue;
                }
                auto run = FindFinish(result, observedAt);
                if (run is null) continue;
                if (ReadFile(path) != raw) return; // Another rotation during decoding.
                Archive(run, bytes, false);
            }
        }
        if (unresolved && Time::Now - observedAt < 10000) return;
        @previous = slots;
        processed = raw;
    }

    // Take a baseline before racing. Only newly created manual saves qualify.
    void PollReplays(const string &in root)
    {
        if (!manual) return;
        string folder = root + "Replays/Replays/";
        if (IO::FolderExists(folder)) {
            auto paths = IO::IndexFolder(folder, false);
            for (uint i = 0; i < paths.Length; i++) {
                string file = Leaf(paths[i]);
                if (!file.ToLower().EndsWith(".replay.gbx") || seen.Exists(file)) continue;
                seen[file] = true;
                if (replayBaseline && pending.Length > 0 && replayPaths.Length < MaxPending) {
                    Replay replay;
                    replay.path = folder + file;
                    replay.found = Time::Now;
                    replayPaths.InsertLast(replay);
                }
            }
        }
        replayBaseline = true;
        if (replayPaths.Length == 0) return;
        auto replay = replayPaths[0];
        replayPaths.RemoveAt(0);
        // A slow decode can hold up later saves. Give each file its own retry
        // window from first read, but match only finishes before discovery.
        if (replay.retryUntil == 0) replay.retryUntil = Time::Now + 10000;
        if (Time::Now >= replay.retryUntil) return;
        replayPaths.InsertLast(replay);
        if (!IO::FileExists(replay.path)) return;
        // ReadResult checks the complete GBX length before decoding.
        uint started = generation;
        string bytes = ReadFile(replay.path);
        auto result = ReadResult(bytes, true);
        if (generation != started || result is null) return;
        replayPaths.RemoveAt(replayPaths.Length - 1);
        auto run = FindFinish(result, replay.found);
        if (run !is null) Archive(run, bytes, true);
    }

    void Poll()
    {
        while (pending.Length > 0 && Time::Now - pending[0].created > LifetimeMs) pending.RemoveAt(0);
        string root = IO::FromUserGameFolder("");
        if (root.Length == 0) return;
        if (!root.EndsWith("/") && !root.EndsWith("\\")) root += "/";
        uint started = generation;
        try { PollIndex(root); }
        catch { warn("[ghost] Could not read the Arcade index."); }
        if (generation == started) PollReplays(root);
    }
}
#endif
