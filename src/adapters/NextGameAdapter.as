#if TMNEXT
class NextGameAdapter : GameAdapter
{
    LocalSession@ session;
    bool roundActive;
    bool roundCompleted;
    bool replacementSpawnPending;
    uint activeSpawnIndex;
    uint observationIndex;
    uint replacementObservedAt;
    uint replacementSpawnIndex;
    array<LaunchThrottle@> throttles;

    GameObservation@ Observe()
    {
        observationIndex++;
        GameObservation@ observation = GameObservation();
        CTrackMania@ app = cast<CTrackMania>(GetApp());
        if (app is null || app.CurrentPlayground is null || app.RootMap is null ||
            (roundActive && (session.playground !is app.CurrentPlayground || session.mapUid != app.RootMap.IdName))) {
            LeaveSession();
            return observation;
        }
        // A missing client API is inconclusive. Pause observation without
        // discarding the racer identities held by the active round.
        if (app.Network is null || app.Network.PlaygroundClientScriptAPI is null) {
            observation.active = roundActive;
            return observation;
        }
        if (!app.Network.PlaygroundClientScriptAPI.IsServerOrSolo) {
            LeaveSession();
            return observation;
        }
        auto playground = app.CurrentPlayground;
        @observation.session = ObserveSession(session, playground, app.RootMap.IdName, NextServerModeName(app));
        if (session !is observation.session) {
            @session = observation.session;
            throttles.Resize(0);
            ResetRound();
        }
        @observation.map = ReadNextMap(app);
        bool playerDriving = false;
        for (uint i = 0; i < playground.GameTerminals.Length; i++) {
            auto terminal = playground.GameTerminals[i];
            if (terminal.UISequence_Current != SGamePlaygroundUIConfig::EUISequence::Playing) continue;
            if (terminal.GUIPlayer is null || terminal.ControlledPlayer is null) continue;
            if (terminal.GUIPlayer.User.Id.Value != terminal.ControlledPlayer.User.Id.Value) continue;
            playerDriving = true;
            break;
        }
        auto race = MLFeed::GetRaceData_V4();
        bool replacementCandidateObserved = false;
        bool replacementSpawnReady = false;
        for (uint i = 0; i < playground.Players.Length; i++) {
            auto smPlayer = cast<CSmPlayer>(playground.Players[i]);
            if (smPlayer is null || smPlayer.User is null) continue;
            auto feedPlayer = race.GetPlayer_V4(smPlayer.User.Name);
            if (feedPlayer is null || !feedPlayer.PlayerIsRacing) continue;
            // MLFeed updates one record per display name, even when the two
            // drivers have distinct logins. Neither can use a shared record.
            if (HasDuplicateName(playground, smPlayer)) continue;
            if (feedPlayer.Login.Length > 0 && feedPlayer.LoginMwId.Value != smPlayer.User.Id.Value) continue;
            int raceTime = feedPlayer.CurrentRaceTime;
            bool readyToStart = feedPlayer.SpawnStatus == MLFeed::SpawnStatus::Spawned && raceTime >= 0;
            auto script = cast<CSmScriptPlayer>(smPlayer.ScriptAPI);
            auto state = ReadNextVehicle(smPlayer, script, feedPlayer.StartTime,
                                         readyToStart && !feedPlayer.IsFinished, race.CPsToFinish);
            LaunchThrottle@ throttle;
            if (raceTime < 0 || readyToStart) {
                @throttle = ThrottleFor(throttles, smPlayer, smPlayer.User.Id.Value);
                bool staleFeed = script !is null && script.StartTime > 0 && uint(script.StartTime) != feedPlayer.StartTime;
                float pedal = staleFeed ? -1.0f : ReadNextPlayerThrottle(app, smPlayer);
                throttle.Observe(feedPlayer.StartTime, raceTime, pedal, state.vehicle);
            }
            if (roundActive && readyToStart && feedPlayer.SpawnIndex != activeSpawnIndex) {
                replacementCandidateObserved = true;
                if (ConfirmReplacementSpawn(feedPlayer.SpawnIndex, playerDriving)) {
                    replacementSpawnReady = true;
                }
                continue;
            }
            if (!roundActive && playerDriving && readyToStart) {
                activeSpawnIndex = feedPlayer.SpawnIndex;
                roundActive = true;
                roundCompleted = false;
                replacementSpawnPending = false;
            }
            if (!roundActive || feedPlayer.SpawnIndex != activeSpawnIndex) continue;
            PlayerSnapshot@ player = state.player;
            player.playerId = session.PlayerId(smPlayer);
            player.profileName = smPlayer.User.Name;
            player.login = feedPlayer.Login;
            if (feedPlayer.Login.Length > 0) player.localId = "" + feedPlayer.LoginMwId.Value;
            player.accountId = feedPlayer.WebServicesUserId;
            state.durationMs = Math::Max(0, raceTime);
            if (readyToStart) state.firstThrottleMs = throttle.TakeFirstPressMs(state.firstThrottleVehicle);
            state.checkpointDurationMs = Math::Max(0, feedPlayer.LastCpTime);
            state.checkpointIndex = Math::Max(0, feedPlayer.CpCount);
            state.checkpointLapIndex = race.CPCount == 0 ? state.checkpointIndex : state.checkpointIndex % race.CPCount;
            state.finished = feedPlayer.IsFinished;
            state.lapNumber = feedPlayer.CurrentLap == 0 ? uint(1) : feedPlayer.CurrentLap;
            if (state.finished && state.lapNumber > 1) state.lapNumber--;
            if (observation.map.totalLaps > 0 && state.lapNumber > observation.map.totalLaps) {
                state.lapNumber = observation.map.totalLaps;
            }
            if (state.finished) state.finishDurationMs = Math::Max(0, feedPlayer.FinishTime);
            state.theoreticalDurationMs = feedPlayer.LastTheoreticalCpTime;
            state.lostMs = feedPlayer.TimeLostToRespawns;
            roundCompleted = roundCompleted || state.finished;
            observation.playerStates.InsertLast(state);
        }
        if (!replacementCandidateObserved && !observation.playerStates.IsEmpty()) {
            replacementSpawnPending = false;
        }
        bool splitScreen = playground.GameTerminals.Length > 1 || observation.playerStates.Length > 1;
        @observation.mode = ReadNextMode(app, splitScreen);
        if (!roundActive) return observation;
        observation.roundKey = app.RootMap.IdName + ":" + activeSpawnIndex;
        observation.active = !observation.playerStates.IsEmpty() ||
            (!roundCompleted && !replacementSpawnReady);
        if (observation.active) return observation;

        // MLFeed may have removed a finisher already. Match the script's own
        // attempt against the frozen roster, independent of feed names or slots.
        for (uint i = 0; i < playground.Players.Length; i++) {
            auto driver = cast<CSmPlayer>(playground.Players[i]);
            if (driver is null || driver.User is null) continue;
            auto script = cast<CSmScriptPlayer>(driver.ScriptAPI);
            if (script is null || script.StartTime <= 0) continue;
            observation.endingPlayers.InsertLast(ReadNextVehicle(driver, script, uint(script.StartTime)));
        }
        observation.endReason = roundCompleted ? "completed" : "restarted";
        ResetRound();
        return observation;
    }

