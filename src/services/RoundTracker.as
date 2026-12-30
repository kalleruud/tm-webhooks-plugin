class TrackedPlayer
{
    const DriverAttempt@ attempt;
    RoundEntry entry;
    bool throttled;
    bool finishEmitted;
    bool finishedWhilePaused;
    bool scoreHandled;
    uint checkpointIndex;
    uint respawnCount = NO_RESPAWN_COUNT;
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
        if (observation.pendingEnd) {
            ObserveEnd(observation);
            return;
        }
        if (!observation.active) {
            Stop(observation.endReason, observation);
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
            if (state.respawnCount != NO_RESPAWN_COUNT &&
                (previous.respawnCount == NO_RESPAWN_COUNT || state.respawnCount > previous.respawnCount)) {
                previous.respawnCount = state.respawnCount;
            }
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
            entry.playerIndex = starters.Length;
            @entry.vehicle = state.vehicle;
            starters.InsertLast(starter);
        }
        if (starters.IsEmpty()) return;
        tracked = starters;
        running = true;
        roundId = CreateUuidV4();
        turnId = observation.turnId;
        lastDurationMs = 0;
        CapturedEvent@ event = NewEvent("round_start", 0);
        for (uint i = 0; i < tracked.Length; i++) {
            auto entry = tracked[i].entry;
            event.AddEntry(entry, entry.vehicle);
            @entry.vehicle = null;
        }
        @roundMap = observation.map;
        if (roundMap !is null) @roundMap.landmarks = ReadMapLandmarks();
        @event.map = observation.map;
        @event.mode = observation.mode;
        Enqueue(event);
    }

    TrackedPlayer@ FindRacer(PlayerObservation@ state, bool create = false)
    {
        if (state is null || state.attempt is null) return null;
        for (uint i = 0; i < tracked.Length; i++) {
            if (tracked[i].attempt.Matches(state.attempt)) return tracked[i];
        }
        if (!create) return null;
        TrackedPlayer@ player = TrackedPlayer();
        @player.attempt = state.attempt;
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
                EmitPlayerEvent("first_throttle", previous.entry, state, uint(state.firstThrottleMs), state.firstThrottleVehicle);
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
                EmitPlayerEvent(type, previous.entry, state, eventDurationMs, state.vehicle);
                previous.finishEmitted = state.finished;
            }
            if (state.respawnCount != NO_RESPAWN_COUNT) {
                // A first observation mid-race establishes a baseline. Only the
                // last action in a counter jump has an observable destination.
                if (previous.respawnCount == NO_RESPAWN_COUNT) {
                    previous.respawnCount = state.respawnCount;
                }
                while (previous.respawnCount < state.respawnCount) {
                    previous.respawnCount++;
                    EmitPlayerEvent("respawn", previous.entry, state, state.durationMs,
                        previous.respawnCount == state.respawnCount ? state.vehicle : null);
                }
            }
        }
    }

    void EmitPlayerEvent(const string &in type, RoundEntry@ entry, PlayerObservation@ state, uint durationMs, const VehicleSnapshot@ vehicle)
    {
        CapturedEvent@ event = NewEvent(type, durationMs);
        @event.entry = entry;
        @event.vehicle = vehicle;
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

    // Keep the first inactive clock even if the racer disappears before
    // Arcade confirms the result. Only the confirming frame supplies cars.
    void ObserveEnd(GameObservation@ observation, CapturedEvent@ event = null)
    {
        if (!running || observation is null || observation.roundKey != roundKey || session !is game.events) return;
        for (uint i = 0; i < tracked.Length; i++) {
            auto driver = tracked[i];
            for (uint j = 0; j < observation.endingPlayers.Length; j++) {
                auto state = observation.endingPlayers[j];
                if (!driver.attempt.Matches(state.attempt)) continue;
                lastDurationMs = Math::Max(lastDurationMs, state.durationMs);
                if (event !is null && state.vehicle !is null) event.AddEntry(driver.entry, state.vehicle);
                break;
            }
        }
    }

    void Stop(const string &in reason, GameObservation@ observation = null)
    {
        if (game is null) return;
        if (running && CaptureEnabled()) {
            CapturedEvent@ event = NewEvent("round_end", lastDurationMs);
            event.endReason = NormalizeEndReason(reason);
            ObserveEnd(observation, event);
            event.durationMs = lastDurationMs;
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
