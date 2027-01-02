// The Trackmania Next objects that src/ reads, plus MLFeed and VehicleState.
// Class and field names match dev/api/next.json, which run.mjs checks.
namespace SGamePlaygroundUIConfig { enum EUISequence { Playing, EndRound } }
namespace CSmScriptPlayer { enum ESpawnStatus { Spawned, NotSpawned } }
namespace CTrackManiaNetworkServerInfo { enum EGameMode_Script { Script, TimeAttack, Rounds, Laps, Cup, Team, Stunts } }
class CSmScriptPlayer
{
    int StartTime, CurrentRaceTime;
    uint CurrentRaceRespawns, DisplaySpeed;
    bool IsEntityStateAvailable = true;
    vec3 Position(32, 8, 64);
    CSmScriptPlayer::ESpawnStatus SpawnStatus;
    array<uint> RaceWaypointTimes;
}
class CTrackManiaPlayerInfo { MwId Id; string Name, Login; }
class CSmPlayer : CGamePlayer { CTrackManiaPlayerInfo@ User = CTrackManiaPlayerInfo(); CSmScriptPlayer@ ScriptAPI = CSmScriptPlayer(); }
class CGameTerminal
{
    SGamePlaygroundUIConfig::EUISequence UISequence_Current;
    CSmPlayer@ GUIPlayer, ControlledPlayer;
}
class CGameScriptMapWaypoint { bool IsFinish, IsMultiLap; }
class CGameScriptMapSpawn {}
class CGameScriptMapLandmark { vec3 Position; CGameScriptMapSpawn@ PlayerSpawn; CGameScriptMapWaypoint@ Waypoint; }
class CSmArena { array<CGameScriptMapLandmark@> MapLandmarks; }
class CGamePlayground { array<CGamePlayer@> Players; array<CGameTerminal@> GameTerminals = {CGameTerminal()}; }
class CSmArenaClient : CGamePlayground { CSmArena@ Arena = CSmArena(); }
class CGamePlaygroundClientScriptAPI { bool IsServerOrSolo = true; }
class CTrackManiaNetworkServerInfo { string CurGameModeStr, CurScriptRelName; CTrackManiaNetworkServerInfo::EGameMode_Script CurGameMode_Script; }
class CGameCtnNetwork { CGamePlaygroundClientScriptAPI@ PlaygroundClientScriptAPI = CGamePlaygroundClientScriptAPI(); }
class CTrackManiaNetwork : CGameCtnNetwork { CTrackManiaNetworkServerInfo@ ServerInfo = CTrackManiaNetworkServerInfo(); }
class CGameCtnChallenge
{
    string MapName = "Example Map", IdName = "ExampleMapUid", AuthorNickName = "Mapper", CollectionName = "Stadium", MapType = "Trackmania\\TM_Race";
    uint Difficulty = 2, TMObjective_AuthorTime = 25000, TMObjective_GoldTime = 28000, TMObjective_SilverTime = 32000, TMObjective_BronzeTime = 40000;
    bool TMObjective_IsLapRace;
}

// Replay saves. The game owns each ghost and task until the plugin releases it.
int held;
array<CWebServicesTaskResult@> saves;
bool saveRefused;
void CheckReleased() { if (held != 0) throw("Unreleased game objects: " + held); }
class CTmRaceResultNod { uint Time, NbRespawns; array<uint> Checkpoints; }
class CGameGhostScript { MwId Id; CTmRaceResultNod@ Result = CTmRaceResultNod(); }
class CWebServicesTaskResult { MwId Id; bool IsProcessing = true, HasSucceeded; string path; }
class CGameDataFileManagerScript
{
    void Ghost_Release(MwId) { held--; }
    void TaskResult_Release(MwId) { held--; }
    CWebServicesTaskResult@ Replay_Save(const string &in path, CGameCtnChallenge@, CGameGhostScript@)
    {
        if (saveRefused) throw("save refused");
        CWebServicesTaskResult task;
        task.path = "game/Replays\\" + path;
        saves.insertLast(task);
        held++;
        return task;
    }
}
class CGamePlaygroundScript { string ServerModeName; }
class CSmArenaRulesMode : CGamePlaygroundScript
{
    CGameDataFileManagerScript@ DataFileMgr = CGameDataFileManagerScript();
    CGameGhostScript@ Ghost_RetrieveFromPlayer(CSmScriptPlayer@ driver)
    {
        if (ghostMissing) return null;
        CGameGhostScript ghost;
        ghost.Result.Time = driver.RaceWaypointTimes[driver.RaceWaypointTimes.length() - 1] + ghostLate;
        ghost.Result.NbRespawns = driver.CurrentRaceRespawns + ghostRespawns;
        ghost.Result.Checkpoints = driver.RaceWaypointTimes;
        ghost.Result.Checkpoints[0] += ghostSplit;
        ghost.Result.Checkpoints.resize(ghost.Result.Checkpoints.length() + ghostExtra);
        if (ghostEmpty) @ghost.Result = null;
        held++;
        return ghost;
    }
}
// Ways in which the ghost can belong to another run.
uint ghostLate, ghostRespawns, ghostSplit, ghostExtra;
bool ghostMissing, ghostEmpty;
namespace Permissions {
    bool allowed = true;
    bool CreateLocalReplay() { return allowed; }
    bool OpenReplayEditor() { return allowed; }
    bool PlayAgainstReplay() { return allowed; }
}

