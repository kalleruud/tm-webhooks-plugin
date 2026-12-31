const string PLUGIN_NAME = "TM Webhooks";

class PlayerSnapshot
{
    string playerId;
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

class AttemptSnapshot
{
    string attemptId;
    string turnId;
}

class RoundEntry
{
    PlayerSnapshot player;
    AttemptSnapshot attempt;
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
    LocalSession@ session;
    bool active;
    bool pendingEnd;
    bool unverifiedSharedRacer;
    string roundKey; // Adapter timer or spawn key used to detect a new round.
    string endReason = "unknown";
    array<PlayerObservation@> playerStates;
    MapSnapshot@ map;
    ModeSnapshot@ mode;

    PlayerObservation@ AddPlayer(CGamePlayer@ racer)
    {
        PlayerObservation@ state = PlayerObservation();
        @state.racer = racer;
        state.player.playerId = session.PlayerId(racer);
        playerStates.InsertLast(state);
        return state;
    }
}

class CapturedEvent
{
    string eventType;
    string eventId;
    string sessionId;
    string roundId;
    uint sequence;
    string occurredAt;
    uint durationMs;
    uint totalPlayers;
    RoundEntry@ entry;
    array<RoundEntry@> entries;
    MapSnapshot@ map;
    ModeSnapshot@ mode;
    uint checkpointIndex;
    uint checkpointLapIndex;
    uint lapNumber;
    int theoreticalDurationMs = -1;
    int lostMs = -1;
    string endReason;
    string turnId;
    array<string> attemptIds;
    string playerId;
    string confirmedName;

    CapturedEvent(const string &in type, LocalSession@ session)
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
