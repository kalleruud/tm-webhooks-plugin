namespace SGamePlaygroundUIConfig { enum EUISequence { Playing } }
namespace CSmScriptPlayer { enum ESpawnStatus { Spawned, NotSpawned } }
class CSmScriptPlayer {
    int StartTime = 100, CurrentRaceTime;
    array<int> RaceWaypointTimes;
    uint CurrentRaceRespawns = 2, DisplaySpeed;
    bool IsEntityStateAvailable = true;
    uint FlyingDuration, SkiddingDuration;
    float FlyingDistance, SkiddingDistance;
    vec3 Position;
    CSmScriptPlayer::ESpawnStatus SpawnStatus;
}
class User { Id Id; string Name; }
class CSmPlayer : CGamePlayer { User User; CSmScriptPlayer ScriptAPI; }
class Terminal {
    SGamePlaygroundUIConfig::EUISequence UISequence_Current;
    CSmPlayer GUIPlayer, ControlledPlayer;
}
class CGamePlayground { array<CSmPlayer@> Players = {CSmPlayer(), CSmPlayer()}; array<Terminal> GameTerminals(2); }
class Api { bool IsServerOrSolo = true; }
class Network { Api PlaygroundClientScriptAPI; }
class Scene {}
class CTrackMania { CGamePlayground CurrentPlayground; TestMap RootMap; Scene GameScene; Network Network; }
string NextServerModeName(CTrackMania@) { return "local"; }
CTrackMania app;
CTrackMania@ GetApp() { return app; }
MapSnapshot@ ReadNextMap(CTrackMania@) { return MapSnapshot(); }
ModeSnapshot@ ReadNextMode(CTrackMania@, bool) { return null; }
namespace VehicleState {
    class Input { float InputGasPedal; }
    class Vis { Input AsyncState; }
    Vis vis;
    Vis@ GetVis(Scene@, CSmPlayer@) { return vis; }
}
namespace MLFeed {
    enum SpawnStatus { Spawned }
    class Feed {
        bool IsFinished, PlayerIsRacing = true;
        SpawnStatus SpawnStatus;
        int CurrentRaceTime = 10, LastCpTime, CpCount, FinishTime, LastTheoreticalCpTime, TimeLostToRespawns;
        uint SpawnIndex, StartTime = 100, NbRespawnsRequested, CurrentLap;
        string Login, WebServicesUserId;
        Id LoginMwId;
    }
    class Data {
        uint CPCount = 3, CPsToFinish = 4;
        Feed a, b;
        bool missing;
        Feed@ GetPlayer_V4(string name) {
            if (missing) return null;
            return name == "a" ? a : b;
        }
    }
    Data data;
    Data@ GetRaceData_V4() { return data; }
}
NextGameAdapter adapter;

// The press occurs while Next confirms a restart. A different player object
// can take over the same ID and start time before the new roster is frozen.
void delayedPress(bool replaceDriver)
{
    events.resize(0);
    VehicleState::vis.AsyncState.InputGasPedal = 0;
    app.CurrentPlayground.Players.resize(1);
    auto driver = app.CurrentPlayground.Players[0];
    driver.User.Name = "a";
    driver.ScriptAPI.SpawnStatus = CSmScriptPlayer::ESpawnStatus::Spawned;
    driver.ScriptAPI.CurrentRaceTime = 10;
    MLFeed::data.missing = false;
    auto feed = MLFeed::data.a;
    feed.IsFinished = false;
    feed.StartTime = driver.ScriptAPI.StartTime = replaceDriver ? 500 : 400;
    feed.SpawnIndex++;
    tick();
    // The script changes cars before MLFeed. Ignore the new pedal on the old attempt.
    driver.ScriptAPI.StartTime += 10;
    VehicleState::vis.AsyncState.InputGasPedal = 1;
    tick();
    if (events.length() != 1) throw("Restart pedal counted for the previous attempt");
    feed.SpawnIndex++;
    feed.StartTime = driver.ScriptAPI.StartTime;
    VehicleState::vis.AsyncState.InputGasPedal = 0;
    tick();
    driver.ScriptAPI.DisplaySpeed = 70;
    VehicleState::vis.AsyncState.InputGasPedal = 1;
    tick();
    if (replaceDriver) {
        @driver = CSmPlayer();
        @app.CurrentPlayground.Players[0] = driver;
        driver.User.Name = "a";
        driver.ScriptAPI.StartTime = feed.StartTime;
    }
    driver.ScriptAPI.DisplaySpeed = 42;
    tick();
    if (events.length() < 3 || events[2].eventType != "round_start") throw("Missing replacement round");
    if (replaceDriver) {
        if (events.length() != 3) throw("Transferred throttle across driver objects");
    } else if (events.length() != 4 || events[3].eventType != "first_throttle" ||
               events[3].vehicle.speedKmh != 70) throw("Lost delayed press sample");
    MLFeed::data.a.IsFinished = true;
    tick();
    MLFeed::data.missing = true;
    tick();
}

