const string PLUGIN_NAME = "TM Webhooks";

class PlayerSnapshot
{
    string playerId;
    string confirmedName;
    string profileName;
    string login;
    string localId;
    string accountId;
}

class MapLandmarks
{
    bool hasStart;
    vec3 start;
    array<vec3> checkpoints;
    array<vec3> finishes;
}

class RoundEntry
{
    PlayerSnapshot player;
    string attemptId;
    uint playerIndex;
    const VehicleSnapshot@ vehicle;
}

class MapSnapshot
{
    string name;
    string uid;
    string author;
    string environment;
    string mapType;
    string level;
    bool isLaps;
    uint totalLaps;
    uint checkpointsPerLap;
    MapLandmarks@ landmarks;
    uint authorTime;
    uint goldTime;
    uint silverTime;
    uint bronzeTime;
}

class ModeSnapshot
{
    string name;
    string modeType;
}

class VehicleSnapshot
{
    uint speedKmh;
    vec3 position;
}

const uint NO_RESPAWN_COUNT = 0xffffffff;

class PlayerObservation
{
    const DriverAttempt@ attempt;
    const VehicleSnapshot@ vehicle;
    const VehicleSnapshot@ firstThrottleVehicle;
    PlayerSnapshot@ player = PlayerSnapshot();
    uint durationMs;
    int checkpointDurationMs = -1;
    int finishDurationMs = -1;
    int firstThrottleMs = -1;
    uint checkpointIndex;
    uint checkpointLapIndex;
    uint lapNumber = 1;
    uint respawnCount = NO_RESPAWN_COUNT;
    bool finished;
    int theoreticalDurationMs = -1;
    int lostMs = -1;
}

class GameObservation
{
    LocalSession@ session;
    string turnId;
    bool active;
    bool pendingEnd;
    bool unverifiedSharedRacer;
    string roundKey; // Adapter timer or spawn key used to detect a new round.
    string endReason = "unknown";
    array<PlayerObservation@> playerStates;
    array<PlayerObservation@> endingPlayers;
    MapSnapshot@ map;
    ModeSnapshot@ mode;
}

class CapturedEvent
{
    string eventType;
    string eventId;
    string sessionId;
    string turnId;
    string roundId;
    uint sequence;
    string occurredAt;
    uint durationMs;
    RoundEntry@ entry;
    const VehicleSnapshot@ vehicle;
    array<RoundEntry@> entries;
    MapSnapshot@ map;
    ModeSnapshot@ mode;
    uint checkpointIndex;
    uint checkpointLapIndex;
    uint lapNumber;
    int theoreticalDurationMs = -1;
    int lostMs = -1;
    string endReason;
    array<string> attemptIds;
    string playerId;
    string confirmedName;

    // Copy the frozen identity so later events cannot inherit a start sample.
    void AddEntry(RoundEntry@ identity, const VehicleSnapshot@ vehicle)
    {
        RoundEntry@ snapshot = RoundEntry();
        snapshot = identity;
        @snapshot.vehicle = vehicle;
        entries.InsertLast(snapshot);
    }

    CapturedEvent(const string &in type, EventSession@ session)
    {
        eventType = type;
        eventId = CreateUuidV4();
        occurredAt = OccurredAtUtc();
        sessionId = session.sessionId;
        sequence = session.nextSequence++;
    }
}

class PendingWebhook
{
    string eventId;
    string eventType;
    uint eventSequence;
    string payload;
    Net::HttpRequest@ request;
    uint attempts;
    uint64 startedAt;
    uint64 nextAttemptAt;

    PendingWebhook(CapturedEvent@ event)
    {
        eventId = event.eventId;
        eventType = event.eventType;
        eventSequence = event.sequence;
        payload = SerializeEvent(event);
    }
}
