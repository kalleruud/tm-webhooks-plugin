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

    CGameMenuFrame@ OfflineFrame(CTrackMania@ app) {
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

    bool Local(CTrackMania@ app) {
        if (app is null || app.CurrentPlayground is null || app.Network is null) return false;
        auto net = cast<CTrackManiaNetwork>(app.Network);
        if (net is null || net.IsMultiInternet) return false;
        auto server = cast<CTrackManiaNetworkServerInfo>(net.ServerInfo);
        if (server !is null && server.IsOnline) return false;
        auto pg = app.CurrentPlayground;
        if (pg.GameTerminals.Length == 0) return false;
#if TMNEXT
        return app.RootMap !is null && net.PlaygroundClientScriptAPI !is null &&
            net.PlaygroundClientScriptAPI.IsServerOrSolo;
#endif
#if TURBO
        if (app.Challenge is null) return false;
        for (uint i = 0; i < pg.Players.Length; i++) {
            auto driver = cast<CTrackManiaPlayer>(pg.Players[i]);
            if (driver !is null && driver.EnableOnlineMode) return false;
        }
        return true;
#endif
    }

    bool Reviewed(const string &in name) {
        return !setup && ProbeEventName.Length > 0 && name == ProbeEventName;
    }

    void Tick() {
        auto app = cast<CTrackMania>(GetApp());
        setup = approvedFrame !is null && OfflineFrame(app) is approvedFrame;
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
            status = "Waiting for local play";
            ResetMap();
            if (Time::Now < nextIdle) return;
            nextIdle = Time::Now + 1000;
            StartFrame(0);
            Send();
            return;
        }
        nextIdle = 0;
        if (setup) {
            status = "Offline setup";
            ResetMap();
        } else {
            status = "Local race";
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
            auto frame = RaceProbe::OfflineFrame(cast<CTrackMania>(GetApp()));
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
