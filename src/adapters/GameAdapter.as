interface GameAdapter
{
    GameObservation@ Observe();
}

// A round keeps its original sequence even if a new Hot Seat roster takes over.
class EventSession
{
    string sessionId = CreateUuidV4();
    uint nextSequence;
}

class LocalSession
{
    EventSession@ events = EventSession();
    CGamePlayground@ playground;
    string mapUid;
    string mode;
    array<CGamePlayer@> racers;
    array<string> ids;

    void RetainPresent()
    {
        for (int i = int(racers.Length) - 1; i >= 0; i--) {
            bool present = false;
            for (uint p = 0; p < playground.Players.Length; p++) {
                if (racers[i] is playground.Players[p]) { present = true; break; }
            }
            if (!present) {
                racers.RemoveAt(i);
                ids.RemoveAt(i);
            }
        }
    }

    string PlayerId(CGamePlayer@ racer)
    {
        for (uint i = 0; i < racers.Length; i++) {
            if (racers[i] is racer) return ids[i];
        }
        string id = CreateUuidV4();
        racers.InsertLast(racer);
        ids.InsertLast(id);
        return id;
    }
}

LocalSession@ ObserveSession(LocalSession@ current, CGamePlayground@ playground, const string &in mapUid, const string &in mode)
{
    if (current is null || current.playground !is playground || current.mapUid != mapUid ||
        (mode.Length > 0 && current.mode.Length > 0 && current.mode != mode)) {
        @current = LocalSession();
        @current.playground = playground;
        current.mapUid = mapUid;
    }
    if (mode.Length > 0) current.mode = mode;
    current.RetainPresent();
    return current;
}

// Only adapters know how to identify an attempt. Slots can move and IDs can
// be reused, so compare the original player object as well as the two values.
class DriverAttempt
{
    private CGamePlayer@ driver;
    private uint id;
    private uint start;

    DriverAttempt(CGamePlayer@ player, uint playerId, uint startTime)
    {
        @driver = player;
        id = playerId;
        start = startTime;
    }

    bool Matches(const DriverAttempt@ other) const
    {
        return other !is null && driver is other.driver && id == other.id && start == other.start;
    }
}

// A delayed press can precede the roster. Discard it if the ID gets reused.
LaunchThrottle@ ThrottleFor(array<LaunchThrottle@>@ players, CGamePlayer@ driver, uint id)
{
    uint slot = 0;
    while (slot < players.Length && players[slot].playerId != id) slot++;
    if (slot < players.Length && players[slot].driver is driver) return players[slot];
    LaunchThrottle@ input = LaunchThrottle();
    @input.driver = driver;
    input.playerId = id;
    if (slot == players.Length) players.InsertLast(input);
    else @players[slot] = input;
    return input;
}

#if TMNEXT
void CaptureVehicle(PlayerObservation@ state, CSmScriptPlayer@ driver, bool racing)
#elif TURBO
void CaptureVehicle(PlayerObservation@ state, CTrackManiaPlayer@ driver, bool racing)
#endif
{
    // A missing position must not suppress valid speed or counter readings.
    if (racing) {
        DrivingSample@ sample = DrivingSample();
        @state.driving = sample;
        try { sample.flyingMs = int(driver.FlyingDuration); } catch {}
        try { sample.skiddingMs = int(driver.SkiddingDuration); } catch {}
        try { sample.flyingMeters = driver.FlyingDistance; } catch {}
        try { sample.skiddingMeters = driver.SkiddingDistance; } catch {}
    }
    try {
        uint speed = driver.DisplaySpeed;
        if (racing) state.driving.speedKmh = int(speed);
        vec3 position = driver.Position;
        if (!IsFinitePosition(position)) return;
        VehicleSnapshot@ vehicle = VehicleSnapshot();
        vehicle.speedKmh = speed;
        vehicle.position = position;
        @state.vehicle = vehicle;
    } catch {}
}

GameAdapter@ CreateGameAdapter()
{
#if TMNEXT
    return NextGameAdapter();
#elif TURBO
    return TurboGameAdapter();
#else
    return null;
#endif
}

// Only read geometry when the tracker is about to emit a start. A failed
// read must not publish a partial list or interrupt the round.
MapLandmarks@ ReadMapLandmarks()
{
    try {
#if TMNEXT
        return ReadNextLandmarks(cast<CSmArenaClient>(GetApp().CurrentPlayground));
#elif TURBO
        return ReadTurboLandmarks(cast<CTrackManiaNetwork>(GetApp().Network));
#endif
    } catch {
        warn("[detect] Could not read map landmarks for this start.");
    }
    return null;
}

string AdapterGameName()
{
#if TMNEXT
    return "next";
#else
    return "turbo";
#endif
}

// Both games expose Difficulty as an unnamed enum in this order:
// White, Green, Blue, Red, Black, Custom. Other values are unavailable/unknown.
string MapDifficultyLevel(uint difficulty)
{
    switch (difficulty) {
        case 0: return "white";
        case 1: return "green";
        case 2: return "blue";
        case 3: return "red";
        case 4: return "black";
        case 5: return "custom";
    }
    return "";
}

// Turbo reports the Trackmania map-type prefix with inconsistent
// capitalisation (for example TrackMania\Race and Trackmania\Race). Both games
// emit the canonical TrackMania\ prefix; suffixes and other values stay raw.
const string MAP_TYPE_PREFIX = "TrackMania\\";

string NormalizeMapType(const string &in mapType)
{
    int prefixLength = MAP_TYPE_PREFIX.Length;
    if (mapType.Length < prefixLength) return mapType;
    if (mapType.SubStr(0, prefixLength).ToLower() != MAP_TYPE_PREFIX.ToLower()) return mapType;
    return MAP_TYPE_PREFIX + mapType.SubStr(prefixLength);
}
