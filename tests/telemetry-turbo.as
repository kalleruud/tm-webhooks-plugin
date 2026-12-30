namespace CGamePlaygroundUIConfig { enum EUISequence { Playing, EndRound, Menu } }
namespace CTrackManiaPlayer { enum ERaceState { BeforeStart, Running, Finished, Eliminated } }
class CGamePlaygroundUIConfig { CGamePlaygroundUIConfig::EUISequence UISequence; }
class Ui { CGamePlaygroundUIConfig LocalPlayerConfig; }
namespace Time { uint Now; }
class CGamePlaygroundScript {
    uint Now;
    Ui UIManager;
    string ServerModeName;
    string Dbg_DumpDeclareForVariables(CGamePlaygroundUIConfig@, bool) { return ""; }
}
class Rules {}
class CTrackManiaNetwork { Rules TmRaceRules; }
string TurboSecretModeType(Rules@, string) { return ""; }
int credits = 2;
bool ReadTurboUiInteger(string, string, string key, int &out value)
{
    value = key == "Net_Credits_Count" ? credits : 1;
    return true;
}
bool ReadTurboUiText(string, string, string, string &out) { return false; }
class Race { array<int> Checkpoints; int Time; }
class CTrackManiaPlayer : CGamePlayer {
    Id Id;
    bool EnableOnlineMode, AutoPilotEnabled, IsSpawned = true;
    CTrackManiaPlayer::ERaceState RaceState;
    uint RaceStartTime = 100, CurLapIndex, CurCheckpointRaceTime, NbRespawns = 2, DisplaySpeed;
    uint FlyingDuration, SkiddingDuration;
    float FlyingDistance, SkiddingDistance;
    vec3 Position;
    string Name, Login;
    float InputGasPedal;
    Race CurRace, CurLap;
}
class CGamePlayground { array<CTrackManiaPlayer> Players(2); array<int> GameTerminals(2); }
class CGameManiaPlanet {
    CGamePlayground CurrentPlayground;
    CTrackManiaNetwork Network;
    TestMap Challenge;
    CGamePlaygroundScript PlaygroundScript;
    array<TestMap> ActiveMenus;
}
CGameManiaPlanet app;
CGameManiaPlanet@ GetApp() { return app; }
MapSnapshot@ ReadTurboMap(CGameManiaPlanet@) { return MapSnapshot(); }
string TurboLocalModeName(CGameManiaPlanet@, bool, string)
{
    return app.PlaygroundScript.ServerModeName == "TMC_LocalArcade" ? "arcade" : "split-screen";
}
ModeSnapshot@ ReadTurboMode(CGameManiaPlanet@, string name)
{
    ModeSnapshot mode;
    mode.name = name;
    return mode;
}
string TurboModeHint(string) { return ""; }
TurboGameAdapter adapter;

void main()
{
    auto a = app.CurrentPlayground.Players[0];
    auto b = app.CurrentPlayground.Players[1];
    a.Position.x = float(parseFloat("nan"));
    b.Id.Value = 1;
    tick();
    a.RaceState = b.RaceState = CTrackManiaPlayer::ERaceState::Running;
    app.PlaygroundScript.Now = 110;
    tick();
    b.NbRespawns = 5;
    b.Position.x = 42;
    tick();
    checkRespawns();
    a.Position.x = 0;
    a.IsSpawned = false;
    b.Position.x = 77;
    b.DisplaySpeed = 80;
    app.PlaygroundScript.Now = 148;
    app.PlaygroundScript.UIManager.LocalPlayerConfig.UISequence = CGamePlaygroundUIConfig::EUISequence::Menu;
    tick();
    checkEnd(48);

    app.CurrentPlayground.Players.resize(1);
    hotSeatScore(false);
    hotSeatScore(true);

    arcadeEnd(false);
    arcadeEnd(true);
}

