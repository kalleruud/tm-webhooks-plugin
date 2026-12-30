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

    // Optional bindings can disappear independently between callbacks. Keep
    // failure records local to each source and preserve the rest of the sample.
    void ReadRaceQueues(CGameCtnApp@ app, CTrackManiaNetwork@ net) {
        try {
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
#endif
#if TMNEXT
            else Queue_CSmArenaRulesMode(rules, "GetApp().PlaygroundScript");
#endif
        } catch { Section(RaceEventClass, "GetApp().PlaygroundScript.PendingEvents", Unreadable); }
#if TURBO
        string source = "GetApp().Network.TmRaceRules";
        try { if (net !is null) Queue_CTrackManiaRaceRules(net.TmRaceRules, source); }
#endif
#if TMNEXT
        string source = "GetApp().CurrentPlayground.Arena.Rules.RulesMode";
        try {
            auto pg = cast<CSmArenaClient>(queuePlayground);
            if (pg !is null && pg.Arena !is null && pg.Arena.Rules !is null)
                Queue_CSmArenaRulesMode(pg.Arena.Rules.RulesMode, source);
        }
#endif
        catch { Section(RaceEventClass, source + ".PendingEvents", Unreadable); }
    }

    void ReadResultQueues() {
        CGameCtnMenusManiaPlanet@ menu;
        try { @menu = Application().MenuManager; }
        catch { Section(MenuClass, "GetApp().MenuManager", Unreadable); }
        if (menu !is null) {
            string source = "GetApp().MenuManager.ManialinkScriptHandlerMenus";
            try { Queue_CGameManialinkScriptHandler(menu.ManialinkScriptHandlerMenus, source); }
            catch { Section(PageEventClass, source + ".PendingEvents", Unreadable); }
            source = "GetApp().MenuManager.MenuCustom_CurrentManiaApp";
            try {
                auto title = menu.MenuCustom_CurrentManiaApp;
                Queue_CGameManiaAppTitle(title, source);
                QueueLayers(title, source);
            } catch { Section(TitleClass, source, Unreadable); }
        }
        string configs = "GetApp().CurrentPlayground.UIConfigs";
        uint count;
        try { count = queuePlayground.UIConfigs.Length; }
        catch { Section(ConfigClass, configs, Unreadable); return; }
        if (count > 512) Section(ConfigClass, configs, Limit);
        for (uint i = 0; i < count && i < 512 && !Full(); i++) {
            string source = configs + "[" + i + "]";
            try { QueueLayers(queuePlayground.UIConfigs[i], source); }
            catch { Section(ConfigClass, source, Unreadable); }
        }
    }

    void ReadQueues(CGameCtnApp@ app, uint8 phase) {
        CTrackManiaNetwork@ net;
        try { @net = cast<CTrackManiaNetwork>(app.Network); }
        catch { Section(NetworkClass, "GetApp().Network", Unreadable); }
        ReadRaceQueues(app, net);
        // A results screen can open or close between two renders.
        if (phase != Before && phase != After) return;
        RefreshResults(app);
        if (net !is null) {
            string source = "GetApp().Network.ClientManiaAppPlayground";
            try {
                auto clientApp = net.ClientManiaAppPlayground;
                Queue_CGameManiaAppPlayground(clientApp, source);
                if (results) QueueLayers(clientApp, source);
            } catch { Section(ClientAppClass, source, Unreadable); }
            source = "GetApp().Network.PlaygroundInterfaceScriptHandler";
            try { Queue_CGameScriptHandlerPlaygroundInterface(net.PlaygroundInterfaceScriptHandler, source); }
            catch { Section(PageEventClass, source + ".PendingEvents", Unreadable); }
        }
        CGamePlaygroundInterface@ ui;
        try { @ui = queuePlayground.Interface; }
        catch { Section(InterfaceClass, "GetApp().CurrentPlayground.Interface", Unreadable); }
        if (ui !is null) {
            string source = "GetApp().CurrentPlayground.Interface.ManialinkScriptHandlerBasic";
            try { Queue_CGameManialinkScriptHandler(ui.ManialinkScriptHandlerBasic, source); }
            catch { Section(PageEventClass, source + ".PendingEvents", Unreadable); }
            source = "GetApp().CurrentPlayground.Interface.ManialinkScriptHandler";
            try { Queue_CGameScriptHandlerPlaygroundInterface(ui.ManialinkScriptHandler, source); }
            catch { Section(PageEventClass, source + ".PendingEvents", Unreadable); }
        }
        if (results && finishedPlayground is queuePlayground) ReadResultQueues();
    }

    // Only a successful local Render can arm a playground. Recheck eligibility
    // on every callback. Keep the transport and all socket work in Render.
    void SampleQueues(uint8 phase) {
        if (!armed || !configured || !selected[0] || queueFailure || queuePlayground is null || body !is null) return;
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
            if (overflow || observations.GetSize() > MaxBytes) {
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
