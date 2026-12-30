class TrackedPlayer
{
    CGamePlayer@ racer;
    bool throttled;
    bool finishEmitted;
    uint checkpointIndex;
    uint respawnCount;
}

class RoundTracker
{
    WebhookDelivery@ delivery;
    bool running;
    string roundId;
    string roundKey;
    uint sequence;
    uint lastDurationMs;
    array<PlayerSnapshot@> roster;
    array<AttemptSnapshot@> attempts;
    array<TrackedPlayer@> tracked;
    MapSnapshot@ roundMap;

    RoundTracker(WebhookDelivery@ sender) { @delivery = sender; }

    void Update(GameObservation@ observation)
    {
        if (observation is null || !observation.local || !CaptureEnabled()) {
            if (running && (observation is null || !observation.active)) Stop("aborted");
            return;
        }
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
        sequence = 0;
        lastDurationMs = 0;
        // Value copies freeze metadata and ownership before the adapters observe another frame.
        roster.Resize(0);
        attempts.Resize(0);
        tracked.Resize(observation.playerStates.Length);
        for (uint i = 0; i < tracked.Length; i++) {
            auto state = observation.playerStates[i];
            @tracked[i] = TrackedPlayer();
            @tracked[i].racer = state.racer;
            PlayerSnapshot player = state.player;
            player.playerIndex = i;
            roster.InsertLast(player);
            AttemptSnapshot attempt = state.attempt;
            attempt.playerIndex = i;
            attempt.attemptId = CreateUuidV4();
            // A shared engine racer cannot identify unverified human handovers.
            if (observation.sharedRacer && attempt.sessionId.Length == 0) {
                attempt.participantId = CreateUuidV4();
            }
            attempts.InsertLast(attempt);
        }
        @roundMap = observation.map;
        if (roundMap !is null) @roundMap.landmarks = ReadMapLandmarks();
        CapturedEvent@ event = NewEvent("start", 0);
        event.players = roster;
        event.attempts = attempts;
        @event.map = observation.map;
        @event.mode = observation.mode;
        Enqueue(event);
    }

    int RacerIndex(PlayerObservation@ state)
    {
        if (state is null || state.racer is null) return -1;
        for (uint i = 0; i < tracked.Length; i++) {
            if (tracked[i].racer is state.racer) return int(i);
        }
        return -1;
    }

    void CapturePlayers(GameObservation@ observation)
    {
        auto states = observation.playerStates;
        for (uint i = 0; i < states.Length; i++) {
            PlayerObservation@ state = states[i];
            int matched = RacerIndex(state);
            // A compacted roster index is not evidence of the same participant.
            // New/unmatched racers wait for the next captured round.
            if (matched < 0) continue;
            uint index = uint(matched);
            lastDurationMs = Math::Max(lastDurationMs, state.durationMs);
            TrackedPlayer@ previous = tracked[index];
            if (!previous.throttled && state.firstThrottleMs >= 0) {
                previous.throttled = true;
                EmitPlayerEvent("first_throttle", index, state, uint(state.firstThrottleMs));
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
                EmitPlayerEvent(type, index, state, eventDurationMs);
                previous.finishEmitted = state.finished;
            }
            while (previous.respawnCount < state.respawnCount) {
                previous.respawnCount++;
                EmitPlayerEvent("respawn", index, state, state.durationMs);
            }
        }
    }

    void EmitPlayerEvent(const string &in type, uint index, PlayerObservation@ state, uint durationMs)
    {
        CapturedEvent@ event = NewEvent(type, durationMs);
        @event.player = roster[index];
        @event.attempt = attempts[index];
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
        roster.Resize(0);
        attempts.Resize(0);
        tracked.Resize(0);
        @roundMap = null;
    }

    CapturedEvent@ NewEvent(const string &in type, uint durationMs)
    {
        CapturedEvent@ event = CapturedEvent(type, sequence++);
        event.roundId = roundId;
        event.durationMs = durationMs;
        event.totalPlayers = roster.Length;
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