class CTrackMania : CGameCtnApp
{
    CTrackMania() { @CurrentPlayground = CSmArenaClient(); @Network = CTrackManiaNetwork(); }
    CGameCtnChallenge@ RootMap = CGameCtnChallenge();
    CGamePlayer@ GameScene = CGamePlayer();
    CGamePlaygroundScript@ PlaygroundScript = CSmArenaRulesMode();
}
CTrackMania app;
CGameCtnApp@ GetApp() { return app; }

// One scenario car covers the engine player, its vehicle and its MLFeed record.
class Car
{
    CSmPlayer@ player = CSmPlayer();
    CSmScriptPlayer@ script = player.ScriptAPI;
    MLFeed::Feed@ feed = MLFeed::Feed();
    VehicleState::Vis@ vis = VehicleState::Vis();
}
namespace VehicleState {
    class State { float InputGasPedal; }
    class Vis { State@ AsyncState = State(); }
    Vis@ GetVis(CGamePlayer@, CSmPlayer@ p)
    {
        for (uint i = 0; i < cars.length(); i++) if (cars[i].player is p) return cars[i].vis;
        return null;
    }
    void ViewingPlayerState() {}
}
// MLFeed counts waypoints: every checkpoint, each lap line and the finish.
// CPCount excludes the lap line, so one lap has CPCount + 1 waypoints.
// https://github.com/XertroV/tm-mlfeed-race-data/blob/master/src/MLFeed_ExportShared.as
namespace MLFeed {
    enum SpawnStatus { Spawned, NotSpawned }
    class Feed {
        bool IsFinished, PlayerIsRacing = true;
        SpawnStatus SpawnStatus;
        int CurrentRaceTime, LastCpTime, CpCount, FinishTime, LastTheoreticalCpTime, TimeLostToRespawns;
        uint SpawnIndex, StartTime, CurrentLap;
        string Login, WebServicesUserId;
        MwId LoginMwId;
    }
    class Data {
        uint CPCount, LapCount = 1;
        bool missing; // Every driver.
        Feed@ GetPlayer_V4(const string &in name)
        {
            for (uint i = 0; i < cars.length() && !missing; i++) if (cars[i].player.User.Name == name) return cars[i].feed;
            return null;
        }
    }
    Data data;
    Data@ GetRaceData_V4() { return data; }
}

// Names and commands for scenarios.
CGameCtnChallenge@ map = app.RootMap;
CSmArenaClient@ playground = cast<CSmArenaClient>(app.CurrentPlayground);
CSmArenaRulesMode@ rules = cast<CSmArenaRulesMode>(app.PlaygroundScript);
CGamePlaygroundScript@ script = app.PlaygroundScript;
CTrackManiaNetworkServerInfo@ server = cast<CTrackManiaNetwork>(app.Network).ServerInfo;
MLFeed::Data@ race = MLFeed::data;
CGameTerminal@ terminal = playground.GameTerminals[0];
array<Car@> cars;