void main()
{
    auto a = app.CurrentPlayground.Players[0];
    auto b = app.CurrentPlayground.Players[1];
    a.User.Name = "a";
    b.User.Name = "b";
    a.ScriptAPI.Position.x = float(parseFloat("nan"));
    b.User.Id.Value = 1;
    MLFeed::data.b.Login = "b";
    MLFeed::data.b.LoginMwId.Value = 1;
    Setting_EndpointUrl = "";
    CSmPlayer duplicate;
    duplicate.User.Name = a.User.Name;
    duplicate.User.Id.Value = 2;
    app.CurrentPlayground.Players.insertLast(duplicate);
    auto visible = adapter.Observe().playerStates;
    if (visible.length() != 1 || visible[0].player.profileName != "b") throw("Ambiguous feed owner");
    app.CurrentPlayground.Players.resize(2);
    tick();
    Setting_EndpointUrl = "test";
    MLFeed::data.missing = true;
    tick();
    if (!events.isEmpty()) throw("Started without drivers");
    MLFeed::data.missing = false;
    b.ScriptAPI.CurrentRaceRespawns = NO_RESPAWN_COUNT;
    tick();
    MLFeed::data.missing = true;
    tick();
    MLFeed::data.missing = false;
    MLFeed::data.b.NbRespawnsRequested = 1;
    tick();
    if (events.length() != 1 || events[0].entries.length() != 2) throw("Lost roster or counted a request");
    MLFeed::data.b.LoginMwId.Value = 2;
    b.ScriptAPI.CurrentRaceRespawns = 5;
    tick();
    if (events.length() != 1) throw("Accepted a different login");
    MLFeed::data.b.LoginMwId.Value = 1;
    b.ScriptAPI.Position.x = 42;
    b.ScriptAPI.FlyingDuration = 100;
    b.ScriptAPI.DisplaySpeed = 210;
    tick();
    checkRespawns();
    a.ScriptAPI.DisplaySpeed = 500;
    b.ScriptAPI.FlyingDuration = 110;
    b.ScriptAPI.DisplaySpeed = 120;
    tick();
    b.ScriptAPI.CurrentRaceRespawns = NO_RESPAWN_COUNT;
    b.ScriptAPI.FlyingDuration = 120;
    tick();
    b.ScriptAPI.CurrentRaceRespawns = 5;
    b.ScriptAPI.FlyingDuration = 130;
    tick();
    // A stale count can recover to the previous high without a new respawn event.
    b.ScriptAPI.CurrentRaceRespawns = 4;
    b.ScriptAPI.FlyingDuration = 140;
    tick();
    b.ScriptAPI.CurrentRaceRespawns = 5;
    b.ScriptAPI.FlyingDuration = 150;
    tick();
    if (events.length() != 4) throw("Reported a respawn on counter recovery");
    b.ScriptAPI.RaceWaypointTimes.resize(4);
    b.ScriptAPI.DisplaySpeed = 300;
    tick();
    b.ScriptAPI.RaceWaypointTimes.resize(0);
    tick();
    a.ScriptAPI.Position.x = 0;
    MLFeed::data.b.IsFinished = true;
    MLFeed::data.b.CpCount = 1;
    tick();
    auto finish = events[events.length() - 1];
    if (finish.eventType != "finish" || finish.vehicle.speedKmh != 300 ||
        finish.statistics.peak.speedKmh != 210 || finish.statistics.airTimeMs != 10)
        throw("Mixed racers or included samples after the native finish");
    MLFeed::data.missing = true;
    a.ScriptAPI.StartTime = 200;
    a.ScriptAPI.CurrentRaceTime = 900;
    b.ScriptAPI.CurrentRaceTime = 50;
    b.ScriptAPI.Position.x = 77;
    b.ScriptAPI.DisplaySpeed = 80;
    tick();
    checkEnd(50);

    // In the next round the clock resets and neither car can be sampled.
    a.ScriptAPI.StartTime = b.ScriptAPI.StartTime = 300;
    MLFeed::data.a.StartTime = MLFeed::data.b.StartTime = 300;
    MLFeed::data.missing = false;
    tick();
    MLFeed::data.missing = true;
    a.ScriptAPI.SpawnStatus = CSmScriptPlayer::ESpawnStatus::NotSpawned;
    b.ScriptAPI.IsEntityStateAvailable = false;
    b.ScriptAPI.CurrentRaceTime = -1;
    tick();
    auto end = events[events.length() - 1];
    if (end.eventType != "round_end" || end.durationMs != 10) throw("Lost last valid clock");
    if (!end.entries.isEmpty()) throw("Reused a missing car");
    delayedPress(false);
    delayedPress(true);
}
