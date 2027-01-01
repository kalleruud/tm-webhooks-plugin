class TrackedPlayer
{
    CGamePlayer@ racer;
    RoundEntry entry;
    bool throttled;
    bool finishEmitted;
    bool finishedWhilePaused;
    bool scoreHandled;
    uint checkpointIndex;
    uint respawnCount;
}

class RoundTracker
{
    WebhookDelivery@ delivery;
    bool running;
    string turnId;
    string roundId;
    string roundKey;
    LocalSession@ game;
    EventSession@ session;
    uint lastDurationMs;
    array<TrackedPlayer@> tracked;
    MapSnapshot@ roundMap;

    RoundTracker(WebhookDelivery@ sender) { @delivery = sender; }

    void Update(GameObservation@ observation)
    {
        if (observation is null || observation.session is null) {
            if (observation is null || !observation.active) Stop("aborted");
            return;
        }
        if (game !is null && game !is observation.session) Stop("aborted");
        if (observation.pendingEnd) return;
        if (!observation.active) {
            Stop(observation.endReason);
            return;
        }
        if (game !is null && observation.roundKey != roundKey) Stop("restarted");
        if (observation.playerStates.IsEmpty()) return;
        if (game is null) {
            @game = observation.session;
            @session = game.events;
            roundKey = observation.roundKey;
        }
        // A replacement Hot Seat roster can still display the previous timer.
        if (session !is game.events) return;
        if (!CaptureEnabled()) {
            ObservePaused(observation);
            return;
        }
        if (!running) Start(observation);
        if (running) CapturePlayers(observation);
    }

    // Keep only progress for a run first seen while paused. Do not allocate
    // event or attempt IDs until capture resumes with a live racer.
    void ObservePaused(GameObservation@ observation)
    {
        for (uint i = 0; i < observation.playerStates.Length; i++) {
            auto state = observation.playerStates[i];
            auto previous = FindRacer(state, !running);
            if (previous is null) continue;
            lastDurationMs = Math::Max(lastDurationMs, state.durationMs);
            previous.checkpointIndex = Math::Max(previous.checkpointIndex, state.checkpointIndex);
            previous.respawnCount = Math::Max(previous.respawnCount, state.respawnCount);
            if (state.finished) previous.finishedWhilePaused = true;
        }
    }

    void Start(GameObservation@ observation)
    {
        array<TrackedPlayer@> starters;
        for (uint i = 0; i < observation.playerStates.Length; i++) {
            auto state = observation.playerStates[i];
            auto starter = FindRacer(state, true);
            if (starter is null || starter.finishedWhilePaused) continue;
            RoundEntry@ entry = starter.entry;
            entry.player = state.player;
            entry.attemptId = CreateUuidV4();
            // A shared engine racer cannot identify unverified human handovers.
            if (observation.unverifiedSharedRacer) {
                entry.player.playerId = CreateUuidV4();
            }
            starters.InsertLast(starter);
        }
        if (starters.IsEmpty()) return;
        tracked = starters;
        running = true;
        roundId = CreateUuidV4();
        turnId = observation.turnId;
        lastDurationMs = 0;
        CapturedEvent@ event = NewEvent("round_start", 0);
        for (uint i = 0; i < tracked.Length; i++) event.entries.InsertLast(tracked[i].entry);
        @roundMap = observation.map;
        if (roundMap !is null) @roundMap.landmarks = ReadMapLandmarks();
        @event.map = observation.map;
        @event.mode = observation.mode;
        Enqueue(event);
    }

    TrackedPlayer@ FindRacer(PlayerObservation@ state, bool create = false)
    {
        if (state is null || state.racer is null) return null;
        for (uint i = 0; i < tracked.Length; i++) {
            if (tracked[i].racer is state.racer) return tracked[i];
        }
        if (!create) return null;
        TrackedPlayer@ player = TrackedPlayer();
        @player.racer = state.racer;
        tracked.InsertLast(player);
        return player;
    }

    void CapturePlayers(GameObservation@ observation)
    {
        auto states = observation.playerStates;
        for (uint i = 0; i < states.Length; i++) {
            PlayerObservation@ state = states[i];
            // Roster positions can change when another player leaves.
            auto previous = FindRacer(state);
            if (previous is null || previous.finishedWhilePaused) continue;
            lastDurationMs = Math::Max(lastDurationMs, state.durationMs);
            if (!previous.throttled && state.firstThrottleMs >= 0) {
                previous.throttled = true;
                EmitPlayerEvent("first_throttle", previous.entry, state, uint(state.firstThrottleMs));
            }
            if (!previous.finishEmitted && state.checkpointIndex > previous.checkpointIndex) {
                string type = state.finished ? "finish" : (state.checkpointLapIndex == 0 ? "lap" : "checkpoint");
                previous.checkpointIndex = state.checkpointIndex;
                uint eventDurationMs = state.durationMs;
                if (type == "finish" && state.finishDurationMs >= 0) {
                    eventDurationMs = uint(state.finishDurationMs);
                } else if (state.checkpointDurationMs >= 0) {
                    eventDurationMs = uint(state.checkpointDurationMs);
                }
                EmitPlayerEvent(type, previous.entry, state, eventDurationMs);
                previous.finishEmitted = state.finished;
            }
            while (previous.respawnCount < state.respawnCount) {
                previous.respawnCount++;
                EmitPlayerEvent("respawn", previous.entry, state, state.durationMs);
            }
        }
    }

    void EmitPlayerEvent(const string &in type, RoundEntry@ entry, PlayerObservation@ state, uint durationMs)
    {
        CapturedEvent@ event = NewEvent(type, durationMs);
        @event.entry = entry;
        event.checkpointIndex = state.checkpointIndex;
        if (type == "lap") {
            event.checkpointLapIndex = 0;
        } else if (type == "finish" && roundMap !is null) {
            event.checkpointLapIndex = roundMap.checkpointsPerLap + 1;
        } else {
            event.checkpointLapIndex = state.checkpointLapIndex;
        }
        event.lapNumber = state.lapNumber;
        event.theoreticalDurationMs = state.theoreticalDurationMs;
        event.lostMs = state.lostMs;
        Enqueue(event);
    }

    void Stop(const string &in reason)
    {
        if (game is null) return;
        if (running && CaptureEnabled()) {
            CapturedEvent@ event = NewEvent("round_end", lastDurationMs);
            event.endReason = NormalizeEndReason(reason);
            Enqueue(event);
        }
        running = false;
        @game = null;
        @session = null;
        turnId = "";
        tracked.Resize(0);
        @roundMap = null;
    }

    CapturedEvent@ NewEvent(const string &in type, uint durationMs)
    {
        CapturedEvent@ event = CapturedEvent(type, session);
        event.turnId = turnId;
        event.roundId = roundId;
        event.durationMs = durationMs;
        return event;
    }

    void Enqueue(CapturedEvent@ event)
    {
        print("[emit] " + event.sequence + " " + event.eventType + " " + event.durationMs + "ms");
        delivery.Enqueue(event);
    }

}

bool CaptureEnabled() { return Setting_EndpointUrl.Length > 0; }

string NormalizeEndReason(const string &in reason)
{
    if (reason == "completed" || reason == "restarted" || reason == "aborted") return reason;
    return "unknown";
}