    bool ConfirmReplacementSpawn(uint candidateSpawnIndex, bool playerDriving)
    {
        if (!replacementSpawnPending || replacementSpawnIndex != candidateSpawnIndex) {
            replacementSpawnPending = true;
            replacementSpawnIndex = candidateSpawnIndex;
            replacementObservedAt = observationIndex;
            return false;
        }
        return playerDriving && replacementObservedAt < observationIndex;
    }

    void LeaveSession()
    {
        @session = null;
        throttles.Resize(0);
        ResetRound();
    }

    void ResetRound()
    {
        roundActive = false;
        roundCompleted = false;
        replacementSpawnPending = false;
    }
}

bool HasDuplicateName(CGamePlayground@ playground, CSmPlayer@ player)
{
    for (uint i = 0; i < playground.Players.Length; i++) {
        auto other = cast<CSmPlayer>(playground.Players[i]);
        if (other !is null && other !is player && other.User !is null && other.User.Name == player.User.Name) return true;
    }
    return false;
}

PlayerObservation@ ReadNextVehicle(CSmPlayer@ driver, CSmScriptPlayer@ script, uint startTime, bool racing = false, uint finishTarget = 0)
{
    PlayerObservation@ state = PlayerObservation();
    @state.attempt = DriverAttempt(driver, driver.User.Id.Value, startTime);
    // The script may already describe a replacement attempt while MLFeed still
    // reports the previous one. Never sample the viewed car as a fallback.
    if (script is null || script.StartTime <= 0 || uint(script.StartTime) != startTime) return state;
    // The native waypoint count can reach the finish before MLFeed reports it.
    if (racing && finishTarget > 0) {
        try { state.nativeFinish = script.RaceWaypointTimes.Length >= finishTarget; }
        catch { racing = false; }
    }
    if (script.SpawnStatus != CSmScriptPlayer::ESpawnStatus::Spawned) return state;

    // A request can precede a respawn or be rejected. Read the race counter
    // from the same spawned player as the destination.
    if (script.CurrentRaceTime >= 0) {
        state.durationMs = uint(script.CurrentRaceTime);
        state.respawnCount = script.CurrentRaceRespawns;
    }
    if (script.IsEntityStateAvailable) {
        CaptureVehicle(state, script, racing && !state.nativeFinish && script.CurrentRaceTime >= 0);
    }
    return state;
}

float ReadNextPlayerThrottle(CTrackMania@ app, CSmPlayer@ player)
{
    if (app.GameScene is null) return -1;
    auto vehicle = VehicleState::GetVis(app.GameScene, player);
    if (vehicle is null || vehicle.AsyncState is null) return -1;
    return vehicle.AsyncState.InputGasPedal;
}

