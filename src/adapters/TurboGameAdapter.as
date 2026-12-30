#if TURBO
class TurboGameAdapter : GameAdapter
{
    LocalSession@ session;
    string diagnosticState;
    string activeRoundKey;
    bool startArmed;
    bool roundCompleted;
    string pendingEndReason;
    string launchModeHint;
    array<LaunchThrottle@> throttles;
    int arcadeRoundCredits = -1;
    bool observedRound;
    bool waitingForEnd;
    bool restartCandidate;
    uint endPendingSince;

    GameObservation@ Observe()
    {
        auto observation = ReadRound();
        // Once the tracker closes a timer, only BeforeStart can arm another run.
        if (!observation.active && !observation.pendingEnd) {
            activeRoundKey = "";
            observedRound = false;
            waitingForEnd = false;
            pendingEndReason = "";
        }
        if (observation.session is null) {
            @session = null;
            startArmed = false;
        }
        return observation;
    }

    GameObservation@ ReadRound()
    {
        GameObservation@ observation = GameObservation();
        CGameManiaPlanet@ app = cast<CGameManiaPlanet>(GetApp());
        if (app is null) {
            LogTurboState("app", "Turbo capture waiting for the game application.");
            return observation;
        }
        RememberTurboLaunchMode(app);
        if (app.CurrentPlayground is null) {
            LogTurboState("playground", "Turbo capture waiting for a playground.");
            return observation;
        }
        if (app.Challenge is null) {
            LogTurboState("map", "Turbo capture waiting for a map.");
            return observation;
        }
        auto playground = app.CurrentPlayground;
        if (playground.GameTerminals.Length == 0) {
            LogTurboState("local", "Turbo capture paused: no local game terminal was detected.");
            return observation;
        }
        string mode = app.PlaygroundScript is null ? "" : string(app.PlaygroundScript.ServerModeName);
        @observation.session = ObserveSession(session, playground, app.Challenge.IdName, mode);
        if (session !is observation.session) {
            @session = observation.session;
            throttles.Resize(0);
            activeRoundKey = "";
            startArmed = false;
            roundCompleted = false;
            pendingEndReason = "";
            observedRound = false;
            waitingForEnd = false;
            restartCandidate = false;
            arcadeRoundCredits = -1;
        }
        if (app.PlaygroundScript is null) {
            LogTurboState("script", "Turbo capture waiting for the playground script.");
            // Keep the current timer until the next frame with race evidence.
            observation.active = observedRound;
            observation.roundKey = activeRoundKey;
            return observation;
        }
        @observation.map = ReadTurboMap(app);
        auto uiConfig = TurboLocalUI(app.PlaygroundScript);
        bool playingSequence = uiConfig !is null &&
            (uiConfig.UISequence == CGamePlaygroundUIConfig::EUISequence::Playing ||
            uiConfig.UISequence == CGamePlaygroundUIConfig::EUISequence::EndRound);
        observation.roundKey = activeRoundKey;
        for (uint i = 0; i < playground.Players.Length; i++) {
            auto tmPlayer = cast<CTrackManiaPlayer>(playground.Players[i]);
            if (tmPlayer is null || tmPlayer.EnableOnlineMode || tmPlayer.AutoPilotEnabled) continue;
            auto throttle = ThrottleFor(throttles, tmPlayer, tmPlayer.Id.Value);
            if (tmPlayer.RaceState == CTrackManiaPlayer::ERaceState::BeforeStart) {
                throttle.Observe(tmPlayer.RaceStartTime, -1, tmPlayer.InputGasPedal);
                if (activeRoundKey.Length > 0) {
                    if (roundCompleted) pendingEndReason = "completed";
                    else if (pendingEndReason != "aborted") pendingEndReason = "restarted";
                }
                startArmed = true;
                activeRoundKey = "";
                continue;
            }
            string candidateRoundKey = session.mapUid + ":" + tmPlayer.RaceStartTime;
            bool eliminated = tmPlayer.RaceState == CTrackManiaPlayer::ERaceState::Eliminated;
            if ((!playingSequence || eliminated) && candidateRoundKey == observation.roundKey) {
                // Once Arcade is waiting for credits only the car can change.
                uint clock = waitingForEnd ? uint(0) : app.PlaygroundScript.Now;
                observation.endingPlayers.InsertLast(ReadTurboVehicle(tmPlayer, clock));
            }
            if (eliminated) {
                if (activeRoundKey.Length > 0) pendingEndReason = "aborted";
                continue;
            }
            bool racing = tmPlayer.RaceState == CTrackManiaPlayer::ERaceState::Running ||
                tmPlayer.RaceState == CTrackManiaPlayer::ERaceState::Finished;
            if (!racing || tmPlayer.RaceStartTime == 0) continue;
            // A missing UI can bridge the same timer but cannot start a race.
            bool continuing = uiConfig is null && observedRound && candidateRoundKey == activeRoundKey;
            if (!playingSequence && !continuing) continue;
            if (activeRoundKey.Length == 0) {
                if (!startArmed) continue;
                activeRoundKey = candidateRoundKey;
                startArmed = false;
                roundCompleted = false;
                pendingEndReason = "";
                arcadeRoundCredits = -1;
                int phase, credits;
                if (ReadArcadeEndState(app, phase, credits)) arcadeRoundCredits = credits;
            }
            if (candidateRoundKey != activeRoundKey) continue;
            auto state = ReadTurboVehicle(tmPlayer, app.PlaygroundScript.Now, true);
            observation.playerStates.InsertLast(state);
            state.player.playerId = session.PlayerId(tmPlayer);
            state.player.profileName = tmPlayer.Name;
            state.player.login = tmPlayer.Login;
            throttle.Observe(tmPlayer.RaceStartTime,
                app.PlaygroundScript.Now < tmPlayer.RaceStartTime ? -1 : int(state.durationMs), tmPlayer.InputGasPedal, state.vehicle);
            state.firstThrottleMs = throttle.TakeFirstPressMs(state.firstThrottleVehicle);
            state.lapNumber = tmPlayer.CurLapIndex == 0 ? uint(1) : tmPlayer.CurLapIndex;
            if (state.finished && state.lapNumber > 1) state.lapNumber--;
            if (observation.map.totalLaps > 0 && state.lapNumber > observation.map.totalLaps) {
                state.lapNumber = observation.map.totalLaps;
            }
            if (tmPlayer.CurRace !is null) {
                state.checkpointIndex = tmPlayer.CurRace.Checkpoints.Length;
                if (tmPlayer.CurCheckpointRaceTime > 0) {
                    state.checkpointDurationMs = tmPlayer.CurCheckpointRaceTime;
                }
            }
            if (tmPlayer.CurLap !is null) state.checkpointLapIndex = tmPlayer.CurLap.Checkpoints.Length;
            if (state.finished && tmPlayer.CurRace !is null && tmPlayer.CurRace.Time >= 0) {
                state.finishDurationMs = tmPlayer.CurRace.Time;
            }
            roundCompleted = roundCompleted || state.finished;
        }
        bool splitScreen = playground.GameTerminals.Length > 1 || observation.playerStates.Length > 1;
        string localMode = TurboLocalModeName(app, splitScreen, launchModeHint);
        observation.unverifiedSharedRacer = localMode == "hot-seat" || localMode == "arcade" ||
            session.mode == "TMC_HotSeat" || session.mode == "TMC_LocalArcade";
        @observation.mode = ReadTurboMode(app, localMode);
        observation.active = !observation.playerStates.IsEmpty();
        if (observation.active) {
            observedRound = true;
            waitingForEnd = false;
            observation.roundKey = activeRoundKey;
            LogTurboState("active", "Turbo capture detected an active local round with " + observation.playerStates.Length + " player(s).");
        } else {
            observation.endReason = pendingEndReason.Length > 0
                ? pendingEndReason
                : (roundCompleted ? "completed" : "unknown");
            // Mode state can lag the player's reset by several frames. The live
            // cancel traces show credits 2->1 and 1->0 after the inactive frame.
            bool standardArcade = observation.mode !is null && observation.mode.name == "arcade";
            if (observedRound && !roundCompleted && standardArcade &&
                (observation.endReason == "restarted" || observation.endReason == "unknown")) {
                int phase, credits;
                observation.endReason = "unknown";
                if (!waitingForEnd) { waitingForEnd = true; restartCandidate = false; endPendingSince = Time::Now; }
                bool haveState = ReadArcadeEndState(app, phase, credits);
                if (haveState) {
                    if (phase == 2 || phase == 3 || (arcadeRoundCredits >= 0 && credits < arcadeRoundCredits)) {
                        observation.endReason = "aborted";
                    } else if (phase == 0 && arcadeRoundCredits >= 0 && credits == arcadeRoundCredits) {
                        restartCandidate = true;
                    }
                }
                if (observation.endReason == "unknown") {
                    if (Time::Now - endPendingSince < 250) {
                        observation.pendingEnd = true;
                        return observation;
                    }
                    if (haveState && restartCandidate && credits == arcadeRoundCredits) observation.endReason = "restarted";
                }
            }
            LogTurboState("players", "Turbo capture armed and waiting for the race timer to start.");
        }
        return observation;
    }

