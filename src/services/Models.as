const string SCHEMA_VERSION = "1.1.0";
const string PLUGIN_NAME = "TM Webhooks";

class PlayerSnapshot
{
    uint playerIndex;
    uint gamePlayerId; // Internal only. Matches a launch to the frozen roster.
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
    PlayerSnapshot@ player;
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
    string sessionKey;
    string endReason = "unknown";
    array<PlayerSnapshot@> players;
    array<PlayerObservation@> playerStates;
    MapSnapshot@ map;
    ModeSnapshot@ mode;
}

class CapturedEvent
{
    string eventType;
    string eventId;
    string gameId;
    uint sequence;
    string occurredAt;
    uint durationMs;
    uint totalPlayers;
    PlayerSnapshot@ player;
    array<PlayerSnapshot@> players;
    MapSnapshot@ map;
    ModeSnapshot@ mode;
    uint checkpointIndex;
    uint checkpointLapIndex;
    uint lapNumber;
    int theoreticalDurationMs = -1;
    int lostMs = -1;
    string endReason;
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

    PendingWebhook(const string &in id, const string &in type, uint sequence, const string &in body)
    {
        eventId = id;
        eventType = type;
        eventSequence = sequence;
        payload = body;
    }
}