void SetGameClock()
{
    for (uint i = 0; i < cars.length(); i++) {
        cars[i].script.CurrentRaceTime = frame - cars[i].script.StartTime;
        cars[i].feed.CurrentRaceTime = frame - int(cars[i].feed.StartTime);
    }
}
void Join()
{
    Car car;
    uint id = cars.length() + 1;
    car.player.User.Name = "Driver " + id;
    car.player.User.Login = car.feed.Login = "driver-" + id;
    car.player.User.Id.Value = car.feed.LoginMwId.Value = id;
    if (cars.isEmpty()) @terminal.GUIPlayer = @terminal.ControlledPlayer = car.player;
    cars.insertLast(car);
    playground.Players.insertLast(car.player);
}
void Gate(float z, bool spawn, bool finish, bool lap)
{
    CGameScriptMapLandmark mark;
    mark.Position = vec3(32, 8, z);
    if (spawn) @mark.PlayerSpawn = CGameScriptMapSpawn();
    else {
        @mark.Waypoint = CGameScriptMapWaypoint();
        mark.Waypoint.IsFinish = finish;
        mark.Waypoint.IsMultiLap = lap;
    }
    playground.Arena.MapLandmarks.insertLast(mark);
}
void Track(uint laps, uint checkpoints)
{
    map.TMObjective_IsLapRace = laps > 0;
    race.LapCount = Math::Max(uint(1), laps);
    race.CPCount = checkpoints;
    playground.Arena.MapLandmarks.resize(0);
    Gate(64, true, false, false);
    for (uint i = 0; i < checkpoints; i++) Gate(128 * (i + 1), false, false, false);
    Gate(512, false, true, laps > 0);
}
// The next timer starts in 100 ms, from any state.
void Countdown()
{
    for (uint i = 0; i < cars.length(); i++) {
        ScriptCountdown(i, frame + 100);
        FeedCountdown(i, frame + 100);
    }
}
// The game and MLFeed can switch to a new attempt at different times.
void ScriptCountdown(uint i, int start)
{
    cars[i].script.StartTime = start;
    cars[i].script.CurrentRaceRespawns = 0;
    cars[i].script.RaceWaypointTimes.resize(0);
    SetGameClock();
}
void FeedCountdown(uint i, int start)
{
    auto feed = cars[i].feed;
    feed.SpawnIndex++;
    feed.StartTime = start;
    feed.CpCount = feed.LastCpTime = 0;
    feed.CurrentLap = 1;
    feed.IsFinished = false;
    feed.PlayerIsRacing = true;
    SetGameClock();
}
void Go() {}
void Checkpoint(uint i, uint time)
{
    auto feed = cars[i].feed;
    feed.LastCpTime = time;
    feed.CpCount++;
    feed.CurrentLap = feed.CpCount / (race.CPCount + 1) + 1;
    cars[i].script.RaceWaypointTimes.insertLast(time);
}
void Lap(uint i, uint time) { Checkpoint(i, time); }
void Finish(uint i, uint time)
{
    Checkpoint(i, time);
    cars[i].feed.FinishTime = time;
    cars[i].feed.IsFinished = true;
}
void Results() { for (uint i = 0; i < cars.length(); i++) cars[i].feed.PlayerIsRacing = false; }
void Leave() { @app.CurrentPlayground = null; }
void Throttle(uint i, float pedal) { cars[i].vis.AsyncState.InputGasPedal = pedal; }
void Move(uint i, float x, uint speed) { cars[i].script.Position.x = x; cars[i].script.DisplaySpeed = speed; }
void Respawn(uint i, uint times) { cars[i].script.CurrentRaceRespawns += times; }
// The engine recreates the player with the same ID, name and timer.
void Replace(uint i)
{
    CSmPlayer player;
    @player.User = cars[i].player.User;
    @player.ScriptAPI = cars[i].script;
    @playground.Players[playground.Players.findByRef(cars[i].player)] = player;
    @cars[i].player = player;
}
void Hide(uint i) { cars[i].script.IsEntityStateAvailable = false; }
void Show(uint i) { cars[i].script.IsEntityStateAvailable = true; }
void Campaign() { script.ServerModeName = "TM_Campaign_Local"; }
// The game finishes writing the oldest replay that the plugin asked for.
void Saved(const string &in bytes)
{
    auto task = saves[0];
    saves.removeAt(0);
    task.IsProcessing = false;
    task.HasSucceeded = bytes.Length > 0;
    if (task.HasSucceeded) IO::files[task.path] = bytes;
}
