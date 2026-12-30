#if TURBO
class HotSeatParticipant
{
    string id;
    string name;
}

class TurboHotSeatCapture
{
    WebhookDelivery@ delivery;
    CGamePlaygroundScript@ scopeScript;
    CGamePlaygroundUIConfig@ scopeUI;
    string mapUid;
    string sessionId;
    uint sequence;
    int generation = -1;
    int previousSlot = -1;
    int previousTrigger;
    int previousHandover;
    bool disabled;
    string scoredAttempt;
    array<HotSeatParticipant@> participants;

    TurboHotSeatCapture(WebhookDelivery@ sender) { @delivery = sender; }

    void Disable()
    {
        Reset();
        disabled = true;
    }

    void Reset()
    {
        @scopeScript = null;
        @scopeUI = null;
        sessionId = "";
        mapUid = "";
        generation = -1;
        participants.Resize(0);
        previousSlot = -1;
        scoredAttempt = "";
    }

    void BeforeRound(GameObservation@ observation)
    {
        if (disabled) return;
        auto app = cast<CGameManiaPlanet>(GetApp());
        if (observation is null || !observation.local || observation.mode is null || observation.mode.name != "hot-seat" ||
            !CaptureEnabled() || app is null || app.Challenge is null ||
            app.Challenge.IdName.Length == 0 || app.CurrentPlayground is null ||
            app.CurrentPlayground.GameTerminals.Length != 1 || app.PlaygroundScript is null ||
            app.PlaygroundScript.ServerModeName != "TMC_HotSeat") {
            Reset();
            return;
        }
        auto network = cast<CTrackManiaNetwork>(app.Network);
        if (network is null || network.TmRaceRules is null || TurboSecretModeType(network.TmRaceRules, "hot-seat").Length > 0) {
            Reset();
            return;
        }
        auto ui = TurboLocalUI(app.PlaygroundScript);
        if (ui is null) { previousSlot = -1; return; }
        string dump = app.PlaygroundScript.Dbg_DumpDeclareForVariables(ui, false);
        int phase, count, rosterGeneration, currentSlot, trigger, handover, enginePlayers;
        if (dump.Length > 65536 || !ReadTurboUiInteger(dump, "netread", "Net_GamePhase", phase) || phase < -1 || phase > 4) {
            previousSlot = -1;
            return;
        }
        // The mode returns here on game restart/roster selection. Do not retain
        // human identities just because the shared engine player still exists.
        if (phase == -1 || phase == 4) { Reset(); return; }
        if (!ReadTurboUiInteger(dump, "netread", "Net_NbPlayers", enginePlayers) || enginePlayers != 1 ||
            !ReadTurboUiInteger(dump, "netread", "Net_NbPlayer", count) || count < 2 || count > 16 ||
            !ReadTurboUiInteger(dump, "netread", "Net_GamePhaseUIUpdate", rosterGeneration) || rosterGeneration < 0 ||
            !ReadTurboUiInteger(dump, "netread", "Net_CurPlayerIndex", currentSlot) || currentSlot < 0 || currentSlot >= count ||
            !ReadTurboUiInteger(dump, "netwrite", "LibTMC_ScoresTable_NewNameTrigger", trigger) || trigger < 0 ||
            !ReadTurboUiInteger(dump, "netread", "Net_CurPlayerUpdate", handover) || handover < 0) {
            previousSlot = -1;
            return;
        }
        if (scopeScript !is app.PlaygroundScript || scopeUI !is ui || mapUid != app.Challenge.IdName ||
            generation != rosterGeneration || participants.Length != uint(count)) {
            Reset();
            @scopeScript = app.PlaygroundScript;
            @scopeUI = ui;
            mapUid = app.Challenge.IdName;
            generation = rosterGeneration;
            sessionId = CreateUuidV4();
            sequence = 0;
            participants.Resize(count);
            for (uint i = 0; i < participants.Length; i++) {
                @participants[i] = HotSeatParticipant();
                participants[i].id = CreateUuidV4();
            }
        }
        auto participant = participants[currentSlot];
        // Ignore stale initial names and ambiguous confirmation/slot switches.
        // The script confirms the name for the current slot before starting it.
        if (currentSlot == previousSlot && handover == previousHandover &&
            trigger > 0 && trigger != previousTrigger && (phase == 0 || phase == 1)) {
            string name;
            if (ReadTurboUiText(dump, "netwrite", "LibTMC_ScoresTable_NewName", name) && name.Length > 0 && name != participant.name) {
                participant.name = name;
                CapturedEvent@ event = NewEvent("player_name", participant.id);
                event.confirmedName = name;
                delivery.Enqueue(event);
            }
        }
        previousSlot = currentSlot;
        previousHandover = handover;
        previousTrigger = trigger;
        for (uint i = 0; i < observation.playerStates.Length; i++) {
            auto attempt = observation.playerStates[i].attempt;
            attempt.sessionId = sessionId;
            attempt.participantId = participant.id;
        }
    }

    void AfterRound(RoundTracker@ round, GameObservation@ observation)
    {
        if (previousSlot < 0 || !round.running || observation is null || !observation.active || round.roundKey != observation.roundKey) return;
        for (uint i = 0; i < observation.playerStates.Length; i++) {
            auto state = observation.playerStates[i];
            int index = round.RacerIndex(state);
            if (index < 0 || !state.finished || state.finishDurationMs < 0) continue;
            auto snapshot = round.attempts[index];
            if (snapshot.sessionId != sessionId || snapshot.attemptId == scoredAttempt ||
                !round.tracked[index].finishEmitted) continue;
            HotSeatParticipant@ owner;
            for (uint p = 0; p < participants.Length; p++) {
                if (participants[p].id == snapshot.participantId) { @owner = participants[p]; break; }
            }
            if (owner is null) continue;
            // The frozen attempt identity, not engine name/login or finish time,
            // owns this result. Do not relabel earlier serialized payloads.
            CapturedEvent@ event = NewEvent("score", owner.id);
            event.scoreMode = "hot-seat";
            event.mapUid = mapUid;
            event.timeMs = state.finishDurationMs;
            event.attemptId = snapshot.attemptId;
            event.confirmedName = owner.name;
            scoredAttempt = snapshot.attemptId;
            delivery.Enqueue(event);
        }
    }

    CapturedEvent@ NewEvent(const string &in type, const string &in participantId)
    {
        CapturedEvent@ event = CapturedEvent(type, sequence++);
        event.sessionId = sessionId;
        event.participantId = participantId;
        return event;
    }
}
#endif