    bool ReadArcadeEndState(CGameManiaPlanet@ app, int &out phase, int &out credits)
    {
        if (app.PlaygroundScript is null ||
            app.PlaygroundScript.ServerModeName != "TMC_LocalArcade") return false;
        auto ui = TurboLocalUI(app.PlaygroundScript);
        auto network = cast<CTrackManiaNetwork>(app.Network);
        if (ui is null || network is null || network.TmRaceRules is null || TurboSecretModeType(network.TmRaceRules, "arcade").Length > 0) return false;
        try {
            string dump = app.PlaygroundScript.Dbg_DumpDeclareForVariables(ui, false);
            return dump.Length <= 65536 && ReadTurboUiInteger(dump, "netread", "Net_GamePhase", phase) &&
                ReadTurboUiInteger(dump, "netread", "Net_Credits_Count", credits) && phase >= -1 && phase <= 4 && credits >= 0 && credits <= 2;
        } catch { return false; }
    }

    void LogTurboState(const string &in state, const string &in message)
    {
        if (state == diagnosticState) return;
        diagnosticState = state;
        print("[detect] " + message);
    }

    void RememberTurboLaunchMode(CGameManiaPlanet@ app)
    {
        for (uint i = 0; i < app.ActiveMenus.Length; i++) {
            auto menu = app.ActiveMenus[i];
            if (menu is null) continue;
            string hint = TurboModeHint(menu.IdName);
            if (hint.Length > 0) launchModeHint = hint;
        }
    }
}

