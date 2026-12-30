namespace RunGhost {
    class Attempt
    {
        string map;
        string login;
        uint time;
        uint respawns;
        array<uint> splits;
    }

#if TMNEXT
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
#endif
}
