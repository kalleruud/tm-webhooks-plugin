#if TMNEXT
namespace RunGhost {
    bool SameRun(CGameGhostScript@ ghost, CSmScriptPlayer@ driver, uint time)
    {
        auto result = ghost.Result;
        if (result is null || result.Time != time || result.NbRespawns != driver.CurrentRaceRespawns) return false;
        if (driver.RaceWaypointTimes.Length == 0 ||
            driver.RaceWaypointTimes.Length != result.Checkpoints.Length) return false;
        for (uint i = 0; i < driver.RaceWaypointTimes.Length; i++) {
            if (driver.RaceWaypointTimes[i] != result.Checkpoints[i]) return false;
        }
        return true;
    }

    class Save
    {
        Finish@ finish;
        string path;
        CWebServicesTaskResult@ task;
        CGameDataFileManagerScript@ manager;
        CGameGhostScript@ ghost;

        void Release()
        {
            if (task !is null) manager.TaskResult_Release(task.Id);
            manager.Ghost_Release(ghost.Id);
        }
    }

    array<Save@> saves;

    void Reset()
    {
        for (uint i = 0; i < saves.Length; i++) {
            try { saves[i].Release(); } catch {}
        }
        saves.Resize(0);
    }

    void OnFinish(CapturedEvent@ event, PlayerObservation@ state, const string &in uid)
    {
        if (state.attempt is null) return;
        auto player = cast<CSmPlayer>(state.attempt.Driver());
        if (!Active() || uid.Length == 0 || player is null || player.User is null || event.entry.player.login.Length == 0 ||
            player.User.Login != event.entry.player.login || state.player.login != event.entry.player.login ||
            saves.Length >= MaxPending || !Permissions::CreateLocalReplay() ||
            !Permissions::PlayAgainstReplay() || !Permissions::OpenReplayEditor()) return;
        auto app = cast<CTrackMania>(GetApp());
        if (app is null || app.RootMap is null || app.RootMap.IdName != uid || app.CurrentPlayground is null) return;
        bool controlled = false;
        for (uint i = 0; i < app.CurrentPlayground.GameTerminals.Length; i++) {
            auto terminal = app.CurrentPlayground.GameTerminals[i];
            if (cast<CSmPlayer>(terminal.ControlledPlayer) is player && terminal.GUIPlayer !is null &&
                terminal.GUIPlayer.User !is null && terminal.GUIPlayer.User.Id.Value == player.User.Id.Value) controlled = true;
        }
        auto rules = cast<CSmArenaRulesMode>(app.PlaygroundScript);
        auto driver = cast<CSmScriptPlayer>(player.ScriptAPI);
        if (!controlled || driver is null || rules is null || rules.DataFileMgr is null) return;

        Save save;
        @save.finish = Finish(event, uid);
        @save.manager = rules.DataFileMgr;
        string relative = "TMWebhooks\\" + save.finish.Stem() + ".Replay.Gbx";
        save.path = IO::FromUserGameFolder("Replays\\" + relative);
        if (save.path == "Replays\\" + relative || IO::FileExists(save.path)) return;
        @save.ghost = rules.Ghost_RetrieveFromPlayer(driver);
        if (save.ghost is null) return;
        try {
            if (SameRun(save.ghost, driver, event.durationMs)) {
                @save.task = save.manager.Replay_Save(relative, app.RootMap, save.ghost);
            }
        } catch { warn("[ghost] Replay save failed for " + event.eventId); }
        if (save.task is null) save.Release();
        else saves.InsertLast(save);
    }

    void Poll()
    {
        for (int i = int(saves.Length) - 1; i >= 0; i--) {
            auto save = saves[i];
            bool ready = false;
            try {
                if (save.task.IsProcessing && Time::Now - save.finish.created < 60000) continue;
                ready = save.task.HasSucceeded;
            } catch {}
            saves.RemoveAt(i);
            try { save.Release(); } catch {}
            string raw = ready && IO::FileExists(save.path) ? ReadFile(save.path) : "";
            if (Word(raw, 9) == 0x03093000) Archive(save.finish, raw, true);
            else warn("[ghost] No completed replay for " + save.finish.eventId);
        }
    }
}
#endif
