// The Trackmania Turbo objects that src/ reads. Class and field names match
// dev/api/turbo.json, which run.mjs checks.
namespace CGamePlaygroundUIConfig { enum EUISequence { Playing, EndRound, Menu } }
namespace CTrackManiaPlayer { enum ERaceState { BeforeStart, Running, Finished, Eliminated } }
class CGamePlaygroundUIConfig { CGamePlaygroundUIConfig::EUISequence UISequence; }
class CGamePlaygroundUIConfigMgr { CGamePlaygroundUIConfig@ LocalPlayerConfig = CGamePlaygroundUIConfig(); }
class CGamePlaygroundScript
{
    uint Now;
    string ServerModeName, IdName;
    CGamePlaygroundUIConfigMgr@ UIManager = CGamePlaygroundUIConfigMgr();
    string Dbg_DumpDeclareForVariables(CGamePlaygroundUIConfig@, bool)
    {
        if (dumpFails) throw("dump failed");
        return Dump("netread", netread) + Dump("netwrite", netwrite) + extraDump;
    }
}
class CPlugFileTextScript { string IdName; }
class CTrackManiaRaceRules
{
    vec3 MapStartLinePos(32, 8, 64);
    array<vec3> MapCheckpointPos, MapFinishLinePos;
    uint MapNbLaps = 1;
    bool EnableBonusEvents, UiStuntsMode, EnableCheckpointBonus, EnableUniqueCamera, EnableCollisions, EnableScaleCar;
    CPlugFileTextScript@ Script;
}
class CGameCtnNetwork {}
class CTrackManiaNetwork : CGameCtnNetwork { CTrackManiaRaceRules@ TmRaceRules = CTrackManiaRaceRules(); }
class CTmRaceResultNod { int Time = -1, NbRespawns; array<int> Checkpoints; }
class CTrackManiaPlayer : CGamePlayer
{
    MwId Id;
    bool EnableOnlineMode, AutoPilotEnabled, IsSpawned = true;
    CTrackManiaPlayer::ERaceState RaceState;
    uint RaceStartTime, CurLapIndex, CurCheckpointRaceTime, NbRespawns, DisplaySpeed;
    vec3 Position(32, 8, 64);
    string Name, Login;
    float InputGasPedal;
    CTmRaceResultNod@ CurRace = CTmRaceResultNod(), CurLap = CTmRaceResultNod();
}
class CGameTerminal {}
class CGamePlayground { array<CGamePlayer@> Players; array<CGameTerminal@> GameTerminals = {CGameTerminal()}; }
class CGameCtnChallenge
{
    string MapName = "Example Map", IdName = "ExampleMapUid", AuthorNickName = "Mapper", CollectionName = "Stadium", MapType = "Trackmania\\TM_Race";
    uint Difficulty = 2, TMObjective_NbLaps, TMObjective_AuthorTime = 25000, TMObjective_GoldTime = 28000, TMObjective_SilverTime = 32000, TMObjective_BronzeTime = 40000;
    bool TMObjective_IsLapRace;
}
class CGameMenu { string IdName; }
class CGameCtnCampaign {}
class CGameManiaPlanet : CGameCtnApp
{
    CGameManiaPlanet() { @CurrentPlayground = CGamePlayground(); @Network = CTrackManiaNetwork(); }
    CGameCtnChallenge@ Challenge = CGameCtnChallenge();
    CGamePlaygroundScript@ PlaygroundScript = CGamePlaygroundScript();
    array<CGameMenu@> ActiveMenus;
    CGameCtnCampaign@ CurrentCampaign;
}
CGameManiaPlanet app;
CGameCtnApp@ GetApp() { return app; }

// The mode script's UI variables. Scenarios set netread.X and netwrite.X.
dictionary netread, netwrite;
string extraDump;
bool dumpFails;
string Dump(const string &in name, dictionary &in values)
{
    string text = name + ":\n";
    auto keys = values.getKeys();
    for (uint i = 0; i < keys.length(); i++) {
        string value = string(values[keys[i]]);
        text += i + ": " + (value.StartsWith("\"") ? "Text " : "Integer ") + keys[i] + " = " + value + "\n";
    }
    return text;
}

// Names and commands for scenarios.
namespace State {
    const CTrackManiaPlayer::ERaceState BeforeStart = CTrackManiaPlayer::ERaceState::BeforeStart;
    const CTrackManiaPlayer::ERaceState Running = CTrackManiaPlayer::ERaceState::Running;
    const CTrackManiaPlayer::ERaceState Eliminated = CTrackManiaPlayer::ERaceState::Eliminated;
}
CGameCtnChallenge@ map = app.Challenge;
CGamePlayground@ playground = app.CurrentPlayground;
CTrackManiaRaceRules@ rules = cast<CTrackManiaNetwork>(app.Network).TmRaceRules;
CGamePlaygroundScript@ script = app.PlaygroundScript;
CGamePlaygroundUIConfig@ ui = script.UIManager.LocalPlayerConfig;
array<CTrackManiaPlayer@> cars;

