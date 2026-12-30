#if TURBO
class TurboArcadeCapture
{
    WebhookDelivery@ delivery;
    CGamePlaygroundScript@ scopeScript;
    CGamePlaygroundUIConfig@ scopeUI;
    string mapUid;
    string sessionId;
    string turnId;
    uint sequence;
    int previousPhase = -2;
    int previousCredits = -1;
    int previousTrigger;
    int scopePlayers = -1;
    bool baseline;
    bool valid;
    bool disabled;
    bool complete;
    bool overflow;
    uint attemptsAtCreditChange;
    int pendingIndex = -1;
    string submittedName;
    string lastRoundId;
    array<string> attempts;
    array<string> participantIds;
    array<string> participantSources;
    array<string> capturedParticipantIds;

    TurboArcadeCapture(WebhookDelivery@ sender) { @delivery = sender; }

    void ClearTurn()
    {
        turnId = "";
        attempts.Resize(0);
        participantIds.Resize(0);
        participantSources.Resize(0);
        capturedParticipantIds.Resize(0);
        submittedName = "";
        pendingIndex = -1;
        complete = false;
        overflow = false;
        attemptsAtCreditChange = 0;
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
        sessionId = "";
        mapUid = "";
        @scopeScript = null;
        @scopeUI = null;
        baseline = false;
        valid = false;
        previousPhase = -2;
        previousCredits = -1;
        scopePlayers = -1;
    }

    void BeginTurn(bool full)
    {
        ClearTurn();
        turnId = CreateUuidV4();
        complete = full;
    }

    void BeforeRound(GameObservation@ observation)
    {
        valid = false;
        if (disabled) return;
        auto app = cast<CGameManiaPlanet>(GetApp());
        if (observation is null || !observation.local || observation.mode is null || observation.mode.name != "arcade" ||
            !CaptureEnabled() || app is null || app.CurrentPlayground is null || app.Challenge is null ||
            app.PlaygroundScript is null || app.PlaygroundScript.UIManager is null ||
            app.Challenge.IdName.Length == 0 || app.CurrentPlayground.GameTerminals.Length != 1 || app.PlaygroundScript.ServerModeName != "TMC_LocalArcade") {
            Reset();
            return;
        }
        auto network = cast<CTrackManiaNetwork>(app.Network);
        if (network is null || network.TmRaceRules is null || TurboSecretModeType(network.TmRaceRules, "arcade").Length > 0) {
            Reset();
            return;
        }
        auto ui = app.PlaygroundScript.UIManager.LocalPlayerConfig;
        if (ui is null) {
            ClearTurn();
            baseline = false;
            return;
        }
        if (scopeScript !is app.PlaygroundScript || scopeUI !is ui || mapUid != app.Challenge.IdName) {
            Reset();
            @scopeScript = app.PlaygroundScript;
            @scopeUI = ui;
            mapUid = app.Challenge.IdName;
            sessionId = CreateUuidV4();
            sequence = 0;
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
            sessionId = CreateUuidV4();
            sequence = 0;
            previousPhase = -2;
            previousCredits = -1;
        }
        scopePlayers = players;
        valid = true;
        bool replaced = baseline && ((previousPhase == -1 && phase >= 0) ||
            (credits > previousCredits && credits == 2 && phase <= 1));
        if (replaced) BeginTurn(previousPhase == -1 && phase == 0 && credits == 2);
        else if (turnId.Length == 0 && phase >= 0) BeginTurn(false);

        if (!replaced && baseline && credits >= 0 && credits < previousCredits) {
            if (previousCredits - credits != 1 || attempts.Length <= attemptsAtCreditChange) complete = false;
            attemptsAtCreditChange = attempts.Length;
        }
        if (baseline && previousPhase != 3 && phase == 3 && attempts.Length <= attemptsAtCreditChange) complete = false;
        if (index >= 0 && turnId.Length > 0) pendingIndex = index;
        if (baseline && trigger != previousTrigger && trigger > 0 && pendingIndex >= 0 && turnId.Length > 0) {
            submittedName = "";
            if (phase == 3 || phase == -1) ReadTurboUiText(dump, "netwrite", "LibTMC_ScoresTable_NewName", submittedName);
        }
        previousTrigger = trigger;
        previousPhase = phase;
        previousCredits = credits;
        baseline = true;
        // Commit is observed separately from the transient ScoreWritten boolean.
        // WriteName clears the insertion index; a timeout never advances trigger.
        if (submittedName.Length > 0 && index == -1 && (phase == 3 || phase == -1) && !overflow) EmitScore();
        if (phase == -1 && submittedName.Length == 0) ClearTurn();
        if (turnId.Length > 0) {
            for (uint i = 0; i < observation.players.Length; i++) {
                string source = observation.attempts[i].participantId;
                int participant = -1;
                for (uint p = 0; p < participantSources.Length; p++) {
                    if (participantSources[p] == source) { participant = int(p); break; }
                }
                if (participant < 0) {
                    if (participantIds.Length >= 16) { complete = false; overflow = true; continue; }
                    participant = int(participantIds.Length);
                    participantSources.InsertLast(source);
                    participantIds.InsertLast(CreateUuidV4());
                }
                observation.attempts[i].sessionId = sessionId;
                observation.attempts[i].turnId = turnId;
                observation.attempts[i].participantId = participantIds[participant];
            }
        }
    }

    void AfterRound(RoundTracker@ round)
    {
        if (!valid || turnId.Length == 0 || !round.running || round.roundId == lastRoundId) return;
        lastRoundId = round.roundId;
        for (uint i = 0; i < round.roster.Length; i++) {
            auto player = round.attempts[i];
            if (player.sessionId != sessionId || player.turnId != turnId) { complete = false; continue; }
            if (attempts.Length >= 256) {
                if (!overflow) warn("[arcade] Turn exceeded 256 captured attempts; score suppressed.");
                overflow = true;
                continue;
            }
            attempts.InsertLast(player.attemptId);
            if (capturedParticipantIds.Find(player.participantId) < 0) {
                capturedParticipantIds.InsertLast(player.participantId);
            }
        }
    }

    void EmitScore()
    {
        CapturedEvent@ event = CapturedEvent();
        event.eventType = "score";
        event.scoreMode = "arcade";
        event.eventId = CreateUuidV4();
        event.occurredAt = OccurredAtUtc();
        event.sequence = sequence++;
        event.sessionId = sessionId;
        event.turnId = turnId;
        event.mapUid = mapUid;
        event.attemptIds = attempts;
        event.participantIds = capturedParticipantIds;
        event.captureComplete = complete;
        @event.player = PlayerSnapshot();
        event.player.name = submittedName;
        delivery.Enqueue(event.eventId, event.eventType, event.sequence, SerializeEvent(event));
        ClearTurn();
    }
}
#endif
