const string SCHEMA_VERSION = "1.1.0";
const string PLUGIN_NAME = "TM Webhooks";

class PlayerSnapshot
{
    uint playerIndex;
    string name;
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

// Correlation is separate from display/account metadata.
class AttemptSnapshot
{
    uint playerIndex;
    string attemptId;
    string participantId;
    string sessionId;
    string turnId;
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

class PlayerObservation
{
    CGamePlayer@ racer;
    PlayerSnapshot@ player = PlayerSnapshot();
    AttemptSnapshot@ attempt = AttemptSnapshot();
    uint durationMs;
    int checkpointDurationMs = -1;
    int finishDurationMs = -1;
    int firstThrottleMs = -1;
    uint checkpointIndex;
    uint checkpointLapIndex;
    uint lapNumber = 1;
    uint respawnCount;
    bool finished;
    int theoreticalDurationMs = -1;
    int lostMs = -1;
}

class GameObservation
{
    bool local;
    bool active;
    bool pendingEnd;
    bool sharedRacer;
    string roundKey; // Adapter timer or spawn key used to detect a new round.
    string endReason = "unknown";
    array<PlayerObservation@> playerStates;
    MapSnapshot@ map;
    ModeSnapshot@ mode;

    PlayerObservation@ AddPlayer(CGamePlayer@ racer, const string &in participantId)
    {
        PlayerObservation@ state = PlayerObservation();
        @state.racer = racer;
        state.attempt.participantId = participantId;
        playerStates.InsertLast(state);
        return state;
    }
}

class CapturedEvent
{
    string eventType;
    string eventId;
    string roundId;
    uint sequence;
    string occurredAt;
    uint durationMs;
    uint totalPlayers;
    PlayerSnapshot@ player;
    AttemptSnapshot@ attempt;
    array<PlayerSnapshot@> players;
    array<AttemptSnapshot@> attempts;
    MapSnapshot@ map;
    ModeSnapshot@ mode;
    uint checkpointIndex;
    uint checkpointLapIndex;
    uint lapNumber;
    int theoreticalDurationMs = -1;
    int lostMs = -1;
    string endReason;
    string sessionId;
    string turnId;
    string mapUid;
    array<string> attemptIds;
    array<string> participantIds;
    string attemptId;
    bool captureComplete;
    string participantId;
    string scoreMode;
    string confirmedName;
    int timeMs = -1;

    CapturedEvent(const string &in type, uint index)
    {
        eventType = type;
        eventId = CreateUuidV4();
        occurredAt = OccurredAtUtc();
        sequence = index;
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