void CheckReleased() {}
void SetGameClock() { script.Now = frame; }
void Join()
{
    CTrackManiaPlayer car;
    car.Id.Value = cars.length() + 1;
    car.Name = "Driver " + car.Id.Value;
    car.Login = "driver-" + car.Id.Value;
    cars.insertLast(car);
    playground.Players.insertLast(car);
}
void Track(uint laps, uint checkpoints)
{
    map.TMObjective_IsLapRace = laps > 0;
    map.TMObjective_NbLaps = laps;
    rules.MapCheckpointPos.resize(0);
    for (uint i = 0; i < checkpoints; i++) rules.MapCheckpointPos.insertLast(vec3(32, 8, 128 * (i + 1)));
    rules.MapFinishLinePos = array<vec3> = {vec3(32, 8, 512)};
}
// The next timer starts in 100 ms, from any state.
void Countdown()
{
    ui.UISequence = CGamePlaygroundUIConfig::EUISequence::Playing;
    for (uint i = 0; i < cars.length(); i++) {
        cars[i].RaceState = CTrackManiaPlayer::ERaceState::BeforeStart;
        cars[i].RaceStartTime = frame + 100;
        cars[i].CurLapIndex = 1;
        cars[i].NbRespawns = cars[i].CurCheckpointRaceTime = 0;
        @cars[i].CurRace = CTmRaceResultNod();
        @cars[i].CurLap = CTmRaceResultNod();
    }
}
void Go() { for (uint i = 0; i < cars.length(); i++) cars[i].RaceState = CTrackManiaPlayer::ERaceState::Running; }
void Checkpoint(uint i, uint time)
{
    cars[i].CurCheckpointRaceTime = time;
    cars[i].CurRace.Checkpoints.insertLast(int(time));
    cars[i].CurLap.Checkpoints.insertLast(int(time));
}
void Lap(uint i, uint time)
{
    Checkpoint(i, time);
    @cars[i].CurLap = CTmRaceResultNod();
    cars[i].CurLapIndex++;
}
void Finish(uint i, uint time)
{
    Checkpoint(i, time);
    cars[i].CurLapIndex++;
    cars[i].CurRace.Time = time;
    cars[i].RaceState = CTrackManiaPlayer::ERaceState::Finished;
}
void Results() { ui.UISequence = CGamePlaygroundUIConfig::EUISequence::Menu; }
void Leave() { @app.CurrentPlayground = null; }
void Throttle(uint i, float pedal) { cars[i].InputGasPedal = pedal; }
void Move(uint i, float x, uint speed) { cars[i].Position.x = x; cars[i].DisplaySpeed = speed; }
void Respawn(uint i, uint times) { cars[i].NbRespawns += times; }
// The engine recreates the player with the same ID and timer.
void Replace(uint i)
{
    CTrackManiaPlayer car = cars[i];
    @playground.Players[playground.Players.findByRef(cars[i])] = car;
    @cars[i] = car;
}
void Hide(uint i) { cars[i].IsSpawned = false; }
void Show(uint i) { cars[i].IsSpawned = true; }

void Campaign() { script.ServerModeName = "TMC_Campaign"; }
void Arcade()
{
    script.ServerModeName = "TMC_LocalArcade";
    netread = dictionary = {{"Net_NbPlayers", "1"}, {"Net_GamePhase", "0"}, {"Net_Credits_Count", "2"}, {"LibTMC_ScoresTable_NewScoreIndex", "-1"}};
    netwrite = dictionary = {{"LibTMC_ScoresTable_NewNameTrigger", "0"}};
}
void HotSeat()
{
    script.ServerModeName = "TMC_HotSeat";
    netread = dictionary = {{"Net_NbPlayers", "1"}, {"Net_NbPlayer", "2"}, {"Net_GamePhase", "0"}, {"Net_GamePhaseUIUpdate", "1"}, {"Net_CurPlayerIndex", "0"}, {"Net_CurPlayerUpdate", "1"}};
    netwrite = dictionary = {{"LibTMC_ScoresTable_NewNameTrigger", "0"}};
}
// Turbo keeps its Arcade ghosts per profile, with an index.
const string PROFILE = "00000000-0000-4000-8000-000000000001/MapsGhosts/";
void SaveIndex(const string &in bytes) { SaveFile(PROFILE + "FileList.Gbx", bytes); }
void SaveGhost(const string &in name, const string &in bytes) { SaveFile(PROFILE + name, bytes); }
// The player types a name and confirms it.
void Confirm(const string &in name)
{
    netwrite["LibTMC_ScoresTable_NewName"] = "\"" + name + "\"";
    netwrite["LibTMC_ScoresTable_NewNameTrigger"] = "" + (parseInt(string(netwrite["LibTMC_ScoresTable_NewNameTrigger"])) + 1);
}
// A whole run with one intermediate checkpoint, finished now.
void Drive(uint split, uint time)
{
    Countdown();
    Go();
    Checkpoint(0, split);
    Finish(0, time);
    cars[0].RaceStartTime = frame - time;
}
void TurnTo(uint slot)
{
    netread["Net_CurPlayerIndex"] = "" + slot;
    netread["Net_CurPlayerUpdate"] = "" + (parseInt(string(netread["Net_CurPlayerUpdate"])) + 1);
}
