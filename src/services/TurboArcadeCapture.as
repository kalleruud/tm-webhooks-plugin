#if TURBO
class TurboArcadeCapture
{
    WebhookDelivery@ delivery;
    CGamePlaygroundScript@ scopeScript;
    CGamePlaygroundUIConfig@ scopeUI;
    EventSession@ session;
    string turnId;
    int previousPhase = -2;
    int previousCredits = -1;
    int previousTrigger;
    int scopePlayers = -1;
    bool baseline;
    bool disabled;
    bool overflow;
    int pendingIndex = -1;
    string submittedName;
    string lastRoundId;
    array<string> attempts;
    string playerId;

    TurboArcadeCapture(WebhookDelivery@ sender) { @delivery = sender; }

    void ClearTurn()
    {
        turnId = "";
        attempts.Resize(0);
        playerId = "";
        submittedName = "";
        pendingIndex = -1;
        overflow = false;
        lastRoundId = "";
    }

    void Disable()
    {
        Reset();
        disabled = true;
    }

    void Reset()
    {
        ClearTurn();
        @session = null;
        @scopeScript = null;
        @scopeUI = null;
        baseline = false;
        previousPhase = -2;
        previousCredits = -1;
        scopePlayers = -1;
    }

    void BeginTurn()
    {
        ClearTurn();
        turnId = CreateUuidV4();
        // The same player owns every attempt, even if the engine recreates the racer.
        playerId = CreateUuidV4();
    }

    void BeforeRound(GameObservation@ observation)
    {
        bool capture = CaptureEnabled();
        if (disabled || (!capture && session is null)) return;
        auto app = cast<CGameManiaPlanet>(GetApp());
        if (observation is null || observation.session is null || observation.mode is null || observation.mode.name != "arcade" ||
            (!capture && session !is observation.session.events) || app is null || app.CurrentPlayground is null || app.Challenge is null ||
            app.PlaygroundScript is null ||
            app.Challenge.IdName.Length == 0 || app.CurrentPlayground.GameTerminals.Length != 1 || app.PlaygroundScript.ServerModeName != "TMC_LocalArcade") {
            Reset();
            return;
        }
        auto network = cast<CTrackManiaNetwork>(app.Network);
        if (network is null || network.TmRaceRules is null || TurboSecretModeType(network.TmRaceRules, "arcade").Length > 0) {
            Reset();
            return;
        }
        auto ui = TurboLocalUI(app.PlaygroundScript);
        if (ui is null) {
            ClearTurn();
            baseline = false;
            return;
        }
        if (scopeScript !is app.PlaygroundScript || scopeUI !is ui || session !is observation.session.events) {
            Reset();
            @scopeScript = app.PlaygroundScript;
            @scopeUI = ui;
            @session = observation.session.events;
        }
        string dump = app.PlaygroundScript.Dbg_DumpDeclareForVariables(ui, false);
        int phase, trigger, index, players;
        int credits = -1;
        // On a fresh map Turbo publishes the idle phase before it initializes credits.
        // Keep that boundary, but require credits from preparation through score confirmation.
        if (dump.Length > 65536 ||
            !ReadTurboUiInteger(dump, "netread", "Net_NbPlayers", players) || players < 1 || players > 2 ||
            !ReadTurboUiInteger(dump, "netread", "Net_GamePhase", phase) || phase < -1 || phase > 4 ||
            ((phase != -1 || turnId.Length > 0) &&
                (!ReadTurboUiInteger(dump, "netread", "Net_Credits_Count", credits) || credits < 0 || credits > 2)) ||
            !ReadTurboUiInteger(dump, "netwrite", "LibTMC_ScoresTable_NewNameTrigger", trigger) ||
            !ReadTurboUiInteger(dump, "netread", "LibTMC_ScoresTable_NewScoreIndex", index) ||
            trigger < 0 || index < -1 || index > 9) {
            // Do not retain another turn's attempts across a gap in lifecycle data.
            ClearTurn();
            baseline = false;
            return;
        }
        if (scopePlayers >= 0 && players != scopePlayers) {
            ClearTurn();
            baseline = false;
            previousPhase = -2;
            previousCredits = -1;
        }
        scopePlayers = players;
        bool replaced = baseline && ((previousPhase == -1 && phase >= 0) ||
            (credits > previousCredits && credits == 2 && phase <= 1));
        if (replaced || (turnId.Length == 0 && phase >= 0)) BeginTurn();

        if (index >= 0 && turnId.Length > 0) pendingIndex = index;
        if (baseline && trigger != previousTrigger && trigger > 0 && pendingIndex >= 0 && turnId.Length > 0) {
            submittedName = "";
            if (capture && (phase == 3 || phase == -1)) ReadTurboUiText(dump, "netwrite", "LibTMC_ScoresTable_NewName", submittedName);
        }
        previousTrigger = trigger;
        previousPhase = phase;
        previousCredits = credits;
        baseline = true;
        // Commit is observed separately from the transient ScoreWritten boolean.
        // WriteName clears the insertion index; a timeout never advances trigger.
        if (submittedName.Length > 0 && index == -1 && (phase == 3 || phase == -1)) {
            if (capture && attempts.Length > 0 && !overflow) EmitScore();
            ClearTurn();
        } else if (phase == -1 && submittedName.Length == 0) ClearTurn();
        if (turnId.Length == 0 || observation.playerStates.Length != 1) return;
        observation.unverifiedSharedRacer = false;
        observation.turnId = turnId;
        observation.playerStates[0].player.playerId = playerId;
    }

    void AfterRound(RoundTracker@ round)
    {
        if (turnId.Length == 0 || round.session !is session || round.turnId != turnId || round.roundId == lastRoundId) return;
        lastRoundId = round.roundId;
        if (round.tracked.Length != 1) return;
        RoundEntry@ entry = round.tracked[0].entry;
        if (entry.player.playerId != playerId) return;
        if (attempts.Length >= 256) {
            if (!overflow) warn("[arcade] Turn exceeded 256 captured attempts; score suppressed.");
            overflow = true;
            return;
        }
        attempts.InsertLast(entry.attemptId);
    }

    void EmitScore()
    {
        CapturedEvent@ event = CapturedEvent("score", session);
        event.turnId = turnId;
        event.attemptIds = attempts;
        event.playerId = playerId;
        event.confirmedName = submittedName;
        delivery.Enqueue(event);
    }
}
#endif
