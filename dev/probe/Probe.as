[Setting name="Receiver URL" category="Local diagnostics" description="Paste the tcp:// address printed by the recorder. Stop and start capture to apply changes."]
string ProbeReceiverUrl = "";

[Setting name="Verified name control ID" category="Local diagnostics" description="Optional. Allow the exact name field on an approved setup screen or local results screen. Local results already include three-letter initials."]
string ProbeNameId = "";

[Setting name="Verified race event name" category="Local diagnostics" description="Optional. Allow arguments only for a verified game event. Enter Class.Field=Name."]
string ProbeEventName = "";

namespace RaceProbe {
    bool armed = false, setup = false, mapActive = false, moreMap = false;
    bool draining = false;
    uint mapOffset = 0;
    uint64 nextIdle = 0;
    const uint MapChunk = 4;
    string mapId;
    CGameMenuFrame@ approvedFrame;
    CGamePlayground@ finishedPlayground;
    bool results = false;
#if TMNEXT
    bool authorQueried = false;
#endif

    void ScanMap() {
        mapActive = true;
        mapOffset = 0;
#if TMNEXT
        authorQueried = false;
#endif
    }

    void ResetMap() {
        ResetQueues();
        ScanMap();
        mapId = "";
        @finishedPlayground = null;
        results = false;
    }

    void ForgetSetup() {
        @approvedFrame = null;
        setup = false;
    }

    void Stop() {
        Close();
        armed = false;
        draining = false;
        ForgetSetup();
        status = "Off";
        ResetMap();
    }

    void FinishCapture() {
        if (pending.Length == 0 && inFlight == 0) {
            Stop();
            return;
        }
        // Stop reading the game immediately. Render only services this socket.
        armed = false;
        draining = true;
        ForgetSetup();
        ResetMap();
        status = "Finishing recording. Keep the game open.";
    }

    void FinishWrites() {
        if (!Ready()) {
            if (client is null) {
                Stop();
                status = "Disconnected before recording finished. Check the log.";
            }
            return;
        }
        if (pending.Length == 0 && inFlight == 0) Stop();
    }

    void Start() {
        Stop();
        if (!ConfigureReceiver(ProbeReceiverUrl)) {
            status = "Set Local diagnostics > Receiver URL to the recorder's tcp:// address.";
            warn("[diagnostics] " + status);
            return;
        }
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
        StartQueueWatches();
    }

#if TURBO
    CGameManiaPlanet@ Application() { return cast<CGameManiaPlanet>(GetApp()); }
#endif
#if TMNEXT
    CTrackMania@ Application() { return cast<CTrackMania>(GetApp()); }
#endif

    CGameMenuFrame@ OfflineFrame() {
        try {
            auto app = Application();
            if (app is null || app.CurrentPlayground !is null || app.MenuManager is null) return null;
            if (app.Network !is null && app.Network.IsMultiInternet) return null;
            auto menu = app.MenuManager.Menus;
            if (menu !is null && menu.CurrentFrame !is null && menu.CurrentFrame.IsVisible) return menu.CurrentFrame;
            for (uint i = 0; i < app.ActiveMenus.Length; i++) {
                auto active = app.ActiveMenus[i];
                if (active !is null && active.CurrentFrame !is null && active.CurrentFrame.IsVisible) return active.CurrentFrame;
            }
        } catch {
            // A menu transition revokes setup access without stopping capture.
            return null;
        }
        return null;
    }

    bool VerifiedFocus(CGameMenu@ menu) {
        auto entry = cast<CControlEntry>(menu.CurrentFocusedControl);
        return entry !is null && !entry.IsPassword && !entry.IsNewPassword && entry.IsVisible &&
            entry.IsFocused && entry.IdName == ProbeNameId;
    }

    // In Turbo Arcade the game resets RaceState before opening the initials
    // screen. The same interactive clip also runs before the first countdown.
    bool LocalResults(CGameCtnApp@ app) {
        auto pg = app.CurrentPlayground;
        if (pg !is finishedPlayground) @finishedPlayground = null;
        bool finished = false, interactive = false;
#if TURBO
        for (uint i = 0; i < pg.Players.Length; i++) {
            auto player = cast<CTrackManiaPlayer>(pg.Players[i]);
            if (player is null || player.RaceStartTime == 0) continue;
            if (player.RaceState == CTrackManiaPlayer::ERaceState::Finished
                && player.CurCheckpointRaceTime != 0xffffffff) finished = true;
            else @finishedPlayground = null;
        }
#endif
        for (uint i = 0; i < pg.UIConfigs.Length; i++) {
            auto ui = pg.UIConfigs[i];
            if (ui is null) continue;
            auto seq = ui.UISequence;
            if (seq == CGamePlaygroundUIConfig::EUISequence::EndRound ||
                seq == CGamePlaygroundUIConfig::EUISequence::Podium) finished = true;
            if (seq == CGamePlaygroundUIConfig::EUISequence::UIInteraction ||
                seq == CGamePlaygroundUIConfig::EUISequence::CustomMTClip_WithUIInteraction) interactive = true;
#if TMNEXT
            if (seq == CGamePlaygroundUIConfig::EUISequence::Finish) finished = true;
            if (seq == CGamePlaygroundUIConfig::EUISequence::Playing) @finishedPlayground = null;
#endif
        }
        if (app.PlaygroundScript !is null && app.PlaygroundScript.Solo_NewRecordSequenceInProgress) finished = true;
        if (finished) @finishedPlayground = pg;
        return finished || (interactive && finishedPlayground is pg);
    }