MapSnapshot@ ReadNextMap(CTrackMania@ app)
{
    MapSnapshot@ map = MapSnapshot();
    map.name = app.RootMap.MapName;
    map.uid = app.RootMap.IdName;
    map.author = app.RootMap.AuthorNickName;
    map.environment = app.RootMap.CollectionName;
    map.mapType = NormalizeMapType(string(app.RootMap.MapType));
    map.level = MapDifficultyLevel(uint(app.RootMap.Difficulty));
    map.isLaps = app.RootMap.TMObjective_IsLapRace;
    map.authorTime = app.RootMap.TMObjective_AuthorTime;
    map.goldTime = app.RootMap.TMObjective_GoldTime;
    map.silverTime = app.RootMap.TMObjective_SilverTime;
    map.bronzeTime = app.RootMap.TMObjective_BronzeTime;
    auto race = MLFeed::GetRaceData_V4();
    map.totalLaps = race.LapCount;
    map.checkpointsPerLap = race.CPCount;
    return map;
}

MapLandmarks@ ReadNextLandmarks(CSmArenaClient@ playground)
{
    if (playground is null || playground.Arena is null) return null;
    auto arena = playground.Arena;
    MapLandmarks@ landmarks = MapLandmarks();
    uint spawns = 0;
    for (uint i = 0; i < arena.MapLandmarks.Length; i++) {
        auto landmark = arena.MapLandmarks[i];
        if (landmark is null) return null;
        if (landmark.PlayerSpawn !is null) {
            spawns++;
            landmarks.start = landmark.Position;
        }
        // Spawn and waypoint roles can overlap. A lap gate alone doesn't
        // establish a finish, and isn't an intermediate checkpoint.
        auto waypoint = landmark.Waypoint;
        if (waypoint is null) continue;
        if (waypoint.IsFinish) landmarks.finishes.InsertLast(landmark.Position);
        else if (!waypoint.IsMultiLap) landmarks.checkpoints.InsertLast(landmark.Position);
    }
    landmarks.hasStart = spawns == 1;
    return landmarks;
}

ModeSnapshot@ ReadNextMode(CTrackMania@ app, bool splitScreen)
{
    ModeSnapshot@ mode = ModeSnapshot();
    mode.name = NextModeName(app, splitScreen);
    if (mode.name == "campaign") return mode;

    auto network = cast<CTrackManiaNetwork>(app.Network);
    if (network is null) return mode;
    auto serverInfo = cast<CTrackManiaNetworkServerInfo>(network.ServerInfo);
    if (serverInfo is null) return mode;

    mode.modeType = NextModeType(app, serverInfo, splitScreen);
    return mode;
}

string NextModeName(CTrackMania@ app, bool splitScreen)
{
    if (splitScreen) return "split-screen";
    if (NextServerModeName(app).Contains("tm_campaign_")) return "campaign";
    return "solo";
}

string NextServerModeName(CTrackMania@ app)
{
    if (app.PlaygroundScript is null) return "";
    return string(app.PlaygroundScript.ServerModeName).ToLower();
}

string NextModeType(CTrackMania@ app, CTrackManiaNetworkServerInfo@ serverInfo, bool splitScreen)
{
    string scriptMode = NextScriptModeType(NextModeIdentifiers(app, serverInfo));
    if (scriptMode.Length > 0) return scriptMode;
    return NextLegacyModeType(serverInfo.CurGameMode_Script, splitScreen);
}

string NextModeIdentifiers(CTrackMania@ app, CTrackManiaNetworkServerInfo@ serverInfo)
{
    return (NextServerModeName(app) + " " + string(serverInfo.CurGameModeStr) + " " +
        string(serverInfo.CurScriptRelName)).ToLower();
}

string NextScriptModeType(const string &in scriptName)
{
    if (scriptName.Contains("tm_royaltimeattack_")) return "royal-time-attack";
    if (scriptName.Contains("tm_timeattack_")) return "time-attack";
    if (scriptName.Contains("tm_platform_")) return "platform";
    if (scriptName.Contains("tm_rounds_")) return "rounds";
    if (scriptName.Contains("tm_laps_")) return "laps";
    if (scriptName.Contains("tm_cup_")) return "cup";
    return "";
}

string NextLegacyModeType(CTrackManiaNetworkServerInfo::EGameMode_Script gameMode, bool splitScreen)
{
    if (gameMode == CTrackManiaNetworkServerInfo::EGameMode_Script::TimeAttack) return "time-attack";
    if (gameMode == CTrackManiaNetworkServerInfo::EGameMode_Script::Rounds) return "rounds";
    if (gameMode == CTrackManiaNetworkServerInfo::EGameMode_Script::Laps) return "laps";
    if (gameMode == CTrackManiaNetworkServerInfo::EGameMode_Script::Cup) return "cup";
    if (splitScreen) return "unknown";
    if (gameMode == CTrackManiaNetworkServerInfo::EGameMode_Script::Team) return "team";
    if (gameMode == CTrackManiaNetworkServerInfo::EGameMode_Script::Stunts) return "stunts";
    return "";
}
#endif
