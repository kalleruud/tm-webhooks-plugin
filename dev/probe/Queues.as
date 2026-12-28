// Only the development plugin registers these callbacks. Read the game's
// queues in place. Never keep an event handle until Render or consume it.
namespace RaceProbe {
    const uint16 PhaseMarker = 0xffff; // reserved, outside the field ID range
    const uint8 Before = 1, MainLoop = 2, GameLoop = 3, After = 4, Physics = 5;
    uint64 watchId = 0;
    CGamePlayground@ queuePlayground;
    MemoryBuffer@ observations;
    bool queueFailure = false;

    void ResetQueues() {
        @queuePlayground = null;
        @observations = null;
    }

    void WatchQueues(uint64 id, uint8 phase) {
        // The first invocation can be synchronous with registration.
        yield();
        while (armed && id == watchId) {
            SampleQueues(phase);
            yield();
        }
    }

    void WatchBefore(uint64 id) { WatchQueues(id, Before); }
    void WatchMainLoop(uint64 id) { WatchQueues(id, MainLoop); }
    void WatchGameLoop(uint64 id) { WatchQueues(id, GameLoop); }
    void WatchAfter(uint64 id) { WatchQueues(id, After); }

    void Watch(Meta::RunContext context, CoroutineFuncUserdataUint64@ callback) {
        try { Meta::StartWithRunContext(context, callback, watchId); }
        catch { warn("[diagnostics] Unavailable queue timing context " + int(context)); }
    }

    void StartQueueWatches() {
        watchId++;
        queueFailure = false;
        Watch(Meta::RunContext::BeforeScripts, CoroutineFuncUserdataUint64(WatchBefore));
        Watch(Meta::RunContext::MainLoop, CoroutineFuncUserdataUint64(WatchMainLoop));
        Watch(Meta::RunContext::GameLoop, CoroutineFuncUserdataUint64(WatchGameLoop));
        Watch(Meta::RunContext::AfterScripts, CoroutineFuncUserdataUint64(WatchAfter));
    }

    void ReadQueues(CGameCtnApp@ app, uint8 phase) {
        auto net = cast<CTrackManiaNetwork>(app.Network);
        auto script = app.PlaygroundScript;
#if TURBO
        auto rules = cast<CTrackManiaRaceRules>(script);
#endif
#if TMNEXT
        auto rules = cast<CSmArenaRulesMode>(script);
#endif
        if (rules is null)
            Section(RaceEventClass, "GetApp().PlaygroundScript.PendingEvents", script is null ? Missing : WrongClass);
#if TURBO
        else Queue_CTrackManiaRaceRules(rules, "GetApp().PlaygroundScript");
        if (net !is null) Queue_CTrackManiaRaceRules(net.TmRaceRules, "GetApp().Network.TmRaceRules");
#endif
#if TMNEXT
        else Queue_CSmArenaRulesMode(rules, "GetApp().PlaygroundScript");
        auto pg = cast<CSmArenaClient>(app.CurrentPlayground);
        if (pg !is null && pg.Arena !is null && pg.Arena.Rules !is null)
            Queue_CSmArenaRulesMode(pg.Arena.Rules.RulesMode, "GetApp().CurrentPlayground.Arena.Rules.RulesMode");
#endif
        // Physics can run several times per frame. Leave UI queues to the
        // script boundaries, with the same control and payload filters as Render.
        if (phase != Before && phase != After) return;
        if (net !is null) {
            Queue_CGameManiaAppPlayground(net.ClientManiaAppPlayground, "GetApp().Network.ClientManiaAppPlayground");
            Queue_CGameScriptHandlerPlaygroundInterface(net.PlaygroundInterfaceScriptHandler, "GetApp().Network.PlaygroundInterfaceScriptHandler");
        }
        auto ui = app.CurrentPlayground.Interface;
        if (ui !is null) {
            Queue_CGameManialinkScriptHandler(ui.ManialinkScriptHandlerBasic, "GetApp().CurrentPlayground.Interface.ManialinkScriptHandlerBasic");
            Queue_CGameScriptHandlerPlaygroundInterface(ui.ManialinkScriptHandler, "GetApp().CurrentPlayground.Interface.ManialinkScriptHandler");
        }
        // Turbo Arcade's score table uses a local page and MenuNavigation.
        if (!results || finishedPlayground !is app.CurrentPlayground) return;
        if (net !is null)
            QueueLayers(net.ClientManiaAppPlayground, "GetApp().Network.ClientManiaAppPlayground");
        auto menu = Application().MenuManager;
        if (menu !is null) {
            Queue_CGameManialinkScriptHandler(menu.ManialinkScriptHandlerMenus, "GetApp().MenuManager.ManialinkScriptHandlerMenus");
            Queue_CGameManiaAppTitle(menu.MenuCustom_CurrentManiaApp, "GetApp().MenuManager.MenuCustom_CurrentManiaApp");
            QueueLayers(menu.MenuCustom_CurrentManiaApp, "GetApp().MenuManager.MenuCustom_CurrentManiaApp");
        }
        for (uint i = 0; i < app.CurrentPlayground.UIConfigs.Length && i < 512 && !Full(); i++)
            QueueLayers(app.CurrentPlayground.UIConfigs[i], "GetApp().CurrentPlayground.UIConfigs[" + i + "]");
    }

    // Only a successful local Render can arm a playground. Recheck eligibility
    // on every callback. Keep the transport and all socket work in Render.
    void SampleQueues(uint8 phase) {
        if (!armed || queueFailure || queuePlayground is null || body !is null) return;
        try {
            auto app = Application();
            if (app is null || app.CurrentPlayground !is queuePlayground || !Local(app)) {
                ResetQueues();
                return;
            }
            if (observations is null) @observations = MemoryBuffer();
            @body = observations;
            objects = 0;
            overflow = false;
            body.Write(PhaseMarker);
            body.Write(phase);
            body.Write(uint64(Time::FrameCount));
            body.Write(uint64(Time::Now));
            ReadQueues(app, phase);
            @body = null;
            if (overflow || observations.GetSize() > MaxBytes - inFlight) {
                dropped++;
                ResetQueues();
            }
        } catch {
            @body = null;
            ResetQueues();
            queueFailure = true;
            warn("[diagnostics] Extra queue reads failed. Continuing with Render only.");
        }
    }

    void FlushQueues(CGamePlayground@ pg) {
        if (queuePlayground is pg && observations !is null) {
            observations.Seek(0);
            body.WriteFromBuffer(observations, observations.GetSize());
            body.Write(PhaseMarker);
            body.Write(uint8(0)); // resume the Render clocks from the packet header
        }
        @observations = null;
        @queuePlayground = pg;
    }
}

void SimulationStep() {
    if (RaceProbe::armed) RaceProbe::SampleQueues(RaceProbe::Physics);
}
