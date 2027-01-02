// Minimal Openplanet doubles for tests/telemetry.mjs. Inspect the exact events
// handed to the serializer. Wire format is checked by validate-fixtures.mjs.
class vec3 { float x, y, z; }
class CGamePlayer {}
class Id { uint Value; }
class TestMap { string IdName = "map"; }
namespace Math {
    uint Max(uint a, uint b) { return a > b ? a : b; }
    int Max(int a, int b) { return a > b ? a : b; }
}
bool capture = true;
bool CaptureEnabled() { return capture; }
const bool Setting_ArchiveGhosts = false;
void warn(const string &in message) { throw(message); }
namespace RunGhost {
    void OnFinish(CapturedEvent@, PlayerObservation@, const string &in) { throw("Archiving is disabled"); }
}
uint serial;
string CreateUuidV4() { return "id-" + serial++; }
string OccurredAtUtc() { return ""; }
MapLandmarks@ ReadMapLandmarks() { return null; }
bool IsFinitePosition(const vec3 &in p) { return p.x == p.x; } // Reject the NaN test input.
array<CapturedEvent@> events;
class WebhookDelivery { void Enqueue(CapturedEvent@ event) { events.insertLast(event); } }
RoundTracker tracker(WebhookDelivery());
namespace Time { uint64 FrameCount; }
void tick() { Time::FrameCount++; tracker.Update(adapter.Observe()); }

void checkRespawns()
{
    if (events.length() != 4 || events[0].eventType != "round_start") throw("Invalid baseline or jump");
    if (events[0].entries[0].vehicle !is null) throw("Reported invalid coordinates");
    for (uint i = 1; i <= 3; i++) {
        if (events[i].eventType != "respawn") throw("Expected respawn");
        if (events[i].respawnOrigin !is null) throw("Invented origin for a jump");
        if ((events[i].vehicle !is null) != (i == 3)) throw("Reused destination");
    }
    if (events[3].vehicle.position.x != 42) throw("Wrong destination");
}

void checkEnd(uint time)
{
    auto event = events[events.length() - 1];
    if (event.eventType != "round_end" || event.durationMs != time) throw("Wrong end clock");
    if (event.entries.length() != 1)
        throw("Lost sparse roster or included another attempt");
    auto start = events[0].entries[1];
    if (event.entries[0].attemptId != start.attemptId || event.entries[0].player.playerId != start.player.playerId ||
        events[3].entry.attemptId != start.attemptId) throw("Lost player or attempt identity");
    if (start.vehicle.position.x != 0 || events[3].entry.vehicle !is null) throw("Leaked a vehicle snapshot");
    if (event.entries[0].vehicle.speedKmh != 80 || event.entries[0].vehicle.position.x != 77)
        throw("Stale end sample");
    if (events[3].vehicle.position.x != 42) throw("Mutated earlier sample");
}
