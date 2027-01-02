#if TURBO
class HotSeatPlayer
{
    string id;
    string name;
}

class TurboHotSeatCapture
{
    WebhookDelivery@ delivery;
    CGamePlaygroundScript@ scopeScript;
    CGamePlaygroundUIConfig@ scopeUI;
    EventSession@ session;
    int generation = -1;
    int previousSlot = -1;
    int previousTrigger;
    int previousHandover;
    bool disabled;
    array<HotSeatPlayer@> players;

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
        @session = null;
        generation = -1;
        players.Resize(0);
        previousSlot = -1;
    }

    void BeforeRound(GameObservation@ observation)
    {
        bool capture = CaptureEnabled();
        if (disabled || (!capture && session is null)) return;
        auto app = cast<CGameManiaPlanet>(GetApp());
        if (observation is null || observation.session is null || (!capture && session !is observation.session.events) ||
            app is null || app.Challenge is null ||
            app.Challenge.IdName.Length == 0 || app.CurrentPlayground is null ||
            app.CurrentPlayground.GameTerminals.Length != 1) {
            Reset();
            return;
        }
        auto network = cast<CTrackManiaNetwork>(app.Network);
        // A metadata gap invalidates the name trigger baseline, not the frozen slot.
        if (app.PlaygroundScript is null || app.PlaygroundScript.ServerModeName.Length == 0 ||
            observation.mode is null || network is null || network.TmRaceRules is null) {
            previousSlot = -1;
            return;
        }
        if (app.PlaygroundScript.ServerModeName != "TMC_HotSeat" || observation.mode.name != "hot-seat" ||
            TurboSecretModeType(network.TmRaceRules, "hot-seat").Length > 0) {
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
        if (phase == -1 || phase == 4) {
            previousSlot = -1;
            generation = -1;
            return;
        }
        if (!ReadTurboUiInteger(dump, "netread", "Net_NbPlayers", enginePlayers) || enginePlayers != 1 ||
            !ReadTurboUiInteger(dump, "netread", "Net_NbPlayer", count) || count < 2 || count > 16 ||
            !ReadTurboUiInteger(dump, "netread", "Net_GamePhaseUIUpdate", rosterGeneration) || rosterGeneration < 0 ||
            !ReadTurboUiInteger(dump, "netread", "Net_CurPlayerIndex", currentSlot) || currentSlot < 0 || currentSlot >= count ||
            !ReadTurboUiInteger(dump, "netwrite", "LibTMC_ScoresTable_NewNameTrigger", trigger) || trigger < 0 ||
            !ReadTurboUiInteger(dump, "netread", "Net_CurPlayerUpdate", handover) || handover < 0) {
            previousSlot = -1;
            return;
        }
        // Wait for the replacement roster before switching the event stream.
        if (session is observation.session.events && (generation != rosterGeneration || players.Length != uint(count))) {
            @observation.session.events = EventSession();
        }
        if (session !is observation.session.events) {
            Reset();
            @session = observation.session.events;
            generation = rosterGeneration;
            players.Resize(count);
            for (uint i = 0; i < players.Length; i++) {
                @players[i] = HotSeatPlayer();
                players[i].id = CreateUuidV4();
            }
        }
        // A recreated UI needs a fresh trigger baseline but can keep the roster.
        if (scopeScript !is app.PlaygroundScript || scopeUI !is ui) {
            @scopeScript = app.PlaygroundScript;
            @scopeUI = ui;
            previousSlot = -1;
        }
        auto player = players[currentSlot];
        // Ignore stale initial names and ambiguous confirmation/slot switches.
        // The script confirms the name for the current slot before starting it.
        if (currentSlot == previousSlot && handover == previousHandover &&
            trigger > 0 && trigger != previousTrigger && (phase == 0 || phase == 1)) {
            string name;
            // Consume edits while paused without retaining a private or stale name.
            if (!capture) player.name = "";
            else if (ReadTurboUiText(dump, "netwrite", "LibTMC_ScoresTable_NewName", name) && name.Length > 0 && name != player.name) {
                player.name = name;
                CapturedEvent@ event = NewEvent("player_name", player.id);
                event.confirmedName = name;
                delivery.Enqueue(event);
            }
        }
        previousSlot = currentSlot;
        previousHandover = handover;
        previousTrigger = trigger;
        observation.unverifiedSharedRacer = false;
        for (uint i = 0; i < observation.playerStates.Length; i++) {
            auto snapshot = observation.playerStates[i].player;
            snapshot.playerId = player.id;
            snapshot.confirmedName = player.name;
        }
    }

    void AfterRound(RoundTracker@ round, GameObservation@ observation)
    {
        if (session is null || round.session !is session || observation is null ||
            !observation.active || round.roundKey != observation.roundKey) return;
        for (uint i = 0; i < observation.playerStates.Length; i++) {
            auto state = observation.playerStates[i];
            if (!state.finished || state.finishDurationMs < 0) continue;
            auto tracked = round.FindRacer(state);
            if (tracked is null || !tracked.finishEmitted || tracked.scoreHandled) continue;
            // A delayed finish time can first appear during a pause.
            tracked.scoreHandled = true;
            if (!CaptureEnabled()) continue;
            HotSeatPlayer@ owner;
            for (uint p = 0; p < players.Length; p++) {
                if (players[p].id == tracked.entry.player.playerId) { @owner = players[p]; break; }
            }
            if (owner is null) continue;
            // The frozen attempt identity, not engine name/login or finish time,
            // owns this result. Do not relabel earlier serialized payloads.
            CapturedEvent@ event = NewEvent("score", owner.id);
            event.durationMs = uint(state.finishDurationMs);
            if (state.player.playerId == owner.id) @event.vehicle = state.vehicle;
            event.attemptIds.InsertLast(tracked.entry.attemptId);
            event.confirmedName = owner.name;
            delivery.Enqueue(event);
        }
    }

    CapturedEvent@ NewEvent(const string &in type, const string &in playerId)
    {
        CapturedEvent@ event = CapturedEvent(type, session);
        event.playerId = playerId;
        return event;
    }
}
#endif
