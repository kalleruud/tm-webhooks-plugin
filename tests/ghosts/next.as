// Simulate a controlled local driver and an asynchronous game replay save.
string AdapterGameName() { return "next"; }
class CGameGhostScript { uint Id; Score@ Result = Score(); }
class CSmScriptPlayer
{
    uint CurrentRaceRespawns = 1;
    array<uint> RaceWaypointTimes = {12345, 32100};
}

class UserId { uint Value = 1; }
class UserInfo { UserId Id; string Login = "driver"; }
class CSmPlayer : CGamePlayer
{
    UserInfo@ User = UserInfo();
    CSmScriptPlayer@ ScriptAPI = CSmScriptPlayer();
}
class Terminal { CSmPlayer@ GUIPlayer, ControlledPlayer; }
class Playground { array<Terminal@> GameTerminals; }
class Challenge { string IdName = "track"; }
class CWebServicesTaskResult { uint Id; bool IsProcessing = true, HasSucceeded; }
class CGameDataFileManagerScript
{
    int ghostsReleased, tasksReleased;
    void Ghost_Release(uint id) { ghostsReleased++; }
    void TaskResult_Release(uint id) { tasksReleased++; }
    CWebServicesTaskResult@ Replay_Save(const string &in path, Challenge@ map, CGameGhostScript@ ghost)
    {
        return CWebServicesTaskResult();
    }
}
class CSmArenaRulesMode
{
    CGameDataFileManagerScript@ DataFileMgr = CGameDataFileManagerScript();
    CGameGhostScript@ Ghost_RetrieveFromPlayer(CSmScriptPlayer@ driver) { return CGameGhostScript(); }
}
class CTrackMania
{
    Challenge@ RootMap = Challenge();
    Playground@ CurrentPlayground = Playground();
    CSmArenaRulesMode@ PlaygroundScript = CSmArenaRulesMode();
}
CTrackMania app;
CTrackMania@ GetApp() { return app; }
namespace Permissions
{
    bool CreateLocalReplay() { return true; }
    bool OpenReplayEditor() { return true; }
    bool PlayAgainstReplay() { return true; }
}

void test()
{
    VerifyDelivery();
    RunGhost::SyncSettings();
    auto event = FinishEvent();
    auto state = DriverState();
    RunGhost::OnFinish(event, state, "track");
    check(RunGhost::saves.Length == 0, "ignore uncontrolled racer");
    Terminal terminal;
    @terminal.GUIPlayer = cast<CSmPlayer>(state.attempt.Driver());
    @terminal.ControlledPlayer = terminal.GUIPlayer;
    app.CurrentPlayground.GameTerminals.InsertLast(terminal);
    RunGhost::OnFinish(event, state, "track");
    RunGhost::Poll();
    check(RunGhost::saves.Length == 1, "pending Next save");
    auto save = RunGhost::saves[0];
    save.task.IsProcessing = false;
    save.task.HasSucceeded = true;
    IO::files[save.path] = load("replay");
    RunGhost::Poll();
    check(save.manager.tasksReleased == 1 && save.manager.ghostsReleased == 1 && RunGhost::saves.Length == 0,
        "release task and ghost once");
    check(string(IO::files["storage/Ghosts/attempt-finish.Replay.Gbx"]) == load("replay") &&
        RunGhost::uploads.Length == 0, "exact Next local-only copy");

    CGameGhostScript ghost;
    CSmScriptPlayer player;
    check(RunGhost::SameRun(ghost, player, 32100), "Next player ghost");
    check(!RunGhost::SameRun(ghost, player, 32101), "Next time mismatch");
    ghost.Result.NbRespawns++;
    check(!RunGhost::SameRun(ghost, player, 32100), "Next respawn mismatch");
    ghost.Result.NbRespawns--;
    ghost.Result.Checkpoints[0]++;
    check(!RunGhost::SameRun(ghost, player, 32100), "Next split mismatch");
    @ghost.Result = null;
    check(!RunGhost::SameRun(ghost, player, 32100), "Next missing result");
}
