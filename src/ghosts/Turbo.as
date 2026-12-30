#if TURBO
namespace RunGhost {
    array<Finish@> pending;
    dictionary finishHistory;
    array<Slot@>@ previous;
    string indexPath, observed, processed;
    uint64 observedAt, replayDeadline;
    bool manual;
    class Replay
    {
        string path;
        uint64 found;
    }
    array<Replay@> replayPaths;
    dictionary seen;
    bool replayBaseline;

    void Reset()
    {
        pending.Resize(0);
        if (!enabled) finishHistory.DeleteAll();
        @previous = null;
        indexPath = observed = processed = "";
        replayPaths.Resize(0);
        replayDeadline = 0;
        seen.DeleteAll();
        replayBaseline = false;
    }

    // Use the same fields as SameAttempt. Length prefixes separate arbitrary strings.
    string Fingerprint(Attempt@ run)
    {
        string key = "" + run.map.Length + ":" + run.map + run.login.Length + ":" + run.login;
        key += ":" + run.time + ":" + run.respawns;
        for (uint i = 0; i < run.splits.Length; i++) key += ":" + run.splits[i];
        return Crypto::Sha256(key);
    }

    void OnFinish(CapturedEvent@ event, PlayerObservation@ state, const string &in uid)
    {
        auto player = cast<CTrackManiaPlayer>(state.racer);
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
        string fingerprint = Fingerprint(run);
        run.ambiguous = finishHistory.Exists(fingerprint);
        finishHistory[fingerprint] = true;
        // If the settings revert before the next poll, the original pending
        // finish will survive even when its duplicate never enters the queue.
        if (run.ambiguous) {
            for (uint i = 0; i < pending.Length; i++) {
                if (SameAttempt(pending[i], run)) pending[i].ambiguous = true;
            }
        }
        // Keep ambiguity evidence across a delivery change, but never queue
        // that finish for a receiver whose settings have not been applied.
        if (!Active()) return;
        if (pending.Length >= MaxPending) pending.RemoveAt(0);
        pending.InsertLast(run);
    }

    Finish@ FindFinish(Attempt@ result, uint64 found)
    {
        int index = Match(result, pending);
        if (index < 0 || pending[index].created > found ||
            Time::Now - pending[index].created > LifetimeMs) return null;
        return pending[index];
    }

    bool Wanted(Slot@ entry)
    {
        for (uint i = 0; i < pending.Length; i++) {
            if (pending[i].map == entry.map && pending[i].time == entry.time) return true;
        }
        return false;
    }

    string Leaf(const string &in path)
    {
        string normalized = path.Replace("\\", "/");
        if (normalized.EndsWith("/")) normalized = normalized.SubStr(0, normalized.Length - 1);
        return normalized.SubStr(normalized.LastIndexOf("/") + 1);
    }

    string Profile(const string &in root)
    {
        string folder;
        auto entries = IO::IndexFolder(root, false);
        for (uint i = 0; i < entries.Length; i++) {
            string name = Leaf(entries[i]);
            if (name.Length != 36 || name.Contains("..")) continue;
            string candidate = root + name + "/MapsGhosts/";
            if (!IO::FolderExists(root + name)) continue;
            if (folder.Length > 0) return ""; // Never choose between accounts.
            folder = candidate;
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
        auto slots = ReadIndex(raw);
        if (slots is null) return;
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
        if (manual != Setting_ManualReplays) {
            manual = Setting_ManualReplays;
            replayBaseline = false;
            seen.DeleteAll();
            replayPaths.Resize(0);
            replayDeadline = 0;
        }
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
        string path = replayPaths[0].path;
        uint64 found = replayPaths[0].found;
        if (replayDeadline == 0) replayDeadline = Time::Now + 10000;
        if (Time::Now >= replayDeadline || !IO::FileExists(path)) {
            replayPaths.RemoveAt(0);
            replayDeadline = 0;
            return;
        }
        uint64 size = IO::FileSize(path);
        sleep(500);
        if (!Active() || !Setting_ManualReplays || size < 33 || size != IO::FileSize(path)) return;
        replayDeadline = 0;
        replayPaths.RemoveAt(0);
        string bytes = ReadFile(path);
        auto run = FindFinish(ReadResult(bytes, true), found);
        if (run !is null && Setting_ManualReplays) Archive(run, bytes, true);
    }

    void Poll()
    {
        while (pending.Length > 0 && Time::Now - pending[0].created > LifetimeMs) pending.RemoveAt(0);
        string root = IO::FromUserGameFolder("");
        if (root.Length == 0) return;
        if (!root.EndsWith("/") && !root.EndsWith("\\")) root += "/";
        PollIndex(root);
        PollReplays(root);
    }
}
#endif