CGamePlaygroundUIConfig@ TurboLocalUI(CGamePlaygroundScript@ script)
{
    if (script.UIManager is null) return null;
    return script.UIManager.LocalPlayerConfig;
}

PlayerObservation@ ReadTurboVehicle(CTrackManiaPlayer@ driver, uint now, bool active = false)
{
    PlayerObservation@ state = PlayerObservation();
    @state.attempt = DriverAttempt(driver, driver.Id.Value, driver.RaceStartTime);
    if (now > driver.RaceStartTime) state.durationMs = now - driver.RaceStartTime;
    if (active) {
        state.respawnCount = driver.NbRespawns;
        state.finished = driver.RaceState == CTrackManiaPlayer::ERaceState::Finished;
    }
    if (driver.IsSpawned) CaptureVehicle(state, driver, active && !state.finished && now >= driver.RaceStartTime);
    return state;
}

MapSnapshot@ ReadTurboMap(CGameManiaPlanet@ app)
{
    MapSnapshot@ map = MapSnapshot();
    auto challenge = app.Challenge;
    map.name = challenge.MapName;
    map.uid = challenge.IdName;
    map.author = challenge.AuthorNickName;
    map.environment = challenge.CollectionName;
    map.mapType = NormalizeMapType(string(challenge.MapType));
    map.level = MapDifficultyLevel(uint(challenge.Difficulty));
    map.isLaps = challenge.TMObjective_IsLapRace;
    map.totalLaps = challenge.TMObjective_NbLaps;
    map.authorTime = challenge.TMObjective_AuthorTime;
    map.goldTime = challenge.TMObjective_GoldTime;
    map.silverTime = challenge.TMObjective_SilverTime;
    map.bronzeTime = challenge.TMObjective_BronzeTime;
    auto network = cast<CTrackManiaNetwork>(app.Network);
    if (network !is null && network.TmRaceRules !is null) {
        map.checkpointsPerLap = network.TmRaceRules.MapCheckpointPos.Length;
        if (map.totalLaps == 0) map.totalLaps = network.TmRaceRules.MapNbLaps;
    }
    return map;
}

