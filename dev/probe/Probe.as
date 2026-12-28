[Setting name="Verified name control ID" category="Local diagnostics" description="Optional. Copy an exact control ID after checking the offline name form. Empty keeps entry text private."]
string ProbeNameId = "";

[Setting name="Verified race event name" category="Local diagnostics" description="Optional. Only include extra arguments for this exact game-owned event name after checking its purpose."]
string ProbeEventName = "";

namespace RaceProbe {
    bool armed = false, setup = false, mapActive = false, moreMap = false;
    uint mapOffset = 0;
    uint64 nextIdle = 0;
    const uint MapChunk = 4;
    string mapId;
    CGameMenuFrame@ approvedFrame;

    void ResetMap() {
        mapActive = true;
        mapOffset = 0;
        mapId = "";
    }

    void ForgetSetup() {
        @approvedFrame = null;
        setup = false;
    }

    void Stop() {
        Close();
        armed = false;
        ForgetSetup();
        status = "Off";
        ResetMap();
    }

    void Start() {
        Stop();
        if (!CheckWriter()) {
            status = "Unsupported binary writer";
            warn("[diagnostics] MemoryBuffer self-test failed. Capture disabled.");
            return;
        }
        armed = true;
        nextConnect = 0;
        nextIdle = 0;
        dropped = 0;
        status = "Waiting for receiver";
    }

#if TURBO
    CGameManiaPlanet@ Application() { return cast<CGameManiaPlanet>(GetApp()); }
#endif
#if TMNEXT
    CTrackMania@ Application() { return cast<CTrackMania>(GetApp()); }
#endif

    CGameMenuFrame@ OfflineFrame() {
        auto app = Application();
        if (app is null || app.CurrentPlayground !is null || app.MenuManager is null) return null;
        if (app.Network !is null && app.Network.IsMultiInternet) return null;
        auto menu = app.MenuManager.Menus;
        if (menu !is null && menu.CurrentFrame !is null && menu.CurrentFrame.IsVisible) return menu.CurrentFrame;
        for (uint i = 0; i < app.ActiveMenus.Length; i++) {
            auto active = app.ActiveMenus[i];
            if (active !is null && active.CurrentFrame !is null && active.CurrentFrame.IsVisible) return active.CurrentFrame;
        }
        return null;
    }

    bool VerifiedFocus(CGameMenu@ menu) {
        auto entry = cast<CControlEntry>(menu.CurrentFocusedControl);
        return entry !is null && !entry.IsPassword && !entry.IsNewPassword && entry.IsVisible &&
            entry.IsFocused && entry.IdName == ProbeNameId;
    }

    void ShowContext(const string &in message) {
        if (status == message) return;
        status = message;
        print("[diagnostics] " + status);
    }

    bool Waiting(const string &in reason) {
        ShowContext("Waiting for local play: " + reason);
        return false;
    }

    bool Local(CGameCtnApp@ app) {
        if (app is null) return Waiting("game application unavailable");
        auto pg = app.CurrentPlayground;
        if (pg is null) return Waiting("no playground");
        if (pg.GameTerminals.Length == 0) return Waiting("no local terminal");
        auto net = app.Network;
        if (net is null) return Waiting("network state unavailable");
        if (net.IsMultiInternet) return Waiting("internet multiplayer");
#if TMNEXT
        if (app.RootMap is null) return Waiting("no root map");
        auto clientApi = net.PlaygroundClientScriptAPI;
        if (clientApi is null) return Waiting("playground client unavailable");
        if (!clientApi.IsServerOrSolo) return Waiting("remote playground");
        return true;
#endif
#if TURBO
        if (app.Challenge is null) return Waiting("no challenge");
        if (cast<CTrackManiaRaceNet>(pg) !is null) return Waiting("network race");
        // The Arcade and split-screen playgrounds derive from Race1P.
        // Other players and the server browser can have independent online flags.
        if (cast<CTrackManiaRace1P>(pg) !is null) return true;
        for (uint i = 0; i < pg.Players.Length; i++) {
            auto driver = cast<CTrackManiaPlayer>(pg.Players[i]);
            if (driver !is null && !driver.EnableOnlineMode && !driver.AutoPilotEnabled) return true;
        }
        return Waiting("no local driver");
#endif
    }

    bool Reviewed(const string &in name) {
        return !setup && ProbeEventName.Length > 0 && name == ProbeEventName;
    }

    void Tick() {
        auto app = Application();
        setup = approvedFrame !is null && OfflineFrame() is approvedFrame;
        if (!setup) ForgetSetup();
        if (!Ready()) {
            ResetMap();
            return;
        }
        if (needsDictionary) {
            StartFrame(3);
            WriteDictionary();
            if (!Send()) return;
            needsDictionary = false;
            nextIdle = 0;
        }
        if (!setup && !Local(app)) {
            ResetMap();
            if (Time::Now < nextIdle) return;
            nextIdle = Time::Now + 1000;
            StartFrame(0);
            Send();
            return;
        }
        nextIdle = 0;
        if (setup) {
            ShowContext("Offline setup");
            ResetMap();
        } else {
            ShowContext("Local race");
#if TMNEXT
            string uid = app.RootMap.IdName;
#endif
#if TURBO
            string uid = app.Challenge.IdName;
#endif
            if (uid != mapId) {
                ResetMap();
                mapId = uid;
            }
        }
        moreMap = false;
        StartFrame(setup ? 1 : 2);
        Read_CTrackMania(app, "GetApp()", 0);
        if (Send() && mapActive && !setup) {
            mapActive = moreMap;
            mapOffset += MapChunk;
        }
    }
}

void RenderMenu() {
    if (!UI::BeginMenu("TM Webhooks diagnostics")) return;
    UI::Text("Receiver: " + RaceProbe::ReceiverHost + ":" + RaceProbe::ReceiverPort);
    UI::Text(RaceProbe::status);
    if (RaceProbe::armed) {
        UI::Text("Dropped frames: " + RaceProbe::dropped);
        if (UI::MenuItem("Stop capture")) RaceProbe::Stop();
        if (RaceProbe::armed && UI::MenuItem("Read map again")) RaceProbe::ResetMap();
    } else if (UI::MenuItem("Start capture")) {
        RaceProbe::Start();
    }
    if (RaceProbe::armed) {
        if (RaceProbe::approvedFrame !is null) {
            if (UI::MenuItem("Stop inspecting setup")) RaceProbe::ForgetSetup();
        } else {
            auto frame = RaceProbe::OfflineFrame();
            if (frame !is null && UI::MenuItem("Inspect this offline setup screen")) {
                @RaceProbe::approvedFrame = frame;
            }
        }
    }
    UI::EndMenu();
}

void Render() {
    if (!RaceProbe::armed) return;
    try {
        RaceProbe::Tick();
    } catch {
        RaceProbe::Stop();
        RaceProbe::status = "Read failed. Capture stopped.";
        warn("[diagnostics] Read failed. Stopped capture.");
    }
}

void OnDisabled() { RaceProbe::Stop(); }
