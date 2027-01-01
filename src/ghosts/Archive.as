// Separate from the race event queue: a file can arrive several rounds later.
namespace RunGhost {
    const uint MaxFile = 8 * 1024 * 1024;
    const uint MaxPending = 128;
    const uint LifetimeMs = 15 * 60 * 1000;
    uint generation;
    string endpoint, token;
    bool enabled, upload;

    class Finish : Attempt
    {
        string sessionId, roundId, attemptId, playerId, eventId;
        uint64 created;
        uint session;

        Finish(CapturedEvent@ event, const string &in uid)
        {
            session = generation;
            created = Time::Now;
            sessionId = event.sessionId;
            roundId = event.roundId;
            attemptId = event.entry.attemptId;
            playerId = event.entry.player.playerId;
            eventId = event.eventId;
            map = uid;
            login = event.entry.player.login;
            time = event.durationMs;
        }

        string Stem() const { return attemptId + "-" + eventId; }
    }

    bool Active()
    {
#if TURBO
        if (manual != Setting_ManualReplays) return false;
#endif
        return enabled && Setting_ArchiveGhosts && CaptureEnabled() &&
            upload == Setting_UploadGhosts && endpoint == Setting_BaseUrl && token == Setting_AuthenticationToken;
    }

    string ReadFile(const string &in path)
    {
        IO::File f(path, IO::FileMode::Read);
        uint64 size = f.Size();
        if (size < 33 || size > MaxFile) { f.Close(); return ""; }
        auto bytes = f.Read(size);
        f.Close();
        if (bytes.GetSize() != size) return "";
        bytes.Seek(0);
        string raw = bytes.ReadString(size);
        if (uint64(raw.Length) != size || !raw.StartsWith("GBX")) return "";
        return raw;
    }

    class Upload
    {
        Finish@ finish;
        string path;
        string format;
        string digest;
        uint64 retryAt;
        uint64 started;
        Net::HttpRequest@ request;

        bool Send()
        {
            string raw = ReadFile(path);
            if (raw.Length == 0 || Crypto::Sha256(raw).ToLower() != digest) {
                warn("[ghost] Archived bytes unavailable for " + finish.eventId);
                return false;
            }
            Json::Value@ body = Json::Object();
            body["game"] = AdapterGameName();
            body["sessionId"] = finish.sessionId;
            body["roundId"] = finish.roundId;
            body["attemptId"] = finish.attemptId;
            body["playerId"] = finish.playerId;
            body["finishEventId"] = finish.eventId;
            body["format"] = format;
            body["size"] = uint(raw.Length);
            body["sha256"] = digest;
            body["data"] = Text::EncodeBase64(raw);
            @request = ReceiverPost("/ghost", Json::Write(body));
            started = Time::Now;
            request.Start();
            return true;
        }
    }

    array<Upload@> uploads;

    void Archive(Finish@ finish, const string &in raw, bool replay)
    {
        if (!Active() || finish.session != generation || raw.Length == 0) return;
        string file = finish.Stem() + (replay ? ".Replay.Gbx" : ".Ghost.Gbx");
        string path = IO::FromStorageFolder("Ghosts/" + file);
        string folder = IO::FromStorageFolder("Ghosts");
        if (!IO::FolderExists(folder)) IO::CreateFolder(folder, true);
        if (IO::FileExists(path)) return;
        // Write binary, without Openplanet's optional string length prefix.
        MemoryBuffer buf;
        buf.WriteFromBase64(Text::EncodeBase64(raw));
        buf.Seek(0);
        string temp = path + ".part";
        IO::File f(temp, IO::FileMode::Write);
        f.Write(buf);
        f.Close();
        if (ReadFile(temp) != raw) {
            warn("[ghost] Archive verification failed for " + finish.eventId);
            return;
        }
        IO::Move(temp, path);
        if (!IO::FileExists(path)) {
            warn("[ghost] Could not commit archive for " + finish.eventId);
            return;
        }
        print("[ghost] Archived " + file);
        if (!upload) return;
        if (!endpoint.StartsWith("https://") || uploads.Length >= MaxPending) {
            warn("[ghost] Local copy only. Check HTTPS base URL and upload backlog.");
            return;
        }
        Upload job;
        @job.finish = finish;
        job.format = replay ? "replay" : "ghost";
        job.path = path;
        job.retryAt = Time::Now;
        job.digest = Crypto::Sha256(raw).ToLower();
        uploads.InsertLast(job);
    }

    void Deliver()
    {
        uint64 now = Time::Now;
        int ready = -1;
        // Select the earliest deadline, including files that have never been tried.
        for (int i = 0; i < int(uploads.Length); i++) {
            auto job = uploads[i];
            if (job.request !is null) {
                if (!job.request.Finished() && now - job.started < 30000) return;
                if (!job.request.Finished()) job.request.Cancel();
                else if (job.request.ResponseCode() >= 200 && job.request.ResponseCode() < 300) {
                    uploads.RemoveAt(i);
                    i--;
                    continue;
                }
                @job.request = null;
                warn("[ghost] Delivery failed for " + job.finish.eventId + ". Retrying.");
            }
            if (now >= job.retryAt && (ready < 0 || job.retryAt < uploads[ready].retryAt)) ready = i;
        }
        if (ready < 0) return;
        auto job = uploads[ready];
        job.retryAt = now + 60000;
        if (!job.Send()) uploads.RemoveAt(ready);
    }

    void Configure(bool on)
    {
        enabled = on;
        generation++;
        for (uint i = 0; i < uploads.Length; i++) {
            if (uploads[i].request !is null) uploads[i].request.Cancel();
        }
        uploads.Resize(0);
        Reset();
        upload = Setting_UploadGhosts;
        endpoint = Setting_BaseUrl;
        token = Setting_AuthenticationToken;
    }

    void Stop() { Configure(false); }

    void SyncSettings()
    {
        bool on = Setting_ArchiveGhosts && CaptureEnabled();
        if (on != enabled || (enabled && !Active())) Configure(on);
    }

    // The GBX reader yields across frames, so enforce request deadlines separately.
    void RunUploads()
    {
        while (true) {
            SyncSettings();
            try { if (Active()) Deliver(); }
            catch { warn("[ghost] Could not send archived run."); }
            sleep(100);
        }
    }

    void Run()
    {
        while (true) {
            try { if (Active()) Poll(); }
            catch { warn("[ghost] Could not read local run files."); }
            sleep(500);
        }
    }
}
