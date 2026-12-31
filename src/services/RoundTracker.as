class TrackedPlayer
{
    CGamePlayer@ racer;
    RoundEntry entry;
    bool throttled;
    bool finishEmitted;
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
    LocalSession@ session;
    uint lastDurationMs;
    array<TrackedPlayer@> tracked;
    MapSnapshot@ roundMap;

    RoundTracker(WebhookDelivery@ sender) { @delivery = sender; }

    void Update(GameObservation@ observation)
    {
        if (observation is null || observation.session is null || !CaptureEnabled()) {
            if (running && (observation is null || !observation.active)) Stop("aborted");
            return;
        }
        if (running && session !is observation.session) Stop("aborted");
        // Turbo may need a few frames for its mode to publish an end reason.
        // Keep the frozen round without replaying stale player observations.
        if (observation.pendingEnd && running) return;
        if (!observation.active) {
            if (running) Stop(observation.endReason);
            return;
        }
        if (!running || observation.roundKey != roundKey) {
            if (running) Stop("restarted");
            if (observation.playerStates.IsEmpty()) return;
            Start(observation);
        }
        CapturePlayers(observation);
    }

    void Start(GameObservation@ observation)
    {
        running = true;
        roundId = CreateUuidV4();
        roundKey = observation.roundKey;
        @session = observation.session;
        turnId = observation.turnId;
        lastDurationMs = 0;
        // Value copies freeze metadata and ownership before the adapters observe another frame.
        tracked.Resize(observation.playerStates.Length);
        CapturedEvent@ event = NewEvent("start", 0);
        for (uint i = 0; i < tracked.Length; i++) {
            auto state = observation.playerStates[i];
            @tracked[i] = TrackedPlayer();
            @tracked[i].racer = state.racer;
            RoundEntry@ entry = tracked[i].entry;
            entry.player = state.player;
            entry.attemptId = CreateUuidV4();
            // A shared engine racer cannot identify unverified human handovers.
            if (observation.unverifiedSharedRacer) {
                entry.player.playerId = CreateUuidV4();
            }
            event.entries.InsertLast(entry);
        }
        @roundMap = observation.map;
        if (roundMap !is null) @roundMap.landmarks = ReadMapLandmarks();
        @event.map = observation.map;
        @event.mode = observation.mode;
        Enqueue(event);
    }

    TrackedPlayer@ FindRacer(PlayerObservation@ state)
    {
        if (state is null || state.racer is null) return null;
        for (uint i = 0; i < tracked.Length; i++) {
            if (tracked[i].racer is state.racer) return tracked[i];
        }
        return null;
    }

    void CapturePlayers(GameObservation@ observation)
    {
        auto states = observation.playerStates;
        for (uint i = 0; i < states.Length; i++) {
            PlayerObservation@ state = states[i];
            // Roster positions can change when another player leaves.
            auto previous = FindRacer(state);
            if (previous is null) continue;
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
        if (!running) return;
        CapturedEvent@ event = NewEvent("end", lastDurationMs);
        event.endReason = NormalizeEndReason(reason);
        Enqueue(event);
        running = false;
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
        event.totalPlayers = tracked.Length;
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