    void RefreshResults(CGameCtnApp@ app) {
        try { results = LocalResults(app); }
        catch { results = false; @finishedPlayground = null; }
    }

    bool HexDigit(uint8 c) {
        return (c >= 48 && c <= 57) || (c >= 65 && c <= 70) || (c >= 97 && c <= 102);
    }

    // Plain entries must be exactly three uppercase letters. Display labels
    // may have separate letters, spaces and game styling. Only use this test
    // to select a control. Wide() writes the original text including styling.
    bool Initials(const wstring &in value, bool label = false) {
        if (!results || value.Length > 48 || (!label && value.Length != 3)) return false;
        string s = value;
        uint letters = 0;
        for (uint i = 0; i < uint(s.Length); i++) {
            uint8 c = s[i];
            if (c >= 65 && c <= 90) {
                letters++;
            } else if (label && c == 32) {
                continue;
            } else if (label && c == 36 && i+1 < uint(s.Length)) {
                // A color ($rgb) or a one-character font/reset code.
                if (i+3 < uint(s.Length) && HexDigit(s[i+1]) && HexDigit(s[i+2]) && HexDigit(s[i+3])) i += 3;
                else if ("ioswnmzg".Contains(s.SubStr(i+1, 1))) i++;
                else return false;
            } else return false;
        }
        return letters == 3 || (label && letters == 1);
    }

    bool VisibleEntry(CGameManialinkEntry@ entry) {
        if (!entry.Visible || entry.TextFormat != CGameManialinkEntry::ETextFormat::Basic) return false;
        auto nativeEntry = cast<CControlEntry>(entry.Control);
        return nativeEntry is null || (nativeEntry.IsVisible && !nativeEntry.IsPassword && !nativeEntry.IsNewPassword);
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

    bool Reviewed(const string &in source, const string &in name) {
        return !setup && ProbeEventName.Length > 0 && name.Length > 0 && ProbeEventName == source + "=" + name;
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
            RefreshResults(app);
            ShowContext(results ? "Local results" : "Local race");
        }
        moreMap = false;
        StartFrame(setup ? 1 : (results ? 4 : 2));
        if (!setup) FlushQueues(app.CurrentPlayground);
#if TMNEXT
        bool previouslyQueried = authorQueried;
#endif
        Read_CTrackMania(app, "GetApp()", 0);
        if (!Send()) {
#if TMNEXT
            // Retry a ghost observation lost with this packet.
            authorQueried = previouslyQueried;
#endif
            return;
        }
        if (mapActive && !setup) {
            mapActive = moreMap;
            mapOffset += MapChunk;
        }
    }
}

void RenderMenu() {
    if (!UI::BeginMenu("TM Webhooks diagnostics")) return;
    if (RaceProbe::armed)
        UI::Text("Receiver: tcp://" + RaceProbe::receiverHost + ":" + RaceProbe::ReceiverPort);
    else if (ProbeReceiverUrl.Length == 0)
        UI::Text("Paste the recorder URL in Local diagnostics settings.");
    UI::Text(RaceProbe::status);
    UI::Text("Includes local result initials and ghost nicknames.");
    if (RaceProbe::armed || RaceProbe::draining) {
        UI::Text("Queued samples: " + RaceProbe::pending.Length + " (" + (RaceProbe::pendingBytes / 1024) + " KiB)");
        UI::Text("Unconfirmed bytes: " + RaceProbe::inFlight);
    }
    UI::Text("Dropped samples: " + RaceProbe::dropped);
    if (RaceProbe::draining) {
        if (UI::MenuItem("Discard remaining samples")) RaceProbe::Stop();
    } else if (RaceProbe::armed) {
        if (UI::MenuItem("Stop capture")) RaceProbe::FinishCapture();
        if (RaceProbe::armed && UI::MenuItem("Read map again")) RaceProbe::ScanMap();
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
    if (!RaceProbe::armed && !RaceProbe::draining) return;
    try {
        if (RaceProbe::draining) RaceProbe::FinishWrites();
        else RaceProbe::Tick();
    } catch {
        RaceProbe::Stop();
        RaceProbe::status = "Read failed. Capture stopped.";
        warn("[diagnostics] Read failed. Stopped capture.");
    }
}

void OnDisabled() { RaceProbe::Stop(); }