MapLandmarks@ ReadTurboLandmarks(CTrackManiaNetwork@ network)
{
    if (network is null || network.TmRaceRules is null) return null;
    auto rules = network.TmRaceRules;
    MapLandmarks@ landmarks = MapLandmarks();
    landmarks.start = rules.MapStartLinePos;
    landmarks.hasStart = true;
    for (uint i = 0; i < rules.MapCheckpointPos.Length; i++) {
        landmarks.checkpoints.InsertLast(rules.MapCheckpointPos[i]);
    }
    for (uint i = 0; i < rules.MapFinishLinePos.Length; i++) {
        landmarks.finishes.InsertLast(rules.MapFinishLinePos[i]);
    }
    return landmarks;
}

ModeSnapshot@ ReadTurboMode(CGameManiaPlanet@ app, const string &in localMode)
{
    ModeSnapshot@ mode = ModeSnapshot();
    auto network = cast<CTrackManiaNetwork>(app.Network);
    CTrackManiaRaceRules@ rules;
    if (network !is null) @rules = network.TmRaceRules;
    string secretType = TurboSecretModeType(rules, localMode);
    if (secretType.Length > 0) {
        mode.name = "secret";
        mode.modeType = secretType;
    } else {
        mode.name = localMode;
    }
    return mode;
}

string TurboLocalModeName(
    CGameManiaPlanet@ app,
    bool splitScreen,
    const string &in launchModeHint
)
{
    if (splitScreen) return "split-screen";

    string runtimeModeHint = TurboRuntimeModeHint(app);
    if (runtimeModeHint.Length > 0) return runtimeModeHint;
    if (launchModeHint.Length > 0) return launchModeHint;
    if (app.CurrentCampaign !is null) return "campaign";
    return "unknown";
}

string TurboRuntimeModeHint(CGameManiaPlanet@ app)
{
    string hint = TurboModeHint(app.PlaygroundScript.ServerModeName);
    if (hint.Length > 0) return hint;

    hint = TurboModeHint(app.PlaygroundScript.IdName);
    if (hint.Length > 0) return hint;

    auto network = cast<CTrackManiaNetwork>(app.Network);
    if (network !is null && network.TmRaceRules !is null && network.TmRaceRules.Script !is null) {
        hint = TurboModeHint(network.TmRaceRules.Script.IdName);
    }
    return hint;
}

string TurboModeHint(const string &in value)
{
    string normalized = value.ToLower();
    if (normalized.Contains("hotseat") || normalized.Contains("hot-seat") || normalized.Contains("hot_seat")) {
        return "hot-seat";
    }
    if (normalized.Contains("splitscreen") || normalized.Contains("split-screen") || normalized.Contains("split_screen")) {
        return "split-screen";
    }
    if (normalized.Contains("arcade")) return "arcade";
    if (normalized.Contains("campaign")) return "campaign";
    return "";
}

string TurboSecretModeType(CTrackManiaRaceRules@ rules, const string &in localMode)
{
    if (rules is null) return "";
    if (localMode != "split-screen" && localMode != "arcade" && localMode != "hot-seat") return "";

    string variant;
    if (rules.EnableBonusEvents) {
        variant = "bonus";
    } else if (rules.UiStuntsMode) {
        variant = "stunt";
    } else if (rules.EnableCheckpointBonus) {
        variant = "smash";
    } else if (rules.EnableUniqueCamera) {
        variant = "mono-screen";
    } else if (localMode == "split-screen" && rules.EnableCollisions) {
        variant = "classic";
    } else {
        return "";
    }

    string type = localMode + "-" + variant;
    if (localMode == "split-screen") type += rules.EnableScaleCar ? "-fun" : "-pro";
    return type;
}
#endif