// A credit can arrive after the timer stops and the original car disappears.
void arcadeEnd(bool reset)
{
    auto a = app.CurrentPlayground.Players[0];
    app.PlaygroundScript.UIManager.LocalPlayerConfig.UISequence = CGamePlaygroundUIConfig::EUISequence::Playing;
    app.PlaygroundScript.ServerModeName = "TMC_LocalArcade";
    a.RaceState = CTrackManiaPlayer::ERaceState::BeforeStart;
    a.RaceStartTime = reset ? 600 : 400;
    a.CurRace.Checkpoints.resize(0);
    tick();
    a.RaceState = CTrackManiaPlayer::ERaceState::Running;
    app.PlaygroundScript.Now = a.RaceStartTime + 10;
    tick();
    app.PlaygroundScript.UIManager.LocalPlayerConfig.UISequence = CGamePlaygroundUIConfig::EUISequence::Menu;
    app.PlaygroundScript.Now = a.RaceStartTime + 20;
    tick();
    if (!tracker.running) throw("Closed before credit confirmation");
    credits--;
    Time::Now += 120;
    app.PlaygroundScript.Now += 120;
    if (reset) {
        a.RaceState = CTrackManiaPlayer::ERaceState::BeforeStart;
        a.RaceStartTime += 500;
    }
    a.DisplaySpeed = 12;
    tick();
    auto end = events[events.length() - 1];
    if (end.endReason != "aborted" || end.durationMs != 20)
        throw("Lost Arcade ending time or included credit delay");
    if (reset ? !end.entries.isEmpty() : end.entries[0].vehicle.speedKmh != 12)
        throw("Reused an old Arcade sample");
}

void hotSeatScore(bool handover)
{
    auto a = app.CurrentPlayground.Players[0];
    a.CurRace.Checkpoints.resize(0);
    app.PlaygroundScript.UIManager.LocalPlayerConfig.UISequence = CGamePlaygroundUIConfig::EUISequence::Playing;
    a.RaceState = CTrackManiaPlayer::ERaceState::BeforeStart;
    a.RaceStartTime = handover ? 300 : 200;
    tick();
    a.IsSpawned = true;
    a.DisplaySpeed = 510;
    a.RaceState = CTrackManiaPlayer::ERaceState::Running;
    app.PlaygroundScript.Now = a.RaceStartTime - 1;
    tick();
    app.PlaygroundScript.Now = a.RaceStartTime + 1;
    a.DisplaySpeed = handover ? 100 : 432;
    a.Position.x = float(parseFloat("nan"));
    a.FlyingDuration = 30;
    tick();
    a.Position.x = 0;
    a.NbRespawns++;
    a.DisplaySpeed = 80;
    a.FlyingDuration = 40;
    tick();
    a.FlyingDuration = 45;
    tick();
    TurboHotSeatCapture hotSeat(tracker.delivery);
    @hotSeat.session = tracker.session;
    hotSeat.players.insertLast(HotSeatPlayer());
    hotSeat.players[0].id = tracker.tracked[0].entry.player.playerId;
    a.CurRace.Checkpoints.resize(1);
    a.CurRace.Time = 50;
    app.PlaygroundScript.Now = a.RaceStartTime + 50;
    a.DisplaySpeed = 115;
    a.RaceState = CTrackManiaPlayer::ERaceState::Finished;
    auto finish = adapter.Observe();
    tracker.Update(finish);
    auto stats = events[events.length() - 1].statistics;
    if (stats is null || stats.peak.speedKmh != (handover ? 100 : 432) || stats.airTimeMs != 5)
        throw("Lost speed without a position or included countdown, respawn or finish");
    if (handover) finish.playerStates[0].player.playerId = CreateUuidV4();
    hotSeat.AfterRound(tracker, finish);
    auto score = events[events.length() - 1];
    if (score.eventType != "score" || score.playerId != hotSeat.players[0].id || score.durationMs != 50 ||
        score.attemptIds[0] != tracker.tracked[0].entry.attemptId) throw("Wrong Hot Seat score owner");
    if (handover ? score.vehicle !is null : score.vehicle.speedKmh != 115) throw("Wrong Hot Seat sample");
}
