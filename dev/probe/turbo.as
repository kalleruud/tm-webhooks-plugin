// Generated from the API inventory. Run node dev/build.mjs --update-readers to regenerate.
#if TURBO
namespace RaceProbe {
  const uint8 Game = 1;
  const uint16 RaceEventClass = 12;
  const uint16 MenuClass = 29;
  const uint16 PageEventClass = 16;
  const uint16 TitleClass = 36;
  const uint16 ConfigClass = 87;
  const uint16 NetworkClass = 54;
  const uint16 ClientAppClass = 83;
  const uint16 InterfaceClass = 166;
  const uint Schema = 0xf053d2a;

void WriteDictionary() {

  EnumCode(1, 12, 0, int(CTrackManiaPlayer::ERaceState::BeforeStart));

  EnumCode(1, 12, 1, int(CTrackManiaPlayer::ERaceState::Running));

  EnumCode(1, 12, 2, int(CTrackManiaPlayer::ERaceState::Finished));

  EnumCode(1, 12, 3, int(CTrackManiaPlayer::ERaceState::Eliminated));

  EnumCode(12, 1, 0, int(CTmRaceRulesEvent::EType::Unknown));

  EnumCode(12, 1, 1, int(CTmRaceRulesEvent::EType::StartLine));

  EnumCode(12, 1, 2, int(CTmRaceRulesEvent::EType::WayPoint));

  EnumCode(12, 1, 3, int(CTmRaceRulesEvent::EType::GiveUp));

  EnumCode(12, 1, 4, int(CTmRaceRulesEvent::EType::Respawn));

  EnumCode(12, 1, 5, int(CTmRaceRulesEvent::EType::Stunt));

  EnumCode(12, 1, 6, int(CTmRaceRulesEvent::EType::OnPlayerAdded));

  EnumCode(12, 1, 7, int(CTmRaceRulesEvent::EType::OnPlayerRemoved));

  EnumCode(12, 1, 8, int(CTmRaceRulesEvent::EType::OnCommand));

  EnumCode(14, 1, 0, int(CGameManiaAppScriptEvent::EType::LayerCustomEvent));

  EnumCode(14, 1, 1, int(CGameManiaAppScriptEvent::EType::KeyPress));

  EnumCode(14, 1, 2, int(CGameManiaAppScriptEvent::EType::ExternalCustomEvent));

  EnumCode(14, 1, 3, int(CGameManiaAppScriptEvent::EType::MenuNavigation));

  EnumCode(14, 1, 4, int(CGameManiaAppScriptEvent::EType::ChildModuleEvent));

  EnumCode(14, 1, 5, int(CGameManiaAppScriptEvent::EType::ParentModuleEvent));

  EnumCode(16, 1, 0, int(CGameManialinkScriptEvent::EType::KeyPress));

  EnumCode(16, 1, 1, int(CGameManialinkScriptEvent::EType::MouseClick));

  EnumCode(16, 1, 2, int(CGameManialinkScriptEvent::EType::MouseOver));

  EnumCode(16, 1, 3, int(CGameManialinkScriptEvent::EType::MouseOut));

  EnumCode(16, 1, 4, int(CGameManialinkScriptEvent::EType::EntrySubmit));

  EnumCode(16, 1, 5, int(CGameManialinkScriptEvent::EType::MenuNavigation));

  EnumCode(16, 1, 6, int(CGameManialinkScriptEvent::EType::PluginCustomEvent));

  EnumCode(18, 1, 0, int(CGameManiaAppScriptEvent::EType::LayerCustomEvent));

  EnumCode(18, 1, 1, int(CGameManiaAppScriptEvent::EType::KeyPress));

  EnumCode(18, 1, 2, int(CGameManiaAppScriptEvent::EType::ExternalCustomEvent));

  EnumCode(18, 1, 3, int(CGameManiaAppScriptEvent::EType::MenuNavigation));

  EnumCode(18, 1, 4, int(CGameManiaAppScriptEvent::EType::ChildModuleEvent));

  EnumCode(18, 1, 5, int(CGameManiaAppScriptEvent::EType::ParentModuleEvent));

  EnumCode(87, 1, 0, int(CGamePlaygroundUIConfig::EUISequence::None));

  EnumCode(87, 1, 1, int(CGamePlaygroundUIConfig::EUISequence::Playing));

  EnumCode(87, 1, 2, int(CGamePlaygroundUIConfig::EUISequence::Intro));

  EnumCode(87, 1, 3, int(CGamePlaygroundUIConfig::EUISequence::Outro));

  EnumCode(87, 1, 4, int(CGamePlaygroundUIConfig::EUISequence::Podium));

  EnumCode(87, 1, 5, int(CGamePlaygroundUIConfig::EUISequence::CustomMTClip));

  EnumCode(87, 1, 6, int(CGamePlaygroundUIConfig::EUISequence::EndRound));

  EnumCode(87, 1, 7, int(CGamePlaygroundUIConfig::EUISequence::PlayersPresentation));

  EnumCode(87, 1, 8, int(CGamePlaygroundUIConfig::EUISequence::UIInteraction));

  EnumCode(87, 1, 9, int(CGamePlaygroundUIConfig::EUISequence::RollingBackgroundIntro));

  EnumCode(87, 1, 10, int(CGamePlaygroundUIConfig::EUISequence::CustomMTClip_WithUIInteraction));

}

void Read_CTrackManiaPlayer(CTrackManiaPlayer@ x, const string &in path, uint depth) {
    if (Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(1, path, Limit); return; }
    objects++;
    if (x is null) { Section(1, path, Missing); return; }
    Section(1, path);
    uint64 mark;
    mark = body.GetPosition();
    try { body.Write(uint16(1)); Vector(x.Position); }
    catch { Failure(mark, 1); }
    mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(float(x.Speed)); }
    catch { Failure(mark, 2); }
    mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(uint(x.DisplaySpeed)); }
    catch { Failure(mark, 3); }
    mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(float(x.InputSteer)); }
    catch { Failure(mark, 4); }
    mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(float(x.InputGasPedal)); }
    catch { Failure(mark, 5); }
    mark = body.GetPosition();
    try { body.Write(uint16(6)); body.Write(uint8(x.InputIsBraking ? 1 : 0)); }
    catch { Failure(mark, 6); }
    mark = body.GetPosition();
    try { body.Write(uint16(7)); body.Write(uint(x.WheelsContactCount)); }
    catch { Failure(mark, 7); }
    mark = body.GetPosition();
    try { body.Write(uint16(8)); body.Write(uint(x.WheelsSkiddingCount)); }
    catch { Failure(mark, 8); }
    mark = body.GetPosition();
    try { body.Write(uint16(9)); body.Write(float(x.DamageHullRatio)); }
    catch { Failure(mark, 9); }
    mark = body.GetPosition();
    try { body.Write(uint16(10)); body.Write(float(x.DamageWindowRatio)); }
    catch { Failure(mark, 10); }
    mark = body.GetPosition();
    try { body.Write(uint16(11)); body.Write(int(x.CurrentClan)); }
    catch { Failure(mark, 11); }
    mark = body.GetPosition();
    try { body.Write(uint16(12)); body.Write(int(x.RaceState)); }
    catch { Failure(mark, 12); }
    mark = body.GetPosition();
    try { body.Write(uint16(13)); body.Write(uint8(x.IsSpawned ? 1 : 0)); }
    catch { Failure(mark, 13); }
    mark = body.GetPosition();
    try { body.Write(uint16(14)); body.Write(uint(x.RaceStartTime)); }
    catch { Failure(mark, 14); }
    mark = body.GetPosition();
    try { body.Write(uint16(15)); body.Write(uint(x.LapStartTime)); }
    catch { Failure(mark, 15); }
    mark = body.GetPosition();
    try { body.Write(uint16(16)); body.Write(uint(x.CurrentNbLaps)); }
    catch { Failure(mark, 16); }
    mark = body.GetPosition();
    try { body.Write(uint16(17)); body.Write(int(x.CurTriggerIndex)); }
    catch { Failure(mark, 17); }
    mark = body.GetPosition();
    try { body.Write(uint16(18)); body.Write(uint(x.CurCheckpointRaceTime)); }
    catch { Failure(mark, 18); }
    mark = body.GetPosition();
    try { body.Write(uint16(19)); body.Write(uint(x.CurCheckpointLapTime)); }
    catch { Failure(mark, 19); }
    mark = body.GetPosition();
    try { body.Write(uint16(20)); body.Write(int(x.CoopSymbiosysPercentTotal)); }
    catch { Failure(mark, 20); }
    mark = body.GetPosition();
    try { body.Write(uint16(21)); body.Write(uint(x.CoopCheckpointCurController)); }
    catch { Failure(mark, 21); }
    mark = body.GetPosition();
    try { body.Write(uint16(22)); body.Write(int(x.CoopMode)); }
    catch { Failure(mark, 22); }
    mark = body.GetPosition();
    try { body.Write(uint16(23)); body.Write(uint(x.ControllerCount)); }
    catch { Failure(mark, 23); }
    mark = body.GetPosition();
    try { body.Write(uint16(24)); body.Write(int(x.ControllerId0)); }
    catch { Failure(mark, 24); }
    mark = body.GetPosition();
    try { body.Write(uint16(25)); body.Write(int(x.ControllerId1)); }
    catch { Failure(mark, 25); }
    mark = body.GetPosition();
    try { body.Write(uint16(26)); body.Write(int(x.ControllerId2)); }
    catch { Failure(mark, 26); }
    mark = body.GetPosition();
    try { body.Write(uint16(27)); body.Write(int(x.ControllerId3)); }
    catch { Failure(mark, 27); }
    mark = body.GetPosition();
    try { body.Write(uint16(28)); body.Write(uint(x.CoopModeControllerCount)); }
    catch { Failure(mark, 28); }
    mark = body.GetPosition();
    try { body.Write(uint16(29)); body.Write(int(x.CoopModeControllerId0)); }
    catch { Failure(mark, 29); }
    mark = body.GetPosition();
    try { body.Write(uint16(30)); body.Write(int(x.CoopModeControllerId1)); }
    catch { Failure(mark, 30); }
    mark = body.GetPosition();
    try { body.Write(uint16(31)); body.Write(int(x.CoopModeControllerId2)); }
    catch { Failure(mark, 31); }
    mark = body.GetPosition();
    try { body.Write(uint16(32)); body.Write(int(x.CoopModeControllerId3)); }
    catch { Failure(mark, 32); }
    mark = body.GetPosition();
    try { body.Write(uint16(33)); body.Write(uint8(x.ForcedAerialCamera ? 1 : 0)); }
    catch { Failure(mark, 33); }
    mark = body.GetPosition();
    try { body.Write(uint16(34)); body.Write(uint8(x.ButtonSmashFrenzy ? 1 : 0)); }
    catch { Failure(mark, 34); }
    mark = body.GetPosition();
    try { body.Write(uint16(35)); body.Write(uint8(x.EnableTurboButton ? 1 : 0)); }
    catch { Failure(mark, 35); }
    mark = body.GetPosition();
    try { body.Write(uint16(36)); body.Write(uint8(x.MaxiAirControl ? 1 : 0)); }
    catch { Failure(mark, 36); }
    mark = body.GetPosition();
    try { body.Write(uint16(37)); body.Write(uint8(x.EnableEmptyCars ? 1 : 0)); }
    catch { Failure(mark, 37); }
    mark = body.GetPosition();
    try { body.Write(uint16(38)); body.Write(int(x.JumpMode)); }
    catch { Failure(mark, 38); }
    mark = body.GetPosition();
    try { body.Write(uint16(39)); body.Write(uint8(x.TinyCar ? 1 : 0)); }
    catch { Failure(mark, 39); }
    mark = body.GetPosition();
    try { body.Write(uint16(40)); body.Write(uint8(x.EnableCatchUpSpeed ? 1 : 0)); }
    catch { Failure(mark, 40); }
    mark = body.GetPosition();
    try { body.Write(uint16(41)); body.Write(uint8(x.EnableStuntMode ? 1 : 0)); }
    catch { Failure(mark, 41); }
    mark = body.GetPosition();
    try { body.Write(uint16(42)); body.Write(uint8(x.EnableOnlineMode ? 1 : 0)); }
    catch { Failure(mark, 42); }
    mark = body.GetPosition();
    try { body.Write(uint16(43)); body.Write(float(x.AccelCoef)); }
    catch { Failure(mark, 43); }
    mark = body.GetPosition();
    try { body.Write(uint16(44)); body.Write(float(x.ControlCoef)); }
    catch { Failure(mark, 44); }
    mark = body.GetPosition();
    try { body.Write(uint16(45)); body.Write(float(x.GravityCoef)); }
    catch { Failure(mark, 45); }
    mark = body.GetPosition();
    try { body.Write(uint16(46)); Vector(x.AimDirection); }
    catch { Failure(mark, 46); }
    mark = body.GetPosition();
    try { body.Write(uint16(47)); body.Write(float(x.AimYaw)); }
    catch { Failure(mark, 47); }
    mark = body.GetPosition();
    try { body.Write(uint16(48)); body.Write(float(x.AimPitch)); }
    catch { Failure(mark, 48); }
    mark = body.GetPosition();
    try { body.Write(uint16(49)); body.Write(float(x.Upwardness)); }
    catch { Failure(mark, 49); }
    mark = body.GetPosition();
    try { body.Write(uint16(50)); body.Write(uint(x.CurRaceContinuousRank)); }
    catch { Failure(mark, 50); }
    mark = body.GetPosition();
    try { body.Write(uint16(51)); body.Write(float(x.Distance)); }
    catch { Failure(mark, 51); }
    mark = body.GetPosition();
    try { body.Write(uint16(52)); body.Write(float(x.EngineRpm)); }
    catch { Failure(mark, 52); }
    mark = body.GetPosition();
    try { body.Write(uint16(53)); body.Write(int(x.EngineCurGear)); }
    catch { Failure(mark, 53); }
    mark = body.GetPosition();
    try { body.Write(uint16(54)); body.Write(float(x.EngineTurboRatio)); }
    catch { Failure(mark, 54); }
    mark = body.GetPosition();
    try { body.Write(uint16(55)); body.Write(uint(x.InWaterDuration)); }
    catch { Failure(mark, 55); }
    mark = body.GetPosition();
    try { body.Write(uint16(56)); body.Write(uint(x.FreeWheelingDuration)); }
    catch { Failure(mark, 56); }
    mark = body.GetPosition();
    try { body.Write(uint16(57)); body.Write(uint(x.FlyingDuration)); }
    catch { Failure(mark, 57); }
    mark = body.GetPosition();
    try { body.Write(uint16(58)); body.Write(uint(x.SparklingDuration)); }
    catch { Failure(mark, 58); }
    mark = body.GetPosition();
    try { body.Write(uint16(59)); body.Write(uint(x.LightTrailsDuration)); }
    catch { Failure(mark, 59); }
    mark = body.GetPosition();
    try { body.Write(uint16(60)); body.Write(uint(x.SkiddingDuration)); }
    catch { Failure(mark, 60); }
    mark = body.GetPosition();
    try { body.Write(uint16(61)); body.Write(float(x.SkiddingDistance)); }
    catch { Failure(mark, 61); }
    mark = body.GetPosition();
    try { body.Write(uint16(62)); body.Write(float(x.FlyingDistance)); }
    catch { Failure(mark, 62); }
    mark = body.GetPosition();
    try { body.Write(uint16(63)); body.Write(uint8(x.BonusModeIsJump ? 1 : 0)); }
    catch { Failure(mark, 63); }
    mark = body.GetPosition();
    try { body.Write(uint16(64)); body.Write(uint8(x.BonusModeIsTurbo ? 1 : 0)); }
    catch { Failure(mark, 64); }
    mark = body.GetPosition();
    try { body.Write(uint16(65)); body.Write(uint8(x.BonusModeIsMiniCar ? 1 : 0)); }
    catch { Failure(mark, 65); }
    mark = body.GetPosition();
    try { body.Write(uint16(66)); body.Write(uint8(x.BonusModeIsBigCar ? 1 : 0)); }
    catch { Failure(mark, 66); }
    mark = body.GetPosition();
    try { body.Write(uint16(67)); body.Write(uint8(x.BonusModeIsEmptyCars ? 1 : 0)); }
    catch { Failure(mark, 67); }
    mark = body.GetPosition();
    try { body.Write(uint16(68)); body.Write(uint8(x.BonusModeIsSpeedyCars ? 1 : 0)); }
    catch { Failure(mark, 68); }
    mark = body.GetPosition();
    try { body.Write(uint16(69)); body.Write(uint8(x.BonusModeIsGold ? 1 : 0)); }
    catch { Failure(mark, 69); }
    mark = body.GetPosition();
    try { body.Write(uint16(70)); body.Write(uint(x.BonusModeEmptyCarsStock)); }
    catch { Failure(mark, 70); }
    mark = body.GetPosition();
    try { body.Write(uint16(71)); body.Write(uint(x.BonusModeTurboStock)); }
    catch { Failure(mark, 71); }
    mark = body.GetPosition();
    try { body.Write(uint16(72)); body.Write(uint(x.BonusModeJumpStock)); }
    catch { Failure(mark, 72); }
    mark = body.GetPosition();
    try { body.Write(uint16(73)); body.Write(uint(x.BonusBumpCooldown)); }
    catch { Failure(mark, 73); }
    mark = body.GetPosition();
    try { body.Write(uint16(74)); body.Write(uint8(x.BonusIsPossible ? 1 : 0)); }
    catch { Failure(mark, 74); }
    mark = body.GetPosition();
    try { body.Write(uint16(75)); body.Write(uint(x.BonusModeTimeTillEvent)); }
    catch { Failure(mark, 75); }
    mark = body.GetPosition();
    try { body.Write(uint16(76)); body.Write(uint(x.BonusModeTimeTillEndEvent)); }
    catch { Failure(mark, 76); }
    mark = body.GetPosition();
    try { body.Write(uint16(77)); body.Write(uint(x.BonusModeTimeTillEventWarning)); }
    catch { Failure(mark, 77); }
    mark = body.GetPosition();
    try { body.Write(uint16(78)); body.Write(int(x.BonusModeEventType)); }
    catch { Failure(mark, 78); }
    mark = body.GetPosition();
    try { body.Write(uint16(79)); body.Write(uint8(x.BonusModeEventIsGold ? 1 : 0)); }
    catch { Failure(mark, 79); }
    mark = body.GetPosition();
    try { body.Write(uint16(80)); body.Write(uint(x.StuntLastTime)); }
    catch { Failure(mark, 80); }
    mark = body.GetPosition();
    try { body.Write(uint16(81)); body.Write(uint(x.StuntPoints)); }
    catch { Failure(mark, 81); }
    mark = body.GetPosition();
    try { body.Write(uint16(82)); body.Write(uint(x.StuntCombo)); }
    catch { Failure(mark, 82); }
    mark = body.GetPosition();
    try { body.Write(uint16(83)); body.Write(uint8(x.StuntPerfectLanding ? 1 : 0)); }
    catch { Failure(mark, 83); }
    mark = body.GetPosition();
    try { body.Write(uint16(84)); body.Write(uint8(x.StuntMasterLanding ? 1 : 0)); }
    catch { Failure(mark, 84); }
    mark = body.GetPosition();
    try { body.Write(uint16(85)); body.Write(uint8(x.StuntEpicLanding ? 1 : 0)); }
    catch { Failure(mark, 85); }
    mark = body.GetPosition();
    try { body.Write(uint16(86)); body.Write(int(x.StuntLast)); }
    catch { Failure(mark, 86); }
    mark = body.GetPosition();
    try { body.Write(uint16(87)); body.Write(uint(x.StuntTurboGauge)); }
    catch { Failure(mark, 87); }
    mark = body.GetPosition();
    try { body.Write(uint16(88)); body.Write(uint(x.StuntTurboGaugeMax)); }
    catch { Failure(mark, 88); }
    mark = body.GetPosition();
    try { body.Write(uint16(89)); body.Write(uint(x.TimeElapsedSinceLastStunt)); }
    catch { Failure(mark, 89); }
    mark = body.GetPosition();
    try { body.Write(uint16(90)); body.Write(uint(x.StuntAngle)); }
    catch { Failure(mark, 90); }
    mark = body.GetPosition();
    try { body.Write(uint16(91)); body.Write(uint(x.UniqueCameraRespawnCount)); }
    catch { Failure(mark, 91); }
    mark = body.GetPosition();
    try { body.Write(uint16(92)); body.Write(uint(x.UniqueCameraAvailableRespawnLeft)); }
    catch { Failure(mark, 92); }
    mark = body.GetPosition();
    try { body.Write(uint16(93)); body.Write(uint(x.TimeLeftForStuntCombo)); }
    catch { Failure(mark, 93); }
    mark = body.GetPosition();
    try { body.Write(uint16(94)); body.Write(uint(x.TimeTillSmashRespawn)); }
    catch { Failure(mark, 94); }
    mark = body.GetPosition();
    try { body.Write(uint16(95)); body.Write(uint(x.TimeTillSmashGiveUp)); }
    catch { Failure(mark, 95); }
    mark = body.GetPosition();
    try { body.Write(uint16(96)); body.Write(uint8(x.SmashNeedHelp ? 1 : 0)); }
    catch { Failure(mark, 96); }
    mark = body.GetPosition();
    try { body.Write(uint16(97)); body.Write(uint8(x.StuntStickNeedHelp ? 1 : 0)); }
    catch { Failure(mark, 97); }
    mark = body.GetPosition();
    try { body.Write(uint16(98)); body.Write(uint8(x.StuntJumpNeedHelp ? 1 : 0)); }
    catch { Failure(mark, 98); }
    mark = body.GetPosition();
    try { body.Write(uint16(99)); body.Write(float(x.StuntJumpCharge)); }
    catch { Failure(mark, 99); }
    mark = body.GetPosition();
    try { body.Write(uint16(100)); body.Write(float(x.StuntMasterCharge)); }
    catch { Failure(mark, 100); }
    mark = body.GetPosition();
    try { body.Write(uint16(101)); body.Write(float(x.StuntEpicCharge)); }
    catch { Failure(mark, 101); }
    mark = body.GetPosition();
    try { body.Write(uint16(102)); body.Write(uint(x.BonusEventStartTime)); }
    catch { Failure(mark, 102); }
    mark = body.GetPosition();
    try { body.Write(uint16(103)); body.Write(uint(x.BonusEventDuration)); }
    catch { Failure(mark, 103); }
    mark = body.GetPosition();
    try { body.Write(uint16(104)); body.Write(uint(x.BonusEventWarningDuration)); }
    catch { Failure(mark, 104); }
    mark = body.GetPosition();
    try { body.Write(uint16(105)); body.Write(int(x.TimeBeforeDeadlyZone)); }
    catch { Failure(mark, 105); }
    mark = body.GetPosition();
    try { body.Write(uint16(106)); body.Write(uint8(x.IsDeadlyZoneActive ? 1 : 0)); }
    catch { Failure(mark, 106); }
    mark = body.GetPosition();
    try { body.Write(uint16(107)); body.Write(uint(x.NbRespawns)); }
    catch { Failure(mark, 107); }
    mark = body.GetPosition();
    try { body.Write(uint16(108)); body.Write(uint8(x.AutoPilotEnabled ? 1 : 0)); }
    catch { Failure(mark, 108); }
    mark = body.GetPosition();
    try { body.Write(uint16(109)); Vector(x.SpawnLoc); }
    catch { Failure(mark, 109); }
    mark = body.GetPosition();
    try { body.Write(uint16(110)); body.Write(uint(x.CurLapIndex)); }
    catch { Failure(mark, 110); }
    mark = body.GetPosition();
    try { body.Write(uint16(111)); if (!Wide(x.Name)) { Failure(mark, 111, Unsupported); } }
    catch { Failure(mark, 111); }
    mark = body.GetPosition();
    try { body.Write(uint16(112)); body.Write(int(x.RequestedClan)); }
    catch { Failure(mark, 112); }
    mark = body.GetPosition();
    try { body.Write(uint16(113)); body.Write(uint8(x.RequestsSpectate ? 1 : 0)); }
    catch { Failure(mark, 113); }
    mark = body.GetPosition();
    try { body.Write(uint16(114)); body.Write(uint(x.Id.Value)); }
    catch { Failure(mark, 114); }
    try {
      Read_CGameMobil(x.Mobil, path + ".Mobil", depth+1);
    } catch { Section(8, path + ".Mobil", Unreadable); }
    try {
      Read_CTrackManiaScore(x.Score, path + ".Score", depth+1);
    } catch { Section(100, path + ".Score", Unreadable); }
    try {
      Read_CTmRaceResultNod(x.CurRace, path + ".CurRace", depth+1);
    } catch { Section(103, path + ".CurRace", Unreadable); }
    try {
      Read_CTmRaceResultNod(x.CurLap, path + ".CurLap", depth+1);
    } catch { Section(103, path + ".CurLap", Unreadable); }
  }

void Read_CTmRaceRulesPlayer(CTmRaceRulesPlayer@ x, const string &in path, uint depth) {
    if (Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(6, path, Limit); return; }
    objects++;
    if (x is null) { Section(6, path, Missing); return; }
    Section(6, path);
    uint64 mark;
    mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(int(x.CurrentClan)); }
    catch { Failure(mark, 1); }
    mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(int(x.RaceStartTime)); }
    catch { Failure(mark, 2); }
    mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(uint8(x.IsSpawned ? 1 : 0)); }
    catch { Failure(mark, 3); }
    mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(int(x.CurrentNbLaps)); }
    catch { Failure(mark, 4); }
    mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(int(x.CurTriggerIndex)); }
    catch { Failure(mark, 5); }
    mark = body.GetPosition();
    try { body.Write(uint16(6)); Vector(x.Position); }
    catch { Failure(mark, 6); }
    mark = body.GetPosition();
    try { body.Write(uint16(7)); body.Write(float(x.AimYaw)); }
    catch { Failure(mark, 7); }
    mark = body.GetPosition();
    try { body.Write(uint16(8)); body.Write(float(x.AimPitch)); }
    catch { Failure(mark, 8); }
    mark = body.GetPosition();
    try { body.Write(uint16(9)); Vector(x.AimDirection); }
    catch { Failure(mark, 9); }
    mark = body.GetPosition();
    try { body.Write(uint16(10)); body.Write(uint(x.ForceModelId.Value)); }
    catch { Failure(mark, 10); }
    mark = body.GetPosition();
    try { body.Write(uint16(11)); body.Write(float(x.AccelCoef)); }
    catch { Failure(mark, 11); }
    mark = body.GetPosition();
    try { body.Write(uint16(12)); body.Write(float(x.ControlCoef)); }
    catch { Failure(mark, 12); }
    mark = body.GetPosition();
    try { body.Write(uint16(13)); body.Write(float(x.GravityCoef)); }
    catch { Failure(mark, 13); }
    mark = body.GetPosition();
    try { body.Write(uint16(14)); body.Write(int(x.CoopMode)); }
    catch { Failure(mark, 14); }
    mark = body.GetPosition();
    try { body.Write(uint16(15)); body.Write(uint(x.ControllerCount)); }
    catch { Failure(mark, 15); }
    mark = body.GetPosition();
    try { body.Write(uint16(16)); body.Write(int(x.ControllerId0)); }
    catch { Failure(mark, 16); }
    mark = body.GetPosition();
    try { body.Write(uint16(17)); body.Write(int(x.ControllerId1)); }
    catch { Failure(mark, 17); }
    mark = body.GetPosition();
    try { body.Write(uint16(18)); body.Write(int(x.ControllerId2)); }
    catch { Failure(mark, 18); }
    mark = body.GetPosition();
    try { body.Write(uint16(19)); body.Write(int(x.ControllerId3)); }
    catch { Failure(mark, 19); }
    mark = body.GetPosition();
    try { body.Write(uint16(20)); body.Write(uint(x.CoopModeControllerCount)); }
    catch { Failure(mark, 20); }
    mark = body.GetPosition();
    try { body.Write(uint16(21)); body.Write(int(x.CoopModeControllerId0)); }
    catch { Failure(mark, 21); }
    mark = body.GetPosition();
    try { body.Write(uint16(22)); body.Write(int(x.CoopModeControllerId1)); }
    catch { Failure(mark, 22); }
    mark = body.GetPosition();
    try { body.Write(uint16(23)); body.Write(int(x.CoopModeControllerId2)); }
    catch { Failure(mark, 23); }
    mark = body.GetPosition();
    try { body.Write(uint16(24)); body.Write(int(x.CoopModeControllerId3)); }
    catch { Failure(mark, 24); }
    mark = body.GetPosition();
    try { body.Write(uint16(25)); body.Write(uint8(x.ForcedAerialCamera ? 1 : 0)); }
    catch { Failure(mark, 25); }
    mark = body.GetPosition();
    try { body.Write(uint16(26)); body.Write(uint8(x.ButtonSmashFrenzy ? 1 : 0)); }
    catch { Failure(mark, 26); }
    mark = body.GetPosition();
    try { body.Write(uint16(27)); body.Write(uint8(x.EnableTurboButton ? 1 : 0)); }
    catch { Failure(mark, 27); }
    mark = body.GetPosition();
    try { body.Write(uint16(28)); body.Write(uint8(x.MaxiAirControl ? 1 : 0)); }
    catch { Failure(mark, 28); }
    mark = body.GetPosition();
    try { body.Write(uint16(29)); body.Write(uint8(x.EnableEmptyCars ? 1 : 0)); }
    catch { Failure(mark, 29); }
    mark = body.GetPosition();
    try { body.Write(uint16(30)); body.Write(int(x.JumpMode)); }
    catch { Failure(mark, 30); }
    mark = body.GetPosition();
    try { body.Write(uint16(31)); body.Write(uint8(x.TinyCar ? 1 : 0)); }
    catch { Failure(mark, 31); }
    mark = body.GetPosition();
    try { body.Write(uint16(32)); body.Write(uint8(x.EnableCatchUpSpeed ? 1 : 0)); }
    catch { Failure(mark, 32); }
    mark = body.GetPosition();
    try { body.Write(uint16(33)); body.Write(uint8(x.EnableStuntMode ? 1 : 0)); }
    catch { Failure(mark, 33); }
    mark = body.GetPosition();
    try { body.Write(uint16(34)); body.Write(uint8(x.EnableOnlineMode ? 1 : 0)); }
    catch { Failure(mark, 34); }
    mark = body.GetPosition();
    try { body.Write(uint16(35)); if (!Wide(x.Name)) { Failure(mark, 35, Unsupported); } }
    catch { Failure(mark, 35); }
    mark = body.GetPosition();
    try { body.Write(uint16(36)); body.Write(int(x.RequestedClan)); }
    catch { Failure(mark, 36); }
    mark = body.GetPosition();
    try { body.Write(uint16(37)); body.Write(uint8(x.RequestsSpectate ? 1 : 0)); }
    catch { Failure(mark, 37); }
    mark = body.GetPosition();
    try { body.Write(uint16(38)); body.Write(uint(x.Id.Value)); }
    catch { Failure(mark, 38); }
    try {
      Read_CGameMobil(x.Mobil, path + ".Mobil", depth+1);
    } catch { Section(8, path + ".Mobil", Unreadable); }
    try {
      Read_CGamePlayerInfo(x.User, path + ".User", depth+1);
    } catch { Section(26, path + ".User", Unreadable); }
    try {
      Read_CTmRaceRulesScore(x.Score, path + ".Score", depth+1);
    } catch { Section(101, path + ".Score", Unreadable); }
    try {
      Read_CTmRaceResultNod(x.CurRace, path + ".CurRace", depth+1);
    } catch { Section(103, path + ".CurRace", Unreadable); }
    try {
      Read_CTmRaceResultNod(x.CurLap, path + ".CurLap", depth+1);
    } catch { Section(103, path + ".CurLap", Unreadable); }
  }

void Read_CGameMobil(CGameMobil@ x, const string &in path, uint depth) {
    if (Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(8, path, Limit); return; }
    objects++;
    if (x is null) { Section(8, path, Missing); return; }
    Section(8, path);
    uint64 mark;
    mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(uint(x.GameMobilId)); }
    catch { Failure(mark, 1); }
    mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(uint(x.AudioGroupId)); }
    catch { Failure(mark, 2); }
    mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(uint(x.ReplicaId)); }
    catch { Failure(mark, 3); }
    mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(uint(x.Id.Value)); }
    catch { Failure(mark, 4); }
    try {
      Read_CSceneMobil(x.SceneMobil, path + ".SceneMobil", depth+1);
    } catch { Section(9, path + ".SceneMobil", Unreadable); }
  }

void Read_CSceneMobil(CSceneMobil@ x, const string &in path, uint depth) {
    if (Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(9, path, Limit); return; }
    objects++;
    if (x is null) { Section(9, path, Missing); return; }
    Section(9, path);
    uint64 mark;
    mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(uint(x.Id.Value)); }
    catch { Failure(mark, 1); }
    mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(uint8(x.IsVisible ? 1 : 0)); }
    catch { Failure(mark, 2); }
    mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(uint8(x.PlayerType ? 1 : 0)); }
    catch { Failure(mark, 3); }
    mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(uint(x.CastedShadows)); }
    catch { Failure(mark, 4); }
    mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(uint8(x.SelfShadow ? 1 : 0)); }
    catch { Failure(mark, 5); }
  }

void Read_CTmRaceRulesEvent(CTmRaceRulesEvent@ x, const string &in path, uint depth) {
    if (Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(12, path, Limit); return; }
    objects++;
    if (x is null) { Section(12, path, Missing); return; }
    Section(12, path);
    uint64 mark;
    mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(int(x.Type)); }
    catch { Failure(mark, 1); }
    mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(uint(x.RaceTime)); }
    catch { Failure(mark, 2); }
    mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(uint(x.CheckpointInRace)); }
    catch { Failure(mark, 3); }
    mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(uint(x.CheckpointInLap)); }
    catch { Failure(mark, 4); }
    mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(uint8(x.IsEndLap ? 1 : 0)); }
    catch { Failure(mark, 5); }
    mark = body.GetPosition();
    try { body.Write(uint16(6)); body.Write(uint8(x.IsEndRace ? 1 : 0)); }
    catch { Failure(mark, 6); }
    mark = body.GetPosition();
    try { body.Write(uint16(7)); body.Write(uint(x.LapTime)); }
    catch { Failure(mark, 7); }
    mark = body.GetPosition();
    try { body.Write(uint16(8)); body.Write(int(x.StuntsScore)); }
    catch { Failure(mark, 8); }
    mark = body.GetPosition();
    try { body.Write(uint16(9)); body.Write(uint(x.NbRespawns)); }
    catch { Failure(mark, 9); }
    mark = body.GetPosition();
    try { body.Write(uint16(10)); body.Write(uint(x.BlockId.Value)); }
    catch { Failure(mark, 10); }
    mark = body.GetPosition();
    try { body.Write(uint16(11)); body.Write(float(x.Speed)); }
    catch { Failure(mark, 11); }
    mark = body.GetPosition();
    try { body.Write(uint16(12)); body.Write(float(x.Distance)); }
    catch { Failure(mark, 12); }
    mark = body.GetPosition();
    try { body.Write(uint16(13)); body.Write(float(x.Damages)); }
    catch { Failure(mark, 13); }
    mark = body.GetPosition();
    try { body.Write(uint16(14)); body.Write(int(x.StuntFigure)); }
    catch { Failure(mark, 14); }
    mark = body.GetPosition();
    try { body.Write(uint16(15)); body.Write(uint(x.Angle)); }
    catch { Failure(mark, 15); }
    mark = body.GetPosition();
    try { body.Write(uint16(16)); body.Write(uint(x.Points)); }
    catch { Failure(mark, 16); }
    mark = body.GetPosition();
    try { body.Write(uint16(17)); body.Write(uint(x.Combo)); }
    catch { Failure(mark, 17); }
    mark = body.GetPosition();
    try { body.Write(uint16(18)); body.Write(uint8(x.IsStraight ? 1 : 0)); }
    catch { Failure(mark, 18); }
    mark = body.GetPosition();
    try { body.Write(uint16(19)); body.Write(uint8(x.IsReverse ? 1 : 0)); }
    catch { Failure(mark, 19); }
    mark = body.GetPosition();
    try { body.Write(uint16(20)); body.Write(uint8(x.IsMasterJump ? 1 : 0)); }
    catch { Failure(mark, 20); }
    mark = body.GetPosition();
    try { body.Write(uint16(21)); body.Write(float(x.Factor)); }
    catch { Failure(mark, 21); }
    mark = body.GetPosition();
    try { body.Write(uint16(22)); body.Write(uint8(x.PlayerWasSpawned ? 1 : 0)); }
    catch { Failure(mark, 22); }
    mark = body.GetPosition();
    try { body.Write(uint16(23)); body.Write(uint8(x.PlayerWasInLadderMatch ? 1 : 0)); }
    catch { Failure(mark, 23); }
    mark = body.GetPosition();
    try { if (x.Type == CTmRaceRulesEvent::EType::OnCommand && Reviewed("CTmRaceRulesEvent.CommandName", x.CommandName)) { body.Write(uint16(24)); Text(x.CommandName); } else Skip(24, Excluded); }
    catch { Failure(mark, 24); }
    mark = body.GetPosition();
    try { if (x.Type == CTmRaceRulesEvent::EType::OnCommand && Reviewed("CTmRaceRulesEvent.CommandName", x.CommandName)) { body.Write(uint16(25)); body.Write(uint8(x.CommandValueBoolean ? 1 : 0)); } else Skip(25, Excluded); }
    catch { Failure(mark, 25); }
    mark = body.GetPosition();
    try { if (x.Type == CTmRaceRulesEvent::EType::OnCommand && Reviewed("CTmRaceRulesEvent.CommandName", x.CommandName)) { body.Write(uint16(26)); body.Write(int(x.CommandValueInteger)); } else Skip(26, Excluded); }
    catch { Failure(mark, 26); }
    mark = body.GetPosition();
    try { if (x.Type == CTmRaceRulesEvent::EType::OnCommand && Reviewed("CTmRaceRulesEvent.CommandName", x.CommandName)) { body.Write(uint16(27)); body.Write(float(x.CommandValueReal)); } else Skip(27, Excluded); }
    catch { Failure(mark, 27); }
    mark = body.GetPosition();
    try { if (x.Type == CTmRaceRulesEvent::EType::OnCommand && Reviewed("CTmRaceRulesEvent.CommandName", x.CommandName)) { body.Write(uint16(28)); if (!Wide(x.CommandValueText)) { Failure(mark, 28, Unsupported); } } else Skip(28, Excluded); }
    catch { Failure(mark, 28); }
    try {
      Read_CTmRaceRulesPlayer(x.Player, path + ".Player", depth+1);
    } catch { Section(6, path + ".Player", Unreadable); }
    try {
      Read_CGamePlayerInfo(x.User, path + ".User", depth+1);
    } catch { Section(26, path + ".User", Unreadable); }
  }

void Read_CGameManiaAppPlaygroundScriptEvent(CGameManiaAppPlaygroundScriptEvent@ x, const string &in path, uint depth) {
    if (Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(14, path, Limit); return; }
    objects++;
    if (x is null) { Section(14, path, Missing); return; }
    if (x.Type == CGameManiaAppScriptEvent::EType::KeyPress || x.Type == CGameManiaAppScriptEvent::EType::ExternalCustomEvent) return;
    Section(14, path);
    uint64 mark;
    mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(int(x.Type)); }
    catch { Failure(mark, 1); }
    mark = body.GetPosition();
    try { body.Write(uint16(2)); if (!Wide(x.PlaygroundScriptEventType)) { Failure(mark, 2, Unsupported); } }
    catch { Failure(mark, 2); }
    mark = body.GetPosition();
    try { body.Write(uint16(3)); if (!Wide(x.CustomEventType)) { Failure(mark, 3, Unsupported); } }
    catch { Failure(mark, 3); }
    mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(int(x.MenuNavAction)); }
    catch { Failure(mark, 4); }
    mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(uint8(x.IsActionAutoRepeat ? 1 : 0)); }
    catch { Failure(mark, 5); }
    mark = body.GetPosition();
    try { body.Write(uint16(6)); if (!Wide(x.ChildModuleEventType)) { Failure(mark, 6, Unsupported); } }
    catch { Failure(mark, 6); }
    mark = body.GetPosition();
    try { body.Write(uint16(7)); if (!Wide(x.ParentModuleEventType)) { Failure(mark, 7, Unsupported); } }
    catch { Failure(mark, 7); }
    mark = body.GetPosition();
    try { if (Reviewed("CGameManiaAppPlaygroundScriptEvent.PlaygroundScriptEventType", x.PlaygroundScriptEventType)) { body.Write(uint16(8)); uint count = x.PlaygroundScriptEventData.Length;
      if (count > MaxItems) { Failure(mark, 8, Limit); }
      else {
        body.Write(count);
        for (uint j = 0; j < count && !Full(); j++) {
          if (!Wide(x.PlaygroundScriptEventData[j])) { Failure(mark, 8, Unsupported); break; }
        }
      } } else Skip(8, Excluded); }
    catch { Failure(mark, 8); }
    mark = body.GetPosition();
    try { if (Reviewed("CGameManiaAppPlaygroundScriptEvent.CustomEventType", x.CustomEventType)) { body.Write(uint16(9)); uint count = x.CustomEventData.Length;
      if (count > MaxItems) { Failure(mark, 9, Limit); }
      else {
        body.Write(count);
        for (uint j = 0; j < count && !Full(); j++) {
          if (!Wide(x.CustomEventData[j])) { Failure(mark, 9, Unsupported); break; }
        }
      } } else Skip(9, Excluded); }
    catch { Failure(mark, 9); }
    mark = body.GetPosition();
    try { if (Reviewed("CGameManiaAppPlaygroundScriptEvent.ChildModuleEventType", x.ChildModuleEventType)) { body.Write(uint16(10)); uint count = x.ChildModuleEventData.Length;
      if (count > MaxItems) { Failure(mark, 10, Limit); }
      else {
        body.Write(count);
        for (uint j = 0; j < count && !Full(); j++) {
          if (!Wide(x.ChildModuleEventData[j])) { Failure(mark, 10, Unsupported); break; }
        }
      } } else Skip(10, Excluded); }
    catch { Failure(mark, 10); }
    mark = body.GetPosition();
    try { if (Reviewed("CGameManiaAppPlaygroundScriptEvent.ParentModuleEventType", x.ParentModuleEventType)) { body.Write(uint16(11)); uint count = x.ParentModuleEventData.Length;
      if (count > MaxItems) { Failure(mark, 11, Limit); }
      else {
        body.Write(count);
        for (uint j = 0; j < count && !Full(); j++) {
          if (!Wide(x.ParentModuleEventData[j])) { Failure(mark, 11, Unsupported); break; }
        }
      } } else Skip(11, Excluded); }
    catch { Failure(mark, 11); }
  }

void Read_CGameManialinkScriptEvent(CGameManialinkScriptEvent@ x, const string &in path, uint depth, bool pageVisible) {
    if (Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(16, path, Limit); return; }
    objects++;
    if (x is null) { Section(16, path, Missing); return; }
    if (x.Type == CGameManialinkScriptEvent::EType::KeyPress) return;
    Section(16, path);
    uint64 mark;
    mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(int(x.Type)); }
    catch { Failure(mark, 1); }
    mark = body.GetPosition();
    try { body.Write(uint16(2)); Text(x.ControlId); }
    catch { Failure(mark, 2); }
    mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(int(x.MenuNavAction)); }
    catch { Failure(mark, 3); }
    mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(uint8(x.IsActionAutoRepeat ? 1 : 0)); }
    catch { Failure(mark, 4); }
    mark = body.GetPosition();
    try { body.Write(uint16(5)); if (!Wide(x.CustomEventType)) { Failure(mark, 5, Unsupported); } }
    catch { Failure(mark, 5); }
    mark = body.GetPosition();
    try { body.Write(uint16(6)); if (!Wide(x.PluginCustomEventType)) { Failure(mark, 6, Unsupported); } }
    catch { Failure(mark, 6); }
    mark = body.GetPosition();
    try { if (Reviewed("CGameManialinkScriptEvent.CustomEventType", x.CustomEventType)) { body.Write(uint16(7)); uint count = x.CustomEventData.Length;
      if (count > MaxItems) { Failure(mark, 7, Limit); }
      else {
        body.Write(count);
        for (uint j = 0; j < count && !Full(); j++) {
          if (!Wide(x.CustomEventData[j])) { Failure(mark, 7, Unsupported); break; }
        }
      } } else Skip(7, Excluded); }
    catch { Failure(mark, 7); }
    mark = body.GetPosition();
    try { if (Reviewed("CGameManialinkScriptEvent.PluginCustomEventType", x.PluginCustomEventType)) { body.Write(uint16(8)); uint count = x.PluginCustomEventData.Length;
      if (count > MaxItems) { Failure(mark, 8, Limit); }
      else {
        body.Write(count);
        for (uint j = 0; j < count && !Full(); j++) {
          if (!Wide(x.PluginCustomEventData[j])) { Failure(mark, 8, Unsupported); break; }
        }
      } } else Skip(8, Excluded); }
    catch { Failure(mark, 8); }
    try {
      if ((setup || results) && pageVisible && (setup || x.Type == CGameManialinkScriptEvent::EType::EntrySubmit)) {
      {
    auto candidate = cast<CGameManialinkEntry>(x.Control);
    if (candidate !is null) Read_CGameManialinkEntry(candidate, path + ".Control", depth+1);
    else Section(44, path + ".Control", x.Control is null ? Missing : WrongClass);
  }
    }
    } catch { Section(44, path + ".Control", Unreadable); }
  }

void Read_CGameManiaAppScriptEvent(CGameManiaAppScriptEvent@ x, const string &in path, uint depth) {
    if (Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(18, path, Limit); return; }
    objects++;
    if (x is null) { Section(18, path, Missing); return; }
    if (x.Type == CGameManiaAppScriptEvent::EType::KeyPress || x.Type == CGameManiaAppScriptEvent::EType::ExternalCustomEvent) return;
    Section(18, path);
    uint64 mark;
    mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(int(x.Type)); }
    catch { Failure(mark, 1); }
    mark = body.GetPosition();
    try { body.Write(uint16(2)); if (!Wide(x.CustomEventType)) { Failure(mark, 2, Unsupported); } }
    catch { Failure(mark, 2); }
    mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(int(x.MenuNavAction)); }
    catch { Failure(mark, 3); }
    mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(uint8(x.IsActionAutoRepeat ? 1 : 0)); }
    catch { Failure(mark, 4); }
    mark = body.GetPosition();
    try { body.Write(uint16(5)); if (!Wide(x.ChildModuleEventType)) { Failure(mark, 5, Unsupported); } }
    catch { Failure(mark, 5); }
    mark = body.GetPosition();
    try { body.Write(uint16(6)); if (!Wide(x.ParentModuleEventType)) { Failure(mark, 6, Unsupported); } }
    catch { Failure(mark, 6); }
    mark = body.GetPosition();
    try { if (Reviewed("CGameManiaAppScriptEvent.CustomEventType", x.CustomEventType)) { body.Write(uint16(7)); uint count = x.CustomEventData.Length;
      if (count > MaxItems) { Failure(mark, 7, Limit); }
      else {
        body.Write(count);
        for (uint j = 0; j < count && !Full(); j++) {
          if (!Wide(x.CustomEventData[j])) { Failure(mark, 7, Unsupported); break; }
        }
      } } else Skip(7, Excluded); }
    catch { Failure(mark, 7); }
    mark = body.GetPosition();
    try { if (Reviewed("CGameManiaAppScriptEvent.ChildModuleEventType", x.ChildModuleEventType)) { body.Write(uint16(8)); uint count = x.ChildModuleEventData.Length;
      if (count > MaxItems) { Failure(mark, 8, Limit); }
      else {
        body.Write(count);
        for (uint j = 0; j < count && !Full(); j++) {
          if (!Wide(x.ChildModuleEventData[j])) { Failure(mark, 8, Unsupported); break; }
        }
      } } else Skip(8, Excluded); }
    catch { Failure(mark, 8); }
    mark = body.GetPosition();
    try { if (Reviewed("CGameManiaAppScriptEvent.ParentModuleEventType", x.ParentModuleEventType)) { body.Write(uint16(9)); uint count = x.ParentModuleEventData.Length;
      if (count > MaxItems) { Failure(mark, 9, Limit); }
      else {
        body.Write(count);
        for (uint j = 0; j < count && !Full(); j++) {
          if (!Wide(x.ParentModuleEventData[j])) { Failure(mark, 9, Unsupported); break; }
        }
      } } else Skip(9, Excluded); }
    catch { Failure(mark, 9); }
  }

void Read_CGameManialinkFrame(CGameManialinkFrame@ x, const string &in path, uint depth) {
    if (Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(23, path, Limit); return; }
    objects++;
    if (x is null) { Section(23, path, Missing); return; }
    if (!x.Visible) return;
    Section(23, path);
    uint64 mark;
    mark = body.GetPosition();
    try { body.Write(uint16(1)); Text(x.ControlId); }
    catch { Failure(mark, 1); }
    mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(uint8(x.Visible ? 1 : 0)); }
    catch { Failure(mark, 2); }
    mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(uint8(x.IsFocused ? 1 : 0)); }
    catch { Failure(mark, 3); }
    try {
      if ((setup || results)) {
      uint n = x.Controls.Length;
      if (n == 0) Section(23, path + ".Controls", Empty);
      uint stop = 128;
      if (n > stop) Section(23, path + ".Controls", Limit);
      for (uint i = 0; i < n && i < stop && !Full(); i++) {
        if (objects >= MaxObjects) { Section(23, path + ".Controls", Limit); break; }
        try {
          {
    auto candidate = cast<CGameManialinkFrame>(x.Controls[i]);
    if (candidate !is null) Read_CGameManialinkFrame(candidate, path + ".Controls" + "[" + i + "]", depth+1);
  }
{
    auto candidate = cast<CGameManialinkEntry>(x.Controls[i]);
    if (candidate !is null) Read_CGameManialinkEntry(candidate, path + ".Controls" + "[" + i + "]", depth+1);
  }
if (results) {
    auto candidate = cast<CGameManialinkLabel>(x.Controls[i]);
    if (candidate !is null) Read_CGameManialinkLabel(candidate, path + ".Controls" + "[" + i + "]", depth+1);
  }
        } catch { Section(23, path + ".Controls" + "[" + i + "]", Unreadable); }
      }
    }
    } catch { Section(23, path + ".Controls", Unreadable); }
  }

void Read_CTrackManiaRaceMultiLocal(CTrackManiaRaceMultiLocal@ x, const string &in path, uint depth) {
    if (Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(25, path, Limit); return; }
    objects++;
    if (x is null) { Section(25, path, Missing); return; }
    Section(25, path);
    uint64 mark;
    mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(float(x.PlayerTimeLeft1)); }
    catch { Failure(mark, 1); }
    mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(float(x.PlayerTimeLeft2)); }
    catch { Failure(mark, 2); }
    mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(float(x.PlayerTimeLeft3)); }
    catch { Failure(mark, 3); }
    mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(float(x.PlayerTimeLeft4)); }
    catch { Failure(mark, 4); }
    mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(float(x.PlayerTimeLeft5)); }
    catch { Failure(mark, 5); }
    mark = body.GetPosition();
    try { body.Write(uint16(6)); body.Write(float(x.PlayerTimeLeft6)); }
    catch { Failure(mark, 6); }
    mark = body.GetPosition();
    try { body.Write(uint16(7)); body.Write(float(x.PlayerTimeLeft7)); }
    catch { Failure(mark, 7); }
    mark = body.GetPosition();
    try { body.Write(uint16(8)); body.Write(float(x.PlayerTimeLeft8)); }
    catch { Failure(mark, 8); }
    mark = body.GetPosition();
    try { body.Write(uint16(9)); if (!Wide(x.PlayerName1)) { Failure(mark, 9, Unsupported); } }
    catch { Failure(mark, 9); }
    mark = body.GetPosition();
    try { body.Write(uint16(10)); if (!Wide(x.PlayerName2)) { Failure(mark, 10, Unsupported); } }
    catch { Failure(mark, 10); }
    mark = body.GetPosition();
    try { body.Write(uint16(11)); if (!Wide(x.PlayerName3)) { Failure(mark, 11, Unsupported); } }
    catch { Failure(mark, 11); }
    mark = body.GetPosition();
    try { body.Write(uint16(12)); if (!Wide(x.PlayerName4)) { Failure(mark, 12, Unsupported); } }
    catch { Failure(mark, 12); }
    mark = body.GetPosition();
    try { body.Write(uint16(13)); if (!Wide(x.PlayerName5)) { Failure(mark, 13, Unsupported); } }
    catch { Failure(mark, 13); }
    mark = body.GetPosition();
    try { body.Write(uint16(14)); if (!Wide(x.PlayerName6)) { Failure(mark, 14, Unsupported); } }
    catch { Failure(mark, 14); }
    mark = body.GetPosition();
    try { body.Write(uint16(15)); if (!Wide(x.PlayerName7)) { Failure(mark, 15, Unsupported); } }
    catch { Failure(mark, 15); }
    mark = body.GetPosition();
    try { body.Write(uint16(16)); if (!Wide(x.PlayerName8)) { Failure(mark, 16, Unsupported); } }
    catch { Failure(mark, 16); }
    mark = body.GetPosition();
    try { body.Write(uint16(17)); Text(x.PlayerBestScore1); }
    catch { Failure(mark, 17); }
    mark = body.GetPosition();
    try { body.Write(uint16(18)); Text(x.PlayerBestScore2); }
    catch { Failure(mark, 18); }
    mark = body.GetPosition();
    try { body.Write(uint16(19)); Text(x.PlayerBestScore3); }
    catch { Failure(mark, 19); }
    mark = body.GetPosition();
    try { body.Write(uint16(20)); Text(x.PlayerBestScore4); }
    catch { Failure(mark, 20); }
    mark = body.GetPosition();
    try { body.Write(uint16(21)); Text(x.PlayerBestScore5); }
    catch { Failure(mark, 21); }
    mark = body.GetPosition();
    try { body.Write(uint16(22)); Text(x.PlayerBestScore6); }
    catch { Failure(mark, 22); }
    mark = body.GetPosition();
    try { body.Write(uint16(23)); Text(x.PlayerBestScore7); }
    catch { Failure(mark, 23); }
    mark = body.GetPosition();
    try { body.Write(uint16(24)); Text(x.PlayerBestScore8); }
    catch { Failure(mark, 24); }
    mark = body.GetPosition();
    try { body.Write(uint16(25)); body.Write(uint(x.PlayerGeneralPosition)); }
    catch { Failure(mark, 25); }
    try {
      uint n = x.MultiLocalPlayerInfos.Length;
      if (n == 0) Section(28, path + ".MultiLocalPlayerInfos", Empty);
      uint stop = 512;
      if (n > stop) Section(28, path + ".MultiLocalPlayerInfos", Limit);
      for (uint i = 0; i < n && i < stop && !Full(); i++) {
        if (objects >= MaxObjects) { Section(28, path + ".MultiLocalPlayerInfos", Limit); break; }
        try {
          Read_CTrackManiaPlayerInfo(x.MultiLocalPlayerInfos[i], path + ".MultiLocalPlayerInfos" + "[" + i + "]", depth+1);
        } catch { Section(28, path + ".MultiLocalPlayerInfos" + "[" + i + "]", Unreadable); }
      }
    } catch { Section(28, path + ".MultiLocalPlayerInfos", Unreadable); }
  }

void Read_CGamePlayerInfo(CGamePlayerInfo@ x, const string &in path, uint depth) {
    if (Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(26, path, Limit); return; }
    objects++;
    if (x is null) { Section(26, path, Missing); return; }
    Section(26, path);
    uint64 mark;
    mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(uint(x.Id.Value)); }
    catch { Failure(mark, 1); }
    mark = body.GetPosition();
    try { body.Write(uint16(2)); if (!Wide(x.Name)) { Failure(mark, 2, Unsupported); } }
    catch { Failure(mark, 2); }
    mark = body.GetPosition();
    try { body.Write(uint16(3)); Vector(x.Color); }
    catch { Failure(mark, 3); }
    mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(uint8(x.IsFakeUser ? 1 : 0)); }
    catch { Failure(mark, 4); }
    mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(uint(x.RequestedClan)); }
    catch { Failure(mark, 5); }
    mark = body.GetPosition();
    try { body.Write(uint16(6)); body.Write(uint8(x.RequestsSpectate ? 1 : 0)); }
    catch { Failure(mark, 6); }
    mark = body.GetPosition();
    try { body.Write(uint16(7)); body.Write(uint(x.PlaygroundTeamRequested)); }
    catch { Failure(mark, 7); }
    mark = body.GetPosition();
    try { body.Write(uint16(8)); body.Write(float(x.LightTrailLinearHue)); }
    catch { Failure(mark, 8); }
    mark = body.GetPosition();
    try { body.Write(uint16(9)); body.Write(uint(x.PlaygroundRoundNum)); }
    catch { Failure(mark, 9); }
    mark = body.GetPosition();
    try { body.Write(uint16(10)); Text(x.GameStateName); }
    catch { Failure(mark, 10); }
    mark = body.GetPosition();
    try { body.Write(uint16(11)); body.Write(int(x.PlayerType)); }
    catch { Failure(mark, 11); }
    mark = body.GetPosition();
    try { body.Write(uint16(12)); body.Write(uint(x.State)); }
    catch { Failure(mark, 12); }
    mark = body.GetPosition();
    try { body.Write(uint16(13)); body.Write(uint(x.ChallengeSequenceNumber)); }
    catch { Failure(mark, 13); }
    mark = body.GetPosition();
    try { body.Write(uint16(14)); body.Write(int(x.SpectatorMode)); }
    catch { Failure(mark, 14); }
    mark = body.GetPosition();
    try { body.Write(uint16(15)); body.Write(uint8(x.WishSpectator ? 1 : 0)); }
    catch { Failure(mark, 15); }
    mark = body.GetPosition();
    try { body.Write(uint16(16)); body.Write(uint8(x.ForcedSpectator ? 1 : 0)); }
    catch { Failure(mark, 16); }
  }

void Read_CTrackManiaPlayerInfo(CTrackManiaPlayerInfo@ x, const string &in path, uint depth) {
    if (Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(28, path, Limit); return; }
    objects++;
    if (x is null) { Section(28, path, Missing); return; }
    Section(28, path);
    uint64 mark;
    mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(uint(x.Id.Value)); }
    catch { Failure(mark, 1); }
    mark = body.GetPosition();
    try { body.Write(uint16(2)); if (!Wide(x.Name)) { Failure(mark, 2, Unsupported); } }
    catch { Failure(mark, 2); }
    mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(uint8(x.ReadyToGoNext ? 1 : 0)); }
    catch { Failure(mark, 3); }
    mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(uint(x.ReadyEnum)); }
    catch { Failure(mark, 4); }
    mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(int(x.PlayerType)); }
    catch { Failure(mark, 5); }
    mark = body.GetPosition();
    try { body.Write(uint16(6)); body.Write(uint(x.State)); }
    catch { Failure(mark, 6); }
    mark = body.GetPosition();
    try { body.Write(uint16(7)); body.Write(uint8(x.IsFakeUser ? 1 : 0)); }
    catch { Failure(mark, 7); }
    mark = body.GetPosition();
    try { body.Write(uint16(8)); body.Write(uint(x.PlaygroundRoundNum)); }
    catch { Failure(mark, 8); }
    mark = body.GetPosition();
    try { body.Write(uint16(9)); body.Write(uint(x.ChallengeSequenceNumber)); }
    catch { Failure(mark, 9); }
  }

void Read_CGameCtnMenusManiaPlanet(CGameCtnMenusManiaPlanet@ x, const string &in path, uint depth) {
    if (Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(29, path, Limit); return; }
    objects++;
    if (x is null) { Section(29, path, Missing); return; }
    Section(29, path);
    uint64 mark;
    mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(uint(x.HotSeatTime)); }
    catch { Failure(mark, 1); }
    mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(uint(x.HotSeatTries)); }
    catch { Failure(mark, 2); }
    mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(int(x.HotSeatGameMode)); }
    catch { Failure(mark, 3); }
    mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(uint8(x.SplitScreen_2Players ? 1 : 0)); }
    catch { Failure(mark, 4); }
    mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(uint8(x.SplitScreen_3Players ? 1 : 0)); }
    catch { Failure(mark, 5); }
    mark = body.GetPosition();
    try { body.Write(uint16(6)); body.Write(uint8(x.SplitScreen_4Players ? 1 : 0)); }
    catch { Failure(mark, 6); }
    mark = body.GetPosition();
    try { body.Write(uint16(7)); body.Write(uint8(x.SplitScreen_ScoreLeft ? 1 : 0)); }
    catch { Failure(mark, 7); }
    mark = body.GetPosition();
    try { body.Write(uint16(8)); body.Write(uint8(x.SplitScreen_ScoreMiddle ? 1 : 0)); }
    catch { Failure(mark, 8); }
    mark = body.GetPosition();
    try { body.Write(uint16(9)); body.Write(uint8(x.SplitScreen_ScoreRight ? 1 : 0)); }
    catch { Failure(mark, 9); }
    mark = body.GetPosition();
    try { body.Write(uint16(10)); body.Write(uint8(x.SplitScreen_SplitVertical ? 1 : 0)); }
    catch { Failure(mark, 10); }
    mark = body.GetPosition();
    try { body.Write(uint16(11)); body.Write(uint8(x.SplitScreen_SplitHorizontal ? 1 : 0)); }
    catch { Failure(mark, 11); }
    mark = body.GetPosition();
    try { body.Write(uint16(12)); body.Write(uint(x.MenuSplitScreenMode_TeamTime)); }
    catch { Failure(mark, 12); }
    mark = body.GetPosition();
    try { body.Write(uint16(13)); body.Write(uint(x.MenuSplitScreenMode_PartyTime)); }
    catch { Failure(mark, 13); }
    mark = body.GetPosition();
    try { body.Write(uint16(14)); body.Write(uint(x.MenuSplitScreenMode_CompetitionPoints)); }
    catch { Failure(mark, 14); }
    mark = body.GetPosition();
    try { body.Write(uint16(15)); body.Write(int(x.ChallengeDifficulty)); }
    catch { Failure(mark, 15); }
    mark = body.GetPosition();
    try { body.Write(uint16(16)); uint count = x.MenuMultiLocal_SetUsedPlayersCount.Length;
      if (count > MaxItems) { Failure(mark, 16, Limit); }
      else {
        body.Write(count);
        for (uint j = 0; j < count && !Full(); j++) {
          body.Write(uint8(x.MenuMultiLocal_SetUsedPlayersCount[j] ? 1 : 0));
        }
      } }
    catch { Failure(mark, 16); }
    mark = body.GetPosition();
    try { if (results || (setup && ProbeNameId.Length > 0 && x.Menus !is null && x.Menus.CurrentFrame is approvedFrame && VerifiedFocus(x.Menus))) { body.Write(uint16(17)); Text(x.SelectedName); } else Skip(17, Excluded); }
    catch { Failure(mark, 17); }
    mark = body.GetPosition();
    try { body.Write(uint16(18)); body.Write(uint(x.MenuChooseChallenge_ChallengesCount)); }
    catch { Failure(mark, 18); }
    mark = body.GetPosition();
    try { body.Write(uint16(19)); body.Write(uint8(x.MenuChooseChallenge_Flatten ? 1 : 0)); }
    catch { Failure(mark, 19); }
    mark = body.GetPosition();
    try { body.Write(uint16(20)); body.Write(uint8(x.MenuChooseChallenge_SortByName ? 1 : 0)); }
    catch { Failure(mark, 20); }
    mark = body.GetPosition();
    try { body.Write(uint16(21)); body.Write(uint8(x.MenuChooseChallenge_SortOrderAsc ? 1 : 0)); }
    catch { Failure(mark, 21); }
    mark = body.GetPosition();
    try { if (results) { body.Write(uint16(22)); if (!Wide(x.SelectedNickname)) { Failure(mark, 22, Unsupported); } } else Skip(22, Excluded); }
    catch { Failure(mark, 22); }
    try {
      if ((setup || results)) {
      Read_CGameMenu(x.Menus, path + ".Menus", depth+1);
    }
    } catch { Section(32, path + ".Menus", Unreadable); }
    try {
      if ((setup || results)) {
      Read_CGameMenu(x.InGameDialogs, path + ".InGameDialogs", depth+1);
    }
    } catch { Section(32, path + ".InGameDialogs", Unreadable); }
    try {
      if ((setup || results)) {
      Read_CGameManiaAppTitle(x.MenuCustom_CurrentManiaApp, path + ".MenuCustom_CurrentManiaApp", depth+1);
    }
    } catch { Section(36, path + ".MenuCustom_CurrentManiaApp", Unreadable); }
    try {
      if ((setup || results)) {
      Read_CGameManialinkScriptHandler(x.ManialinkScriptHandlerMenus, path + ".ManialinkScriptHandlerMenus", depth+1);
    }
    } catch { Section(42, path + ".ManialinkScriptHandlerMenus", Unreadable); }
    try {
      if (!setup) {
      Read_CGameCtnChallenge(x.CurGameChallenge, path + ".CurGameChallenge", depth+1);
    }
    } catch { Section(115, path + ".CurGameChallenge", Unreadable); }
    try {
      if (!setup) {
      Read_CGameCtnChallengeInfo(x.SelectedChallengeInfo, path + ".SelectedChallengeInfo", depth+1);
    }
    } catch { Section(117, path + ".SelectedChallengeInfo", Unreadable); }
  }

void Read_CTrackManiaMenus(CTrackManiaMenus@ x, const string &in path, uint depth) {
    if (Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(31, path, Limit); return; }
    objects++;
    if (x is null) { Section(31, path, Missing); return; }
    Section(31, path);
    uint64 mark;
    mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(uint(x.LastPage)); }
    catch { Failure(mark, 1); }
    mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(int(x.Medal)); }
    catch { Failure(mark, 2); }
    mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(uint(x.CampaignChallengeNumber)); }
    catch { Failure(mark, 3); }
    mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(uint(x.LastScore)); }
    catch { Failure(mark, 4); }
    mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(uint(x.LastRecord)); }
    catch { Failure(mark, 5); }
    mark = body.GetPosition();
    try { body.Write(uint16(6)); body.Write(int(x.NetworkGameMode)); }
    catch { Failure(mark, 6); }
    mark = body.GetPosition();
    try { body.Write(uint16(7)); if (!Wide(x.NetworkGameModeName)) { Failure(mark, 7, Unsupported); } }
    catch { Failure(mark, 7); }
    mark = body.GetPosition();
    try { body.Write(uint16(8)); body.Write(uint(x.MedalsCount)); }
    catch { Failure(mark, 8); }
    mark = body.GetPosition();
    try { body.Write(uint16(9)); body.Write(uint(x.MenuCampaignChallenges_Level)); }
    catch { Failure(mark, 9); }
    mark = body.GetPosition();
    try { body.Write(uint16(10)); body.Write(uint8(x.DialogChallengeResult_IsPaused ? 1 : 0)); }
    catch { Failure(mark, 10); }
    mark = body.GetPosition();
    try { body.Write(uint16(11)); body.Write(uint8(x.DialogChallengeResult_IsPlaying ? 1 : 0)); }
    catch { Failure(mark, 11); }
  }

void Read_CGameMenu(CGameMenu@ x, const string &in path, uint depth) {
    if (Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(32, path, Limit); return; }
    objects++;
    if (x is null) { Section(32, path, Missing); return; }
    if (x.CurrentFrame is null || !x.CurrentFrame.IsVisible || (!results && x.CurrentFrame !is approvedFrame)) return;
    Section(32, path);
    uint64 mark;
    mark = body.GetPosition();
    try { body.Write(uint16(1)); Text(x.IdName); }
    catch { Failure(mark, 1); }
    mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(int(x.MenuOrder)); }
    catch { Failure(mark, 2); }
    mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(uint8(x.EnableFrameStack ? 1 : 0)); }
    catch { Failure(mark, 3); }
    try {
      if ((setup || results)) {
      Read_CGameMenuFrame(x.CurrentFrame, path + ".CurrentFrame", depth+1);
    }
    } catch { Section(34, path + ".CurrentFrame", Unreadable); }
    try {
      if ((setup || results)) {
      {
    auto candidate = cast<CControlEntry>(x.CurrentFocusedControl);
    if (candidate !is null) Read_CControlEntry(candidate, path + ".CurrentFocusedControl", depth+1);
    else Section(46, path + ".CurrentFocusedControl", x.CurrentFocusedControl is null ? Missing : WrongClass);
  }
    }
    } catch { Section(46, path + ".CurrentFocusedControl", Unreadable); }
  }

void Read_CGameMenuFrame(CGameMenuFrame@ x, const string &in path, uint depth) {
    if (Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(34, path, Limit); return; }
    objects++;
    if (x is null) { Section(34, path, Missing); return; }
    Section(34, path);
    uint64 mark;
    mark = body.GetPosition();
    try { body.Write(uint16(1)); Text(x.IdName); }
    catch { Failure(mark, 1); }
    mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(uint8(x.IsVisible ? 1 : 0)); }
    catch { Failure(mark, 2); }
    mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(uint8(x.IsFocused ? 1 : 0)); }
    catch { Failure(mark, 3); }
    mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(uint8(x.IsSelected ? 1 : 0)); }
    catch { Failure(mark, 4); }
    try {
      if (results) {
      uint n = x.Childs.Length;
      if (n == 0) Section(46, path + ".Childs", Empty);
      uint stop = 128;
      if (n > stop) Section(46, path + ".Childs", Limit);
      for (uint i = 0; i < n && i < stop && !Full(); i++) {
        if (objects >= MaxObjects) { Section(46, path + ".Childs", Limit); break; }
        try {
          if (x.Childs[i] is null || !x.Childs[i].IsVisible) continue;
          if (results) {
    auto candidate = cast<CControlEntry>(x.Childs[i]);
    if (candidate !is null) Read_CControlEntry(candidate, path + ".Childs" + "[" + i + "]", depth+1);
  }
if (results) {
    auto candidate = cast<CControlLabel>(x.Childs[i]);
    if (candidate !is null) Read_CControlLabel(candidate, path + ".Childs" + "[" + i + "]", depth+1);
  }
{
    auto candidate = cast<CControlContainer>(x.Childs[i]);
    if (candidate !is null) Read_CControlContainer(candidate, path + ".Childs" + "[" + i + "]", depth+1);
  }
        } catch { Section(46, path + ".Childs" + "[" + i + "]", Unreadable); }
      }
    }
    } catch { Section(46, path + ".Childs", Unreadable); }
  }

void Queue_CGameManiaAppTitle(CGameManiaAppTitle@ x, const string &in path, uint depth = 0) {
    if (x is null) { Section(18, path + ".PendingEvents", Missing); return; }
    try {
      uint n = x.PendingEvents.Length;
      if (n == 0) Section(18, path + ".PendingEvents", Empty);
      uint stop = 512;
      if (n > stop) Section(18, path + ".PendingEvents", Limit);
      for (uint i = 0; i < n && i < stop && !Full(); i++) {
        if (objects >= MaxObjects) { Section(18, path + ".PendingEvents", Limit); break; }
        try {
          Read_CGameManiaAppScriptEvent(x.PendingEvents[i], path + ".PendingEvents" + "[" + i + "]", depth+1);
        } catch { Section(18, path + ".PendingEvents" + "[" + i + "]", Unreadable); }
      }
    } catch { Section(18, path + ".PendingEvents", Unreadable); }
  }

void QueueLayers(CGameManiaAppTitle@ x, const string &in path) {
    if (x is null) return;
    try {
      if (!x.IsVisible) return;
      uint n = x.UILayers.Length;
      if (n > 512) Section(38, path + ".UILayers", Limit);
      for (uint i = 0; i < n && i < 512 && !Full(); i++) {
        try {
          auto layer = x.UILayers[i];
          if (layer is null || !layer.IsVisible) continue;
          auto page = layer.LocalPage;
          if (page is null || page.ScriptHandler is null) continue;
          string source = path + ".UILayers[" + i + "].LocalPage.ScriptHandler";
          auto handler = page.ScriptHandler;
          if (handler is null) Section(42, source, WrongClass);
          else Queue_CGameManialinkScriptHandler(handler, source);
        } catch { Section(38, path + ".UILayers[" + i + "]", Unreadable); }
      }
    } catch { Section(38, path + ".UILayers", Unreadable); }
  }

void Read_CGameManiaAppTitle(CGameManiaAppTitle@ x, const string &in path, uint depth) {
    if (Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(36, path, Limit); return; }
    objects++;
    if (x is null) { Section(36, path, Missing); return; }
    Section(36, path);
    uint64 mark;
    mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(int(x.Now)); }
    catch { Failure(mark, 1); }
    mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(uint8(x.IsVisible ? 1 : 0)); }
    catch { Failure(mark, 2); }
    mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(uint8(x.LoadingScreenRequireKeyPressed ? 1 : 0)); }
    catch { Failure(mark, 3); }
    mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(uint8(x.EnableMenuNavigationInputs ? 1 : 0)); }
    catch { Failure(mark, 4); }
    Queue_CGameManiaAppTitle(x, path, depth);
    try {
      if (x.IsVisible) {
      uint n = x.UILayers.Length;
      if (n == 0) Section(38, path + ".UILayers", Empty);
      uint stop = 512;
      if (n > stop) Section(38, path + ".UILayers", Limit);
      for (uint i = 0; i < n && i < stop && !Full(); i++) {
        if (objects >= MaxObjects) { Section(38, path + ".UILayers", Limit); break; }
        try {
          Read_CGameUILayer(x.UILayers[i], path + ".UILayers" + "[" + i + "]", depth+1);
        } catch { Section(38, path + ".UILayers" + "[" + i + "]", Unreadable); }
      }
    }
    } catch { Section(38, path + ".UILayers", Unreadable); }
  }

void Read_CGameUILayer(CGameUILayer@ x, const string &in path, uint depth) {
    if (Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(38, path, Limit); return; }
    objects++;
    if (x is null) { Section(38, path, Missing); return; }
    if (!x.IsVisible) return;
    Section(38, path);
    uint64 mark;
    mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(uint8(x.IsVisible ? 1 : 0)); }
    catch { Failure(mark, 1); }
    mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(uint8(x.AnimInProgress ? 1 : 0)); }
    catch { Failure(mark, 2); }
    mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(int(x.Type)); }
    catch { Failure(mark, 3); }
    mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(int(x.InAnimation)); }
    catch { Failure(mark, 4); }
    mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(int(x.OutAnimation)); }
    catch { Failure(mark, 5); }
    mark = body.GetPosition();
    try { body.Write(uint16(6)); body.Write(int(x.InOutAnimation)); }
    catch { Failure(mark, 6); }
    mark = body.GetPosition();
    try { body.Write(uint16(7)); Text(x.AttachId); }
    catch { Failure(mark, 7); }
    try {
      if ((setup || results)) {
      Read_CGameManialinkPage(x.LocalPage, path + ".LocalPage", depth+1);
    }
    } catch { Section(40, path + ".LocalPage", Unreadable); }
  }

void Read_CGameManialinkPage(CGameManialinkPage@ x, const string &in path, uint depth) {
    if (Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(40, path, Limit); return; }
    objects++;
    if (x is null) { Section(40, path, Missing); return; }
    bool pageVisible = false;
    try { auto sourceHandler = x.ScriptHandler;
      pageVisible = sourceHandler is null || sourceHandler.PageIsVisible; }
    catch { pageVisible = false; }
    Section(40, path);
    uint64 mark;
    mark = body.GetPosition();
    try { body.Write(uint16(1)); Text(x.IdName); }
    catch { Failure(mark, 1); }
    mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(uint8(x.LinksInhibited ? 1 : 0)); }
    catch { Failure(mark, 2); }
    try {
      if ((setup || results) && pageVisible) {
      Read_CGameManialinkFrame(x.MainFrame, path + ".MainFrame", depth+1);
    }
    } catch { Section(23, path + ".MainFrame", Unreadable); }
    try {
      Read_CGameManialinkScriptHandler(x.ScriptHandler, path + ".ScriptHandler", depth+1);
    } catch { Section(42, path + ".ScriptHandler", Unreadable); }
  }

void Queue_CGameManialinkScriptHandler(CGameManialinkScriptHandler@ x, const string &in path, uint depth = 0) {
    if (x is null) { Section(16, path + ".PendingEvents", Missing); return; }
    bool pageVisible = false;
    try { if (setup || results) pageVisible = x.PageIsVisible; }
    catch { pageVisible = false; }
    try {
      uint n = x.PendingEvents.Length;
      if (n == 0) Section(16, path + ".PendingEvents", Empty);
      uint stop = 512;
      if (n > stop) Section(16, path + ".PendingEvents", Limit);
      for (uint i = 0; i < n && i < stop && !Full(); i++) {
        if (objects >= MaxObjects) { Section(16, path + ".PendingEvents", Limit); break; }
        try {
          Read_CGameManialinkScriptEvent(x.PendingEvents[i], path + ".PendingEvents" + "[" + i + "]", depth+1, pageVisible);
        } catch { Section(16, path + ".PendingEvents" + "[" + i + "]", Unreadable); }
      }
    } catch { Section(16, path + ".PendingEvents", Unreadable); }
  }

void Read_CGameManialinkScriptHandler(CGameManialinkScriptHandler@ x, const string &in path, uint depth) {
    if (Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(42, path, Limit); return; }
    objects++;
    if (x is null) { Section(42, path, Missing); return; }
    Section(42, path);
    uint64 mark;
    mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(uint8(x.PageIsVisible ? 1 : 0)); }
    catch { Failure(mark, 1); }
    mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(uint(x.Now)); }
    catch { Failure(mark, 2); }
    mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(uint(x.Period)); }
    catch { Failure(mark, 3); }
    mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(uint(x.CurrentTime)); }
    catch { Failure(mark, 4); }
    mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(uint8(x.EnableMenuNavigationInputs ? 1 : 0)); }
    catch { Failure(mark, 5); }
    mark = body.GetPosition();
    try { body.Write(uint16(6)); body.Write(uint8(x.IsMenuNavigationForeground ? 1 : 0)); }
    catch { Failure(mark, 6); }
    mark = body.GetPosition();
    try { body.Write(uint16(7)); body.Write(uint8(x.Dbg_WarnOnDroppedEvents ? 1 : 0)); }
    catch { Failure(mark, 7); }
    Queue_CGameManialinkScriptHandler(x, path, depth);
    try {
      if ((setup || results) && !path.EndsWith(".ScriptHandler") && x.PageIsVisible) {
      Read_CGameManialinkPage(x.Page, path + ".Page", depth+1);
    }
    } catch { Section(40, path + ".Page", Unreadable); }
  }

void Read_CGameManialinkEntry(CGameManialinkEntry@ x, const string &in path, uint depth) {
    if (Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(44, path, Limit); return; }
    objects++;
    if (x is null) { Section(44, path, Missing); return; }
    if ((!setup && !results) || !VisibleEntry(x)) return;
    Section(44, path);
    uint64 mark;
    mark = body.GetPosition();
    try { body.Write(uint16(1)); Text(x.ControlId); }
    catch { Failure(mark, 1); }
    mark = body.GetPosition();
    try { if ((ProbeNameId.Length > 0 && x.ControlId == ProbeNameId) || (results && Initials(x.Value))) { body.Write(uint16(2)); if (!Wide(x.Value)) { Failure(mark, 2, Unsupported); } } else Skip(2, Excluded); }
    catch { Failure(mark, 2); }
    mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(int(x.TextFormat)); }
    catch { Failure(mark, 3); }
    mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(uint8(x.Visible ? 1 : 0)); }
    catch { Failure(mark, 4); }
    mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(uint8(x.IsFocused ? 1 : 0)); }
    catch { Failure(mark, 5); }
    mark = body.GetPosition();
    try { body.Write(uint16(6)); body.Write(int(x.MaxLine)); }
    catch { Failure(mark, 6); }
    try {
      if ((setup || results)) {
      {
    auto candidate = cast<CControlEntry>(x.Control);
    if (candidate !is null) Read_CControlEntry(candidate, path + ".Control", depth+1);
    else Section(46, path + ".Control", x.Control is null ? Missing : WrongClass);
  }
    }
    } catch { Section(46, path + ".Control", Unreadable); }
  }

void Read_CControlEntry(CControlEntry@ x, const string &in path, uint depth) {
    if (Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(46, path, Limit); return; }
    objects++;
    if (x is null) { Section(46, path, Missing); return; }
    if ((!setup && !results) || x.IsPassword || x.IsNewPassword || !x.IsVisible) return;
    Section(46, path);
    uint64 mark;
    mark = body.GetPosition();
    try { body.Write(uint16(1)); Text(x.IdName); }
    catch { Failure(mark, 1); }
    mark = body.GetPosition();
    try { if ((ProbeNameId.Length > 0 && x.IdName == ProbeNameId) || (results && Initials(x.String))) { body.Write(uint16(2)); if (!Wide(x.String)) { Failure(mark, 2, Unsupported); } } else Skip(2, Excluded); }
    catch { Failure(mark, 2); }
    mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(int(x.Type)); }
    catch { Failure(mark, 3); }
    mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(uint(x.MaxLength)); }
    catch { Failure(mark, 4); }
    mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(int(x.MaxLine)); }
    catch { Failure(mark, 5); }
    mark = body.GetPosition();
    try { body.Write(uint16(6)); body.Write(int(x.TextMode)); }
    catch { Failure(mark, 6); }
    mark = body.GetPosition();
    try { body.Write(uint16(7)); body.Write(uint8(x.IsFocused ? 1 : 0)); }
    catch { Failure(mark, 7); }
    mark = body.GetPosition();
    try { body.Write(uint16(8)); body.Write(uint8(x.IsReadOnly ? 1 : 0)); }
    catch { Failure(mark, 8); }
    mark = body.GetPosition();
    try { body.Write(uint16(9)); body.Write(uint8(x.IsVisible ? 1 : 0)); }
    catch { Failure(mark, 9); }
    mark = body.GetPosition();
    try { body.Write(uint16(10)); body.Write(uint8(x.ValidateOnLostFocus ? 1 : 0)); }
    catch { Failure(mark, 10); }
  }

void Read_CGameTeamProfile(CGameTeamProfile@ x, const string &in path, uint depth) {
    if (Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(48, path, Limit); return; }
    objects++;
    if (x is null) { Section(48, path, Missing); return; }
    Section(48, path);
    uint64 mark;
    mark = body.GetPosition();
    try { body.Write(uint16(1)); if (!Wide(x.Name)) { Failure(mark, 1, Unsupported); } }
    catch { Failure(mark, 1); }
    mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(float(x.ColorLinearHuePrimary)); }
    catch { Failure(mark, 2); }
    mark = body.GetPosition();
    try { body.Write(uint16(3)); Vector(x.ColorPrimaryAsColor); }
    catch { Failure(mark, 3); }
    mark = body.GetPosition();
    try { body.Write(uint16(4)); Vector(x.ColorPrimary); }
    catch { Failure(mark, 4); }
    mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(float(x.ColorLinearHueSecondary)); }
    catch { Failure(mark, 5); }
    mark = body.GetPosition();
    try { body.Write(uint16(6)); Vector(x.ColorSecondaryAsColor); }
    catch { Failure(mark, 6); }
    mark = body.GetPosition();
    try { body.Write(uint16(7)); Vector(x.ColorSecondary); }
    catch { Failure(mark, 7); }
    mark = body.GetPosition();
    try { body.Write(uint16(8)); if (!Wide(x.ColorText)) { Failure(mark, 8, Unsupported); } }
    catch { Failure(mark, 8); }
    mark = body.GetPosition();
    try { body.Write(uint16(9)); if (!Wide(x.ColorizedName)) { Failure(mark, 9, Unsupported); } }
    catch { Failure(mark, 9); }
  }

void Read_CTrackMania(CGameManiaPlanet@ x, const string &in path, uint depth) {
    if (Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(50, path, Limit); return; }
    objects++;
    if (x is null) { Section(50, path, Missing); return; }
    Section(50, path);
    uint64 mark;
    mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(uint8(x.Operation_InProgress ? 1 : 0)); }
    catch { Failure(mark, 1); }
    mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(int(x.VehicleCollectionId)); }
    catch { Failure(mark, 2); }
    mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(uint8(x.CanModifyWithoutInvalidate ? 1 : 0)); }
    catch { Failure(mark, 3); }
    try {
      if (!setup) {
      {
    auto candidate = cast<CTrackManiaRaceMultiLocal>(x.CurrentPlayground);
    if (candidate !is null) Read_CTrackManiaRaceMultiLocal(candidate, path + ".CurrentPlayground", depth+1);
    else Section(25, path + ".CurrentPlayground", x.CurrentPlayground is null ? Missing : WrongClass);
  }
Read_CGamePlayground(x.CurrentPlayground, path + ".CurrentPlayground", depth+1);
{
    auto candidate = cast<CTrackManiaRace>(x.CurrentPlayground);
    if (candidate !is null) Read_CTrackManiaRace(candidate, path + ".CurrentPlayground", depth+1);
    else Section(67, path + ".CurrentPlayground", x.CurrentPlayground is null ? Missing : WrongClass);
  }
{
    auto candidate = cast<CGameCtnPlayground>(x.CurrentPlayground);
    if (candidate !is null) Read_CGameCtnPlayground(candidate, path + ".CurrentPlayground", depth+1);
    else Section(164, path + ".CurrentPlayground", x.CurrentPlayground is null ? Missing : WrongClass);
  }
{
    auto candidate = cast<CTrackManiaRace1PGhosts>(x.CurrentPlayground);
    if (candidate !is null) Read_CTrackManiaRace1PGhosts(candidate, path + ".CurrentPlayground", depth+1);
    else Section(182, path + ".CurrentPlayground", x.CurrentPlayground is null ? Missing : WrongClass);
  }
    }
    } catch { Section(25, path + ".CurrentPlayground", Unreadable); }
    try {
      if (!setup) {
      {
    auto candidate = cast<CTrackManiaNetwork>(x.Network);
    if (candidate !is null) Read_CTrackManiaNetwork(candidate, path + ".Network", depth+1);
    else Section(54, path + ".Network", x.Network is null ? Missing : WrongClass);
  }
    }
    } catch { Section(54, path + ".Network", Unreadable); }
    try {
      if (!setup) {
      Read_CGamePlaygroundScript(x.PlaygroundScript, path + ".PlaygroundScript", depth+1);
{
    auto candidate = cast<CTrackManiaRaceRules>(x.PlaygroundScript);
    if (candidate !is null) Read_CTrackManiaRaceRules(candidate, path + ".PlaygroundScript", depth+1);
    else Section(66, path + ".PlaygroundScript", x.PlaygroundScript is null ? Missing : WrongClass);
  }
    }
    } catch { Section(56, path + ".PlaygroundScript", Unreadable); }
    try {
      if ((setup || results)) {
      uint n = x.ActiveMenus.Length;
      if (n == 0) Section(32, path + ".ActiveMenus", Empty);
      uint stop = 512;
      if (n > stop) Section(32, path + ".ActiveMenus", Limit);
      for (uint i = 0; i < n && i < stop && !Full(); i++) {
        if (objects >= MaxObjects) { Section(32, path + ".ActiveMenus", Limit); break; }
        try {
          Read_CGameMenu(x.ActiveMenus[i], path + ".ActiveMenus" + "[" + i + "]", depth+1);
        } catch { Section(32, path + ".ActiveMenus" + "[" + i + "]", Unreadable); }
      }
    }
    } catch { Section(32, path + ".ActiveMenus", Unreadable); }
    try {
      if (!setup) {
      auto tm = cast<CTrackMania>(x);
      if (tm is null) Section(62, path + ".MatchSettings", WrongClass);
      else { uint n = tm.MatchSettings.Length;
      if (n == 0) Section(62, path + ".MatchSettings", Empty);
      uint stop = 512;
      if (n > stop) Section(62, path + ".MatchSettings", Limit);
      for (uint i = 0; i < n && i < stop && !Full(); i++) {
        if (objects >= MaxObjects) { Section(62, path + ".MatchSettings", Limit); break; }
        try {
          if (tm.MatchSettings[i] is null || !tm.MatchSettings[i].Selected) continue;
          Read_CTrackManiaMatchSettings(tm.MatchSettings[i], path + ".MatchSettings" + "[" + i + "]", depth+1);
        } catch { Section(62, path + ".MatchSettings" + "[" + i + "]", Unreadable); }
      } }
    }
    } catch { Section(62, path + ".MatchSettings", Unreadable); }
    try {
      if (!setup) {
      Read_CGameCamera(x.GameCamera, path + ".GameCamera", depth+1);
    }
    } catch { Section(92, path + ".GameCamera", Unreadable); }
    try {
      if (!setup) {
      Read_CGameOfficialRecord(x.CurrentOfficialRecord, path + ".CurrentOfficialRecord", depth+1);
    }
    } catch { Section(99, path + ".CurrentOfficialRecord", Unreadable); }
    try {
      if (!setup) {
      Read_CGameCtnChallenge(x.Challenge, path + ".Challenge", depth+1);
    }
    } catch { Section(115, path + ".Challenge", Unreadable); }
    try {
      if (!setup && mapActive && !setup) {
      Read_CGameCtnCampaign(x.CurrentCampaign, path + ".CurrentCampaign", depth+1);
    }
    } catch { Section(121, path + ".CurrentCampaign", Unreadable); }
    try {
      Read_CGameCtnMenusManiaPlanet(x.MenuManager, path + ".MenuManager", depth+1);
{
    auto candidate = cast<CTrackManiaMenus>(x.MenuManager);
    if (candidate !is null) Read_CTrackManiaMenus(candidate, path + ".MenuManager", depth+1);
    else Section(31, path + ".MenuManager", x.MenuManager is null ? Missing : WrongClass);
  }
    } catch { Section(29, path + ".MenuManager", Unreadable); }
  }

void Read_CGamePlayground(CGamePlayground@ x, const string &in path, uint depth) {
    if (Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(52, path, Limit); return; }
    objects++;
    if (x is null) { Section(52, path, Missing); return; }
    Section(52, path);
    uint64 mark;
    mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(uint(x.Id.Value)); }
    catch { Failure(mark, 1); }
    mark = body.GetPosition();
    try { body.Write(uint16(2)); Text(x.IdName); }
    catch { Failure(mark, 2); }
    mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(uint8(x.GameTerminals_IsBlackOut ? 1 : 0)); }
    catch { Failure(mark, 3); }
    mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(uint8(x.GameTerminals_BlackOut_Auto2dVr ? 1 : 0)); }
    catch { Failure(mark, 4); }
    try {
      uint n = x.Players.Length;
      if (n == 0) Section(1, path + ".Players", Empty);
      uint stop = 512;
      if (n > stop) Section(1, path + ".Players", Limit);
      for (uint i = 0; i < n && i < stop && !Full(); i++) {
        if (objects >= MaxObjects) { Section(1, path + ".Players", Limit); break; }
        try {
          {
    auto candidate = cast<CTrackManiaPlayer>(x.Players[i]);
    if (candidate !is null) Read_CTrackManiaPlayer(candidate, path + ".Players" + "[" + i + "]", depth+1);
    else Section(1, path + ".Players" + "[" + i + "]", x.Players[i] is null ? Missing : WrongClass);
  }
Read_CGamePlayer(x.Players[i], path + ".Players" + "[" + i + "]", depth+1);
        } catch { Section(1, path + ".Players" + "[" + i + "]", Unreadable); }
      }
    } catch { Section(1, path + ".Players", Unreadable); }
    try {
      uint n = x.GameTerminals.Length;
      if (n == 0) Section(78, path + ".GameTerminals", Empty);
      uint stop = 512;
      if (n > stop) Section(78, path + ".GameTerminals", Limit);
      for (uint i = 0; i < n && i < stop && !Full(); i++) {
        if (objects >= MaxObjects) { Section(78, path + ".GameTerminals", Limit); break; }
        try {
          Read_CGameTerminal(x.GameTerminals[i], path + ".GameTerminals" + "[" + i + "]", depth+1);
        } catch { Section(78, path + ".GameTerminals" + "[" + i + "]", Unreadable); }
      }
    } catch { Section(78, path + ".GameTerminals", Unreadable); }
    try {
      Read_CGameAnalyzer(x.Analyzer, path + ".Analyzer", depth+1);
    } catch { Section(72, path + ".Analyzer", Unreadable); }
    try {
      {
    auto candidate = cast<CTrackManiaRaceInterface>(x.Interface);
    if (candidate !is null) Read_CTrackManiaRaceInterface(candidate, path + ".Interface", depth+1);
    else Section(80, path + ".Interface", x.Interface is null ? Missing : WrongClass);
  }
Read_CGamePlaygroundInterface(x.Interface, path + ".Interface", depth+1);
    } catch { Section(80, path + ".Interface", Unreadable); }
    try {
      uint n = x.UIConfigs.Length;
      if (n == 0) Section(87, path + ".UIConfigs", Empty);
      uint stop = 512;
      if (n > stop) Section(87, path + ".UIConfigs", Limit);
      for (uint i = 0; i < n && i < stop && !Full(); i++) {
        if (objects >= MaxObjects) { Section(87, path + ".UIConfigs", Limit); break; }
        try {
          Read_CGamePlaygroundUIConfig(x.UIConfigs[i], path + ".UIConfigs" + "[" + i + "]", depth+1);
        } catch { Section(87, path + ".UIConfigs" + "[" + i + "]", Unreadable); }
      }
    } catch { Section(87, path + ".UIConfigs", Unreadable); }
    try {
      Read_CGameCtnReplayRecord(x.ReplayRecord, path + ".ReplayRecord", depth+1);
    } catch { Section(112, path + ".ReplayRecord", Unreadable); }
    try {
      Read_CGameCtnReplayRecord(x.PrevReplayRecord, path + ".PrevReplayRecord", depth+1);
    } catch { Section(112, path + ".PrevReplayRecord", Unreadable); }
  }

void Read_CTrackManiaNetwork(CTrackManiaNetwork@ x, const string &in path, uint depth) {
    if (Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(54, path, Limit); return; }
    objects++;
    if (x is null) { Section(54, path, Missing); return; }
    Section(54, path);
    uint64 mark;
    mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(uint(x.NextChallengeIndex)); }
    catch { Failure(mark, 1); }
    mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(uint8(x.Spectator ? 1 : 0)); }
    catch { Failure(mark, 2); }
    mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(uint8(x.IsMultiInternet ? 1 : 0)); }
    catch { Failure(mark, 3); }
    mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(uint8(x.IsEnabled ? 1 : 0)); }
    catch { Failure(mark, 4); }
    mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(uint8(x.IsServer ? 1 : 0)); }
    catch { Failure(mark, 5); }
    mark = body.GetPosition();
    try { body.Write(uint16(6)); body.Write(int(x.LatestGamePing)); }
    catch { Failure(mark, 6); }
    mark = body.GetPosition();
    try { body.Write(uint16(7)); body.Write(int(x.LatestHumanPing)); }
    catch { Failure(mark, 7); }
    mark = body.GetPosition();
    try { body.Write(uint16(8)); body.Write(float(x.LatestEpsilon)); }
    catch { Failure(mark, 8); }
    mark = body.GetPosition();
    try { body.Write(uint16(9)); body.Write(float(x.SmoothedEpsilon)); }
    catch { Failure(mark, 9); }
    mark = body.GetPosition();
    try { body.Write(uint16(10)); body.Write(float(x.PacketLossRate)); }
    catch { Failure(mark, 10); }
    mark = body.GetPosition();
    try { body.Write(uint16(11)); body.Write(uint8(x.CurrentRaceIsValid ? 1 : 0)); }
    catch { Failure(mark, 11); }
    mark = body.GetPosition();
    try { body.Write(uint16(12)); body.Write(uint8(x.ForceEndRound ? 1 : 0)); }
    catch { Failure(mark, 12); }
    mark = body.GetPosition();
    try { body.Write(uint16(13)); body.Write(uint(x.WaitTimeBeforeTwoValidations)); }
    catch { Failure(mark, 13); }
    mark = body.GetPosition();
    try { body.Write(uint16(14)); body.Write(uint8(x.InGetReplaysMode ? 1 : 0)); }
    catch { Failure(mark, 14); }
    mark = body.GetPosition();
    try { body.Write(uint16(15)); body.Write(uint8(x.IsInRefereeMode ? 1 : 0)); }
    catch { Failure(mark, 15); }
    mark = body.GetPosition();
    try { body.Write(uint16(16)); body.Write(int(x.ValidationMode)); }
    catch { Failure(mark, 16); }
    try {
      Read_CTrackManiaPlayerInfo(x.PlayerInfo, path + ".PlayerInfo", depth+1);
    } catch { Section(28, path + ".PlayerInfo", Unreadable); }
    try {
      Read_CGamePlaygroundClientScriptAPI(x.PlaygroundClientScriptAPI, path + ".PlaygroundClientScriptAPI", depth+1);
    } catch { Section(60, path + ".PlaygroundClientScriptAPI", Unreadable); }
    try {
      {
    auto candidate = cast<CTrackManiaNetworkServerInfo>(x.ServerInfo);
    if (candidate !is null) Read_CTrackManiaNetworkServerInfo(candidate, path + ".ServerInfo", depth+1);
    else Section(64, path + ".ServerInfo", x.ServerInfo is null ? Missing : WrongClass);
  }
    } catch { Section(64, path + ".ServerInfo", Unreadable); }
    try {
      Read_CTrackManiaRaceRules(x.TmRaceRules, path + ".TmRaceRules", depth+1);
    } catch { Section(66, path + ".TmRaceRules", Unreadable); }
    try {
      Read_CGameScriptHandlerPlaygroundInterface(x.PlaygroundInterfaceScriptHandler, path + ".PlaygroundInterfaceScriptHandler", depth+1);
    } catch { Section(81, path + ".PlaygroundInterfaceScriptHandler", Unreadable); }
    try {
      Read_CGameManiaAppPlayground(x.ClientManiaAppPlayground, path + ".ClientManiaAppPlayground", depth+1);
    } catch { Section(83, path + ".ClientManiaAppPlayground", Unreadable); }
    try {
      Read_CGamePlaygroundUIConfigMgr(x.UIConfigMgr, path + ".UIConfigMgr", depth+1);
    } catch { Section(85, path + ".UIConfigMgr", Unreadable); }
  }

void Read_CGamePlaygroundScript(CGamePlaygroundScript@ x, const string &in path, uint depth) {
    if (Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(56, path, Limit); return; }
    objects++;
    if (x is null) { Section(56, path, Missing); return; }
    Section(56, path);
    uint64 mark;
    mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(uint(x.Id.Value)); }
    catch { Failure(mark, 1); }
    mark = body.GetPosition();
    try { body.Write(uint16(2)); Text(x.IdName); }
    catch { Failure(mark, 2); }
    mark = body.GetPosition();
    try { body.Write(uint16(3)); if (!Wide(x.ModeStatusMessage)) { Failure(mark, 3, Unsupported); } }
    catch { Failure(mark, 3); }
    mark = body.GetPosition();
    try { body.Write(uint16(4)); if (!Wide(x.ServerModeName)) { Failure(mark, 4, Unsupported); } }
    catch { Failure(mark, 4); }
    mark = body.GetPosition();
    try { body.Write(uint16(5)); if (!Wide(x.MapName)) { Failure(mark, 5, Unsupported); } }
    catch { Failure(mark, 5); }
    mark = body.GetPosition();
    try { body.Write(uint16(6)); if (!Wide(x.MapPlayerModelName)) { Failure(mark, 6, Unsupported); } }
    catch { Failure(mark, 6); }
    mark = body.GetPosition();
    try { body.Write(uint16(7)); body.Write(uint(x.Now)); }
    catch { Failure(mark, 7); }
    mark = body.GetPosition();
    try { body.Write(uint16(8)); body.Write(uint(x.Period)); }
    catch { Failure(mark, 8); }
    mark = body.GetPosition();
    try { body.Write(uint16(9)); body.Write(uint8(x.MatchEndRequested ? 1 : 0)); }
    catch { Failure(mark, 9); }
    mark = body.GetPosition();
    try { body.Write(uint16(10)); body.Write(uint8(x.ServerShutdownRequested ? 1 : 0)); }
    catch { Failure(mark, 10); }
    mark = body.GetPosition();
    try { body.Write(uint16(11)); body.Write(uint8(x.MapLoaded ? 1 : 0)); }
    catch { Failure(mark, 11); }
    mark = body.GetPosition();
    try { body.Write(uint16(12)); body.Write(uint(x.NextMapIndex)); }
    catch { Failure(mark, 12); }
    mark = body.GetPosition();
    try { body.Write(uint16(13)); body.Write(uint8(x.Solo_NewRecordSequenceInProgress ? 1 : 0)); }
    catch { Failure(mark, 13); }
    mark = body.GetPosition();
    try { body.Write(uint16(14)); body.Write(uint(x.Users_EdNbFakeUsers)); }
    catch { Failure(mark, 14); }
    mark = body.GetPosition();
    try { body.Write(uint16(15)); body.Write(uint8(x.UseMinimap ? 1 : 0)); }
    catch { Failure(mark, 15); }
    mark = body.GetPosition();
    try { body.Write(uint16(16)); body.Write(uint8(x.Replay_AutoStart ? 1 : 0)); }
    catch { Failure(mark, 16); }
    try {
      uint n = x.Users.Length;
      if (n == 0) Section(26, path + ".Users", Empty);
      uint stop = 512;
      if (n > stop) Section(26, path + ".Users", Limit);
      for (uint i = 0; i < n && i < stop && !Full(); i++) {
        if (objects >= MaxObjects) { Section(26, path + ".Users", Limit); break; }
        try {
          Read_CGamePlayerInfo(x.Users[i], path + ".Users" + "[" + i + "]", depth+1);
        } catch { Section(26, path + ".Users" + "[" + i + "]", Unreadable); }
      }
    } catch { Section(26, path + ".Users", Unreadable); }
    try {
      uint n = x.Teams.Length;
      if (n == 0) Section(48, path + ".Teams", Empty);
      uint stop = 512;
      if (n > stop) Section(48, path + ".Teams", Limit);
      for (uint i = 0; i < n && i < stop && !Full(); i++) {
        if (objects >= MaxObjects) { Section(48, path + ".Teams", Limit); break; }
        try {
          Read_CGameTeamProfile(x.Teams[i], path + ".Teams" + "[" + i + "]", depth+1);
        } catch { Section(48, path + ".Teams" + "[" + i + "]", Unreadable); }
      }
    } catch { Section(48, path + ".Teams", Unreadable); }
    try {
      if (mapActive && mapOffset == 0) {
      Read_CPlugFileTextScript(x.Script, path + ".Script", depth+1);
    }
    } catch { Section(58, path + ".Script", Unreadable); }
    try {
      Read_CGamePlaygroundUIConfigMgr(x.UIManager, path + ".UIManager", depth+1);
    } catch { Section(85, path + ".UIManager", Unreadable); }
    try {
      Read_CGameCtnChallenge(x.Map, path + ".Map", depth+1);
    } catch { Section(115, path + ".Map", Unreadable); }
    try {
      if (mapActive && !setup) {
      uint n = x.MapList.Length;
      if (n == 0) Section(117, path + ".MapList", Empty);
      uint stop = mapOffset + MapChunk;
      if (n > stop) moreMap = true;
      for (uint i = mapOffset; i < n && i < stop && !Full(); i++) {
        if (objects >= MaxObjects) { Section(117, path + ".MapList", Limit); break; }
        try {
          Read_CGameCtnChallengeInfo(x.MapList[i], path + ".MapList" + "[" + i + "]", depth+1);
        } catch { Section(117, path + ".MapList" + "[" + i + "]", Unreadable); }
      }
    }
    } catch { Section(117, path + ".MapList", Unreadable); }
  }

void Read_CPlugFileTextScript(CPlugFileTextScript@ x, const string &in path, uint depth) {
    if (Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(58, path, Limit); return; }
    objects++;
    if (x is null) { Section(58, path, Missing); return; }
    Section(58, path);
    uint64 mark;
    mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(uint(x.Id.Value)); }
    catch { Failure(mark, 1); }
    mark = body.GetPosition();
    try { body.Write(uint16(2)); Text(x.IdName); }
    catch { Failure(mark, 2); }
  }

void Read_CGamePlaygroundClientScriptAPI(CGamePlaygroundClientScriptAPI@ x, const string &in path, uint depth) {
    if (Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(60, path, Limit); return; }
    objects++;
    if (x is null) { Section(60, path, Missing); return; }
    Section(60, path);
    uint64 mark;
    mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(int(x.GameTime)); }
    catch { Failure(mark, 1); }
    mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(uint8(x.IsSpectator ? 1 : 0)); }
    catch { Failure(mark, 2); }
    mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(uint8(x.IsSpectatorClient ? 1 : 0)); }
    catch { Failure(mark, 3); }
    mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(uint8(x.UseClans ? 1 : 0)); }
    catch { Failure(mark, 4); }
    mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(uint8(x.UseForcedClans ? 1 : 0)); }
    catch { Failure(mark, 5); }
    mark = body.GetPosition();
    try { body.Write(uint16(6)); body.Write(uint8(x.IsLoadingScreen ? 1 : 0)); }
    catch { Failure(mark, 6); }
    mark = body.GetPosition();
    try { body.Write(uint16(7)); body.Write(uint8(x.DisablePlayingStateTracking ? 1 : 0)); }
    catch { Failure(mark, 7); }
    try {
      Read_CGamePlayerInfo(x.LocalUser, path + ".LocalUser", depth+1);
    } catch { Section(26, path + ".LocalUser", Unreadable); }
    try {
      uint n = x.Teams.Length;
      if (n == 0) Section(48, path + ".Teams", Empty);
      uint stop = 512;
      if (n > stop) Section(48, path + ".Teams", Limit);
      for (uint i = 0; i < n && i < stop && !Full(); i++) {
        if (objects >= MaxObjects) { Section(48, path + ".Teams", Limit); break; }
        try {
          Read_CGameTeamProfile(x.Teams[i], path + ".Teams" + "[" + i + "]", depth+1);
        } catch { Section(48, path + ".Teams" + "[" + i + "]", Unreadable); }
      }
    } catch { Section(48, path + ".Teams", Unreadable); }
    try {
      Read_CGamePlaygroundUIConfig(x.UI, path + ".UI", depth+1);
    } catch { Section(87, path + ".UI", Unreadable); }
    try {
      Read_CGameCtnChallenge(x.Map, path + ".Map", depth+1);
    } catch { Section(115, path + ".Map", Unreadable); }
  }

void Read_CTrackManiaMatchSettings(CTrackManiaMatchSettings@ x, const string &in path, uint depth) {
    if (Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(62, path, Limit); return; }
    objects++;
    if (x is null) { Section(62, path, Missing); return; }
    Section(62, path);
    uint64 mark;
    mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(uint8(x.IsSolo ? 1 : 0)); }
    catch { Failure(mark, 1); }
    mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(uint8(x.IsHotSeat ? 1 : 0)); }
    catch { Failure(mark, 2); }
    mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(uint8(x.IsLan ? 1 : 0)); }
    catch { Failure(mark, 3); }
    mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(uint8(x.IsInternet ? 1 : 0)); }
    catch { Failure(mark, 4); }
    mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(uint8(x.Selected ? 1 : 0)); }
    catch { Failure(mark, 5); }
    mark = body.GetPosition();
    try { body.Write(uint16(6)); body.Write(uint(x.SortIndex)); }
    catch { Failure(mark, 6); }
    mark = body.GetPosition();
    try { body.Write(uint16(7)); body.Write(uint8(x.RandomMapOrder ? 1 : 0)); }
    catch { Failure(mark, 7); }
    mark = body.GetPosition();
    try { body.Write(uint16(8)); body.Write(uint(x.NbChallenges)); }
    catch { Failure(mark, 8); }
    mark = body.GetPosition();
    try { body.Write(uint16(9)); body.Write(int(x.Network_GameMode)); }
    catch { Failure(mark, 9); }
    mark = body.GetPosition();
    try { body.Write(uint16(10)); body.Write(int(x.HotSeat_GameMode)); }
    catch { Failure(mark, 10); }
    mark = body.GetPosition();
    try { body.Write(uint16(11)); body.Write(uint(x.HotSeat_TimeLimit)); }
    catch { Failure(mark, 11); }
    mark = body.GetPosition();
    try { body.Write(uint16(12)); body.Write(uint(x.HotSeat_Rounds)); }
    catch { Failure(mark, 12); }
  }

void Read_CTrackManiaNetworkServerInfo(CTrackManiaNetworkServerInfo@ x, const string &in path, uint depth) {
    if (Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(64, path, Limit); return; }
    objects++;
    if (x is null) { Section(64, path, Missing); return; }
    Section(64, path);
    uint64 mark;
    mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(int(x.CurGameMode)); }
    catch { Failure(mark, 1); }
    mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(int(x.CurGameMode_Script)); }
    catch { Failure(mark, 2); }
    mark = body.GetPosition();
    try { body.Write(uint16(3)); if (!Wide(x.CurGameModeStr)) { Failure(mark, 3, Unsupported); } }
    catch { Failure(mark, 3); }
    mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(uint(x.CurRoundPointsLimit)); }
    catch { Failure(mark, 4); }
    mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(uint(x.CurRoundForcedLaps)); }
    catch { Failure(mark, 5); }
    mark = body.GetPosition();
    try { body.Write(uint16(6)); body.Write(uint8(x.CurRoundUseNewRules ? 1 : 0)); }
    catch { Failure(mark, 6); }
    mark = body.GetPosition();
    try { body.Write(uint16(7)); body.Write(uint(x.CurRoundPointsLimitNewRules)); }
    catch { Failure(mark, 7); }
    mark = body.GetPosition();
    try { body.Write(uint16(8)); body.Write(uint(x.CurTeamPointsLimit)); }
    catch { Failure(mark, 8); }
    mark = body.GetPosition();
    try { body.Write(uint16(9)); body.Write(uint(x.CurTeamMaxPoints)); }
    catch { Failure(mark, 9); }
    mark = body.GetPosition();
    try { body.Write(uint16(10)); body.Write(uint8(x.CurTeamUseNewRules ? 1 : 0)); }
    catch { Failure(mark, 10); }
    mark = body.GetPosition();
    try { body.Write(uint16(11)); body.Write(uint(x.CurTeamPointsLimitNewRules)); }
    catch { Failure(mark, 11); }
    mark = body.GetPosition();
    try { body.Write(uint16(12)); body.Write(uint(x.CurTimeAttackLimit)); }
    catch { Failure(mark, 12); }
    mark = body.GetPosition();
    try { body.Write(uint16(13)); body.Write(uint(x.CurTimeAttackSynchStartPeriod)); }
    catch { Failure(mark, 13); }
    mark = body.GetPosition();
    try { body.Write(uint16(14)); body.Write(uint(x.CurLapsNbLaps)); }
    catch { Failure(mark, 14); }
    mark = body.GetPosition();
    try { body.Write(uint16(15)); body.Write(uint(x.CurLapsTimeLimit)); }
    catch { Failure(mark, 15); }
    mark = body.GetPosition();
    try { body.Write(uint16(16)); body.Write(uint(x.CurEswcCupPointsLimit)); }
    catch { Failure(mark, 16); }
    mark = body.GetPosition();
    try { body.Write(uint16(17)); body.Write(uint(x.CurEswcCupRoundsPerChallenge)); }
    catch { Failure(mark, 17); }
    mark = body.GetPosition();
    try { body.Write(uint16(18)); body.Write(uint(x.CurEswcCupNbWinners)); }
    catch { Failure(mark, 18); }
    mark = body.GetPosition();
    try { body.Write(uint16(19)); body.Write(uint(x.CurEswcCupWarmUpDuration)); }
    catch { Failure(mark, 19); }
    mark = body.GetPosition();
    try { body.Write(uint16(20)); body.Write(uint(x.CurFinishTimeout)); }
    catch { Failure(mark, 20); }
    mark = body.GetPosition();
    try { body.Write(uint16(21)); body.Write(uint(x.CurAllWarmUpDuration)); }
    catch { Failure(mark, 21); }
    mark = body.GetPosition();
    try { body.Write(uint16(22)); body.Write(uint8(x.CurDisableRespawn ? 1 : 0)); }
    catch { Failure(mark, 22); }
    mark = body.GetPosition();
    try { body.Write(uint16(23)); body.Write(uint(x.CurForceMaxOpponents)); }
    catch { Failure(mark, 23); }
    mark = body.GetPosition();
    try { body.Write(uint16(24)); if (!Wide(x.CurScriptRelName)) { Failure(mark, 24, Unsupported); } }
    catch { Failure(mark, 24); }
    mark = body.GetPosition();
    try { body.Write(uint16(25)); body.Write(int(x.NextGameMode)); }
    catch { Failure(mark, 25); }
    mark = body.GetPosition();
    try { body.Write(uint16(26)); body.Write(int(x.NextGameMode_Script)); }
    catch { Failure(mark, 26); }
    mark = body.GetPosition();
    try { body.Write(uint16(27)); body.Write(uint(x.NextRoundPointsLimit)); }
    catch { Failure(mark, 27); }
    mark = body.GetPosition();
    try { body.Write(uint16(28)); body.Write(uint(x.NextRoundForcedLaps)); }
    catch { Failure(mark, 28); }
    mark = body.GetPosition();
    try { body.Write(uint16(29)); body.Write(uint8(x.NextRoundUseNewRules ? 1 : 0)); }
    catch { Failure(mark, 29); }
    mark = body.GetPosition();
    try { body.Write(uint16(30)); body.Write(uint(x.NextRoundPointsLimitNewRules)); }
    catch { Failure(mark, 30); }
    mark = body.GetPosition();
    try { body.Write(uint16(31)); body.Write(uint(x.NextTeamPointsLimit)); }
    catch { Failure(mark, 31); }
    mark = body.GetPosition();
    try { body.Write(uint16(32)); body.Write(uint(x.NextTeamMaxPoints)); }
    catch { Failure(mark, 32); }
    mark = body.GetPosition();
    try { body.Write(uint16(33)); body.Write(uint8(x.NextTeamUseNewRules ? 1 : 0)); }
    catch { Failure(mark, 33); }
    mark = body.GetPosition();
    try { body.Write(uint16(34)); body.Write(uint(x.NextTeamPointsLimitNewRules)); }
    catch { Failure(mark, 34); }
    mark = body.GetPosition();
    try { body.Write(uint16(35)); body.Write(uint(x.NextTimeAttackLimit)); }
    catch { Failure(mark, 35); }
    mark = body.GetPosition();
    try { body.Write(uint16(36)); body.Write(uint(x.NextTimeAttackSynchStartPeriod)); }
    catch { Failure(mark, 36); }
    mark = body.GetPosition();
    try { body.Write(uint16(37)); body.Write(uint(x.NextLapsNbLaps)); }
    catch { Failure(mark, 37); }
    mark = body.GetPosition();
    try { body.Write(uint16(38)); body.Write(uint(x.NextLapsTimeLimit)); }
    catch { Failure(mark, 38); }
    mark = body.GetPosition();
    try { body.Write(uint16(39)); body.Write(uint(x.NextEswcCupPointsLimit)); }
    catch { Failure(mark, 39); }
    mark = body.GetPosition();
    try { body.Write(uint16(40)); body.Write(uint(x.NextEswcCupRoundsPerChallenge)); }
    catch { Failure(mark, 40); }
    mark = body.GetPosition();
    try { body.Write(uint16(41)); body.Write(uint(x.NextEswcCupNbWinners)); }
    catch { Failure(mark, 41); }
    mark = body.GetPosition();
    try { body.Write(uint16(42)); body.Write(uint(x.NextEswcCupWarmUpDuration)); }
    catch { Failure(mark, 42); }
    mark = body.GetPosition();
    try { body.Write(uint16(43)); body.Write(uint(x.NextFinishTimeout)); }
    catch { Failure(mark, 43); }
    mark = body.GetPosition();
    try { body.Write(uint16(44)); body.Write(uint(x.NextAllWarmUpDuration)); }
    catch { Failure(mark, 44); }
    mark = body.GetPosition();
    try { body.Write(uint16(45)); body.Write(uint8(x.NextDisableRespawn ? 1 : 0)); }
    catch { Failure(mark, 45); }
    mark = body.GetPosition();
    try { body.Write(uint16(46)); body.Write(uint8(x.NextForceMaxOpponents ? 1 : 0)); }
    catch { Failure(mark, 46); }
    mark = body.GetPosition();
    try { body.Write(uint16(47)); if (!Wide(x.NextScriptRelName)) { Failure(mark, 47, Unsupported); } }
    catch { Failure(mark, 47); }
    mark = body.GetPosition();
    try { body.Write(uint16(48)); body.Write(uint(x.PlayerCount)); }
    catch { Failure(mark, 48); }
    mark = body.GetPosition();
    try { body.Write(uint16(49)); body.Write(uint(x.MaxPlayerCount)); }
    catch { Failure(mark, 49); }
    mark = body.GetPosition();
    try { body.Write(uint16(50)); body.Write(uint(x.SpectatorCount)); }
    catch { Failure(mark, 50); }
    mark = body.GetPosition();
    try { body.Write(uint16(51)); body.Write(uint(x.MaxSpectatorCount)); }
    catch { Failure(mark, 51); }
    mark = body.GetPosition();
    try { body.Write(uint16(52)); if (!Wide(x.ModeName)) { Failure(mark, 52, Unsupported); } }
    catch { Failure(mark, 52); }
    mark = body.GetPosition();
    try { body.Write(uint16(53)); body.Write(uint(x.NbChallenges)); }
    catch { Failure(mark, 53); }
    mark = body.GetPosition();
    try { body.Write(uint16(54)); body.Write(uint8(x.IsWarmUp ? 1 : 0)); }
    catch { Failure(mark, 54); }
    mark = body.GetPosition();
    try { body.Write(uint16(55)); body.Write(uint(x.PlaygroundRoundNum)); }
    catch { Failure(mark, 55); }
    mark = body.GetPosition();
    try { body.Write(uint16(56)); body.Write(uint(x.PlaygroundRoundNumToPlay)); }
    catch { Failure(mark, 56); }
    mark = body.GetPosition();
    try { body.Write(uint16(57)); Text(x.GameStateName); }
    catch { Failure(mark, 57); }
    mark = body.GetPosition();
    try { body.Write(uint16(58)); body.Write(uint8(x.IsOnline ? 1 : 0)); }
    catch { Failure(mark, 58); }
    mark = body.GetPosition();
    try { body.Write(uint16(59)); body.Write(uint8(x.IsServer ? 1 : 0)); }
    catch { Failure(mark, 59); }
    mark = body.GetPosition();
    try { body.Write(uint16(60)); body.Write(uint(x.State)); }
    catch { Failure(mark, 60); }
    mark = body.GetPosition();
    try { body.Write(uint16(61)); body.Write(uint(x.ChallengeSequenceNumber)); }
    catch { Failure(mark, 61); }
    mark = body.GetPosition();
    try { body.Write(uint16(62)); body.Write(int(x.ValidationMode)); }
    catch { Failure(mark, 62); }
  }

void Queue_CTrackManiaRaceRules(CTrackManiaRaceRules@ x, const string &in path, uint depth = 0) {
    if (x is null) { Section(12, path + ".PendingEvents", Missing); return; }
    try {
      uint n = x.PendingEvents.Length;
      if (n == 0) Section(12, path + ".PendingEvents", Empty);
      uint stop = 512;
      if (n > stop) Section(12, path + ".PendingEvents", Limit);
      for (uint i = 0; i < n && i < stop && !Full(); i++) {
        if (objects >= MaxObjects) { Section(12, path + ".PendingEvents", Limit); break; }
        try {
          Read_CTmRaceRulesEvent(x.PendingEvents[i], path + ".PendingEvents" + "[" + i + "]", depth+1);
        } catch { Section(12, path + ".PendingEvents" + "[" + i + "]", Unreadable); }
      }
    } catch { Section(12, path + ".PendingEvents", Unreadable); }
  }

void Read_CTrackManiaRaceRules(CTrackManiaRaceRules@ x, const string &in path, uint depth) {
    if (Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(66, path, Limit); return; }
    objects++;
    if (x is null) { Section(66, path, Missing); return; }
    Section(66, path);
    uint64 mark;
    mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(uint(x.Clan1Score)); }
    catch { Failure(mark, 1); }
    mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(uint(x.Clan2Score)); }
    catch { Failure(mark, 2); }
    mark = body.GetPosition();
    try { body.Write(uint16(3)); uint count = x.ClanScores.Length;
      if (count > MaxItems) { Failure(mark, 3, Limit); }
      else {
        body.Write(count);
        for (uint j = 0; j < count && !Full(); j++) {
          body.Write(int(x.ClanScores[j]));
        }
      } }
    catch { Failure(mark, 3); }
    mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(uint(x.ClansNbTotal)); }
    catch { Failure(mark, 4); }
    mark = body.GetPosition();
    try { body.Write(uint16(5)); uint count = x.ClansNbPlayers.Length;
      if (count > MaxItems) { Failure(mark, 5, Limit); }
      else {
        body.Write(count);
        for (uint j = 0; j < count && !Full(); j++) {
          body.Write(uint(x.ClansNbPlayers[j]));
        }
      } }
    catch { Failure(mark, 5); }
    mark = body.GetPosition();
    try { body.Write(uint16(6)); body.Write(int(x.CutOffTimeLimit)); }
    catch { Failure(mark, 6); }
    mark = body.GetPosition();
    try { body.Write(uint16(7)); body.Write(int(x.NbLaps)); }
    catch { Failure(mark, 7); }
    mark = body.GetPosition();
    try { body.Write(uint16(8)); body.Write(uint8(x.IndependantLaps ? 1 : 0)); }
    catch { Failure(mark, 8); }
    mark = body.GetPosition();
    try { body.Write(uint16(9)); body.Write(uint8(x.UseClans ? 1 : 0)); }
    catch { Failure(mark, 9); }
    mark = body.GetPosition();
    try { body.Write(uint16(10)); body.Write(uint8(x.UseForcedClans ? 1 : 0)); }
    catch { Failure(mark, 10); }
    mark = body.GetPosition();
    try { body.Write(uint16(11)); body.Write(int(x.RespawnBehaviour)); }
    catch { Failure(mark, 11); }
    mark = body.GetPosition();
    try { body.Write(uint16(12)); body.Write(uint8(x.UiRounds ? 1 : 0)); }
    catch { Failure(mark, 12); }
    mark = body.GetPosition();
    try { body.Write(uint16(13)); body.Write(uint8(x.UiLaps ? 1 : 0)); }
    catch { Failure(mark, 13); }
    mark = body.GetPosition();
    try { body.Write(uint16(14)); body.Write(uint8(x.UiStuntsMode ? 1 : 0)); }
    catch { Failure(mark, 14); }
    mark = body.GetPosition();
    try { body.Write(uint16(15)); body.Write(uint8(x.UiDisplayStuntsNames ? 1 : 0)); }
    catch { Failure(mark, 15); }
    mark = body.GetPosition();
    try { body.Write(uint16(16)); body.Write(uint8(x.UiDisableHelpMessage ? 1 : 0)); }
    catch { Failure(mark, 16); }
    mark = body.GetPosition();
    try { body.Write(uint16(17)); body.Write(int(x.UiScoresPointsLimit)); }
    catch { Failure(mark, 17); }
    mark = body.GetPosition();
    try { body.Write(uint16(18)); body.Write(int(x.UiRaceChrono)); }
    catch { Failure(mark, 18); }
    mark = body.GetPosition();
    try { body.Write(uint16(19)); body.Write(uint8(x.EnableCollisions ? 1 : 0)); }
    catch { Failure(mark, 19); }
    mark = body.GetPosition();
    try { body.Write(uint16(20)); body.Write(uint8(x.EnableScaleCar ? 1 : 0)); }
    catch { Failure(mark, 20); }
    mark = body.GetPosition();
    try { body.Write(uint16(21)); body.Write(uint8(x.EnableCheckpointBonus ? 1 : 0)); }
    catch { Failure(mark, 21); }
    mark = body.GetPosition();
    try { body.Write(uint16(22)); body.Write(uint8(x.EnableUniqueCamera ? 1 : 0)); }
    catch { Failure(mark, 22); }
    mark = body.GetPosition();
    try { body.Write(uint16(23)); body.Write(uint8(x.EnableBonusEvents ? 1 : 0)); }
    catch { Failure(mark, 23); }
    mark = body.GetPosition();
    try { body.Write(uint16(24)); body.Write(uint8(x.HideOpponents ? 1 : 0)); }
    catch { Failure(mark, 24); }
    mark = body.GetPosition();
    try { body.Write(uint16(25)); body.Write(int(x.ForceMaxOpponents)); }
    catch { Failure(mark, 25); }
    mark = body.GetPosition();
    try { body.Write(uint16(26)); body.Write(uint8(x.MedalGhost_ShowGold ? 1 : 0)); }
    catch { Failure(mark, 26); }
    mark = body.GetPosition();
    try { body.Write(uint16(27)); body.Write(uint8(x.MedalGhost_ShowSilver ? 1 : 0)); }
    catch { Failure(mark, 27); }
    mark = body.GetPosition();
    try { body.Write(uint16(28)); body.Write(uint8(x.MedalGhost_ShowBronze ? 1 : 0)); }
    catch { Failure(mark, 28); }
    mark = body.GetPosition();
    try { body.Write(uint16(29)); body.Write(int(x.PersonalGhost)); }
    catch { Failure(mark, 29); }
    mark = body.GetPosition();
    try { body.Write(uint16(30)); body.Write(uint8(x.OnlineRecordEnabled ? 1 : 0)); }
    catch { Failure(mark, 30); }
    mark = body.GetPosition();
    try { body.Write(uint16(31)); Vector(x.MapStartLinePos); }
    catch { Failure(mark, 31); }
    mark = body.GetPosition();
    try { body.Write(uint16(32)); uint count = x.MapCheckpointPos.Length;
      if (count > MaxItems) { Failure(mark, 32, Limit); }
      else {
        body.Write(count);
        for (uint j = 0; j < count && !Full(); j++) {
          Vector(x.MapCheckpointPos[j]);
        }
      } }
    catch { Failure(mark, 32); }
    mark = body.GetPosition();
    try { body.Write(uint16(33)); uint count = x.MapFinishLinePos.Length;
      if (count > MaxItems) { Failure(mark, 33, Limit); }
      else {
        body.Write(count);
        for (uint j = 0; j < count && !Full(); j++) {
          Vector(x.MapFinishLinePos[j]);
        }
      } }
    catch { Failure(mark, 33); }
    mark = body.GetPosition();
    try { body.Write(uint16(34)); body.Write(uint8(x.MapIsLapRace ? 1 : 0)); }
    catch { Failure(mark, 34); }
    mark = body.GetPosition();
    try { body.Write(uint16(35)); body.Write(uint(x.MapNbLaps)); }
    catch { Failure(mark, 35); }
    try {
      uint n = x.Players.Length;
      if (n == 0) Section(6, path + ".Players", Empty);
      uint stop = 512;
      if (n > stop) Section(6, path + ".Players", Limit);
      for (uint i = 0; i < n && i < stop && !Full(); i++) {
        if (objects >= MaxObjects) { Section(6, path + ".Players", Limit); break; }
        try {
          Read_CTmRaceRulesPlayer(x.Players[i], path + ".Players" + "[" + i + "]", depth+1);
        } catch { Section(6, path + ".Players" + "[" + i + "]", Unreadable); }
      }
    } catch { Section(6, path + ".Players", Unreadable); }
    Queue_CTrackManiaRaceRules(x, path, depth);
    try {
      uint n = x.AllPlayers.Length;
      if (n == 0) Section(6, path + ".AllPlayers", Empty);
      uint stop = 512;
      if (n > stop) Section(6, path + ".AllPlayers", Limit);
      for (uint i = 0; i < n && i < stop && !Full(); i++) {
        if (objects >= MaxObjects) { Section(6, path + ".AllPlayers", Limit); break; }
        try {
          Read_CTmRaceRulesPlayer(x.AllPlayers[i], path + ".AllPlayers" + "[" + i + "]", depth+1);
        } catch { Section(6, path + ".AllPlayers" + "[" + i + "]", Unreadable); }
      }
    } catch { Section(6, path + ".AllPlayers", Unreadable); }
    try {
      uint n = x.PlayersRacing.Length;
      if (n == 0) Section(6, path + ".PlayersRacing", Empty);
      uint stop = 512;
      if (n > stop) Section(6, path + ".PlayersRacing", Limit);
      for (uint i = 0; i < n && i < stop && !Full(); i++) {
        if (objects >= MaxObjects) { Section(6, path + ".PlayersRacing", Limit); break; }
        try {
          Read_CTmRaceRulesPlayer(x.PlayersRacing[i], path + ".PlayersRacing" + "[" + i + "]", depth+1);
        } catch { Section(6, path + ".PlayersRacing" + "[" + i + "]", Unreadable); }
      }
    } catch { Section(6, path + ".PlayersRacing", Unreadable); }
    try {
      uint n = x.PlayersWaiting.Length;
      if (n == 0) Section(6, path + ".PlayersWaiting", Empty);
      uint stop = 512;
      if (n > stop) Section(6, path + ".PlayersWaiting", Limit);
      for (uint i = 0; i < n && i < stop && !Full(); i++) {
        if (objects >= MaxObjects) { Section(6, path + ".PlayersWaiting", Limit); break; }
        try {
          Read_CTmRaceRulesPlayer(x.PlayersWaiting[i], path + ".PlayersWaiting" + "[" + i + "]", depth+1);
        } catch { Section(6, path + ".PlayersWaiting" + "[" + i + "]", Unreadable); }
      }
    } catch { Section(6, path + ".PlayersWaiting", Unreadable); }
    try {
      uint n = x.ConnectedPlayers.Length;
      if (n == 0) Section(6, path + ".ConnectedPlayers", Empty);
      uint stop = 512;
      if (n > stop) Section(6, path + ".ConnectedPlayers", Limit);
      for (uint i = 0; i < n && i < stop && !Full(); i++) {
        if (objects >= MaxObjects) { Section(6, path + ".ConnectedPlayers", Limit); break; }
        try {
          Read_CTmRaceRulesPlayer(x.ConnectedPlayers[i], path + ".ConnectedPlayers" + "[" + i + "]", depth+1);
        } catch { Section(6, path + ".ConnectedPlayers" + "[" + i + "]", Unreadable); }
      }
    } catch { Section(6, path + ".ConnectedPlayers", Unreadable); }
    try {
      uint n = x.Scores.Length;
      if (n == 0) Section(101, path + ".Scores", Empty);
      uint stop = 512;
      if (n > stop) Section(101, path + ".Scores", Limit);
      for (uint i = 0; i < n && i < stop && !Full(); i++) {
        if (objects >= MaxObjects) { Section(101, path + ".Scores", Limit); break; }
        try {
          Read_CTmRaceRulesScore(x.Scores[i], path + ".Scores" + "[" + i + "]", depth+1);
        } catch { Section(101, path + ".Scores" + "[" + i + "]", Unreadable); }
      }
    } catch { Section(101, path + ".Scores", Unreadable); }
  }

void Read_CTrackManiaRace(CTrackManiaRace@ x, const string &in path, uint depth) {
    if (Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(67, path, Limit); return; }
    objects++;
    if (x is null) { Section(67, path, Missing); return; }
    Section(67, path);
    uint64 mark;
    mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(uint(x.LapCount)); }
    catch { Failure(mark, 1); }
    mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(uint(x.NbRespawns)); }
    catch { Failure(mark, 2); }
    mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(float(x.Fps)); }
    catch { Failure(mark, 3); }
    mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(float(x.VehicleFadeDistMinBoxCoef)); }
    catch { Failure(mark, 4); }
    mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(float(x.VehicleFadeDistMaxBoxCoef)); }
    catch { Failure(mark, 5); }
    mark = body.GetPosition();
    try { body.Write(uint16(6)); body.Write(uint8(x.IsBestRaceGhostVisible ? 1 : 0)); }
    catch { Failure(mark, 6); }
    mark = body.GetPosition();
    try { body.Write(uint16(7)); body.Write(uint8(x.ForceDisplayNames ? 1 : 0)); }
    catch { Failure(mark, 7); }
    mark = body.GetPosition();
    try { body.Write(uint16(8)); body.Write(float(x.ScaleCarValue)); }
    catch { Failure(mark, 8); }
    mark = body.GetPosition();
    try { body.Write(uint16(9)); body.Write(float(x.CatchUpMin)); }
    catch { Failure(mark, 9); }
    mark = body.GetPosition();
    try { body.Write(uint16(10)); body.Write(float(x.CatchUpMax)); }
    catch { Failure(mark, 10); }
    mark = body.GetPosition();
    try { body.Write(uint16(11)); body.Write(float(x.MetersPrediction)); }
    catch { Failure(mark, 11); }
    mark = body.GetPosition();
    try { body.Write(uint16(12)); body.Write(float(x.AspirationConeH)); }
    catch { Failure(mark, 12); }
    mark = body.GetPosition();
    try { body.Write(uint16(13)); body.Write(float(x.AspirationConeV)); }
    catch { Failure(mark, 13); }
    mark = body.GetPosition();
    try { body.Write(uint16(14)); body.Write(float(x.AspirationDistance)); }
    catch { Failure(mark, 14); }
    mark = body.GetPosition();
    try { body.Write(uint16(15)); body.Write(float(x.AspirationAccelBonus)); }
    catch { Failure(mark, 15); }
    mark = body.GetPosition();
    try { body.Write(uint16(16)); body.Write(float(x.ScaleSpeedSec)); }
    catch { Failure(mark, 16); }
    mark = body.GetPosition();
    try { body.Write(uint16(17)); body.Write(uint(x.ScaleDuration)); }
    catch { Failure(mark, 17); }
    mark = body.GetPosition();
    try { body.Write(uint16(18)); body.Write(uint(x.BonusIsGoldChance)); }
    catch { Failure(mark, 18); }
    mark = body.GetPosition();
    try { body.Write(uint16(19)); body.Write(uint(x.BonusTurboStock)); }
    catch { Failure(mark, 19); }
    mark = body.GetPosition();
    try { body.Write(uint16(20)); body.Write(float(x.BonusCarScale)); }
    catch { Failure(mark, 20); }
    mark = body.GetPosition();
    try { body.Write(uint16(21)); body.Write(float(x.BonusCarScaleAccel)); }
    catch { Failure(mark, 21); }
    mark = body.GetPosition();
    try { body.Write(uint16(22)); body.Write(uint(x.BonusMiniCarDuration)); }
    catch { Failure(mark, 22); }
    mark = body.GetPosition();
    try { body.Write(uint16(23)); body.Write(uint(x.BonusBigCarDuration)); }
    catch { Failure(mark, 23); }
    mark = body.GetPosition();
    try { body.Write(uint16(24)); body.Write(uint(x.BonusEmptyCarsStock)); }
    catch { Failure(mark, 24); }
    mark = body.GetPosition();
    try { body.Write(uint16(25)); body.Write(float(x.EmptyCarInitVelCoef)); }
    catch { Failure(mark, 25); }
    mark = body.GetPosition();
    try { body.Write(uint16(26)); body.Write(float(x.EmptyCarMassCoef)); }
    catch { Failure(mark, 26); }
    mark = body.GetPosition();
    try { body.Write(uint16(27)); body.Write(uint(x.EmptyCarMaxLimit)); }
    catch { Failure(mark, 27); }
    mark = body.GetPosition();
    try { body.Write(uint16(28)); body.Write(uint(x.SpeedyCarInitVel)); }
    catch { Failure(mark, 28); }
    mark = body.GetPosition();
    try { body.Write(uint16(29)); body.Write(float(x.FireCarScaleCoef)); }
    catch { Failure(mark, 29); }
    mark = body.GetPosition();
    try { body.Write(uint16(30)); body.Write(uint(x.BonusEventTimeStartMin)); }
    catch { Failure(mark, 30); }
    mark = body.GetPosition();
    try { body.Write(uint16(31)); body.Write(uint(x.BonusEventTimeStartMax)); }
    catch { Failure(mark, 31); }
    mark = body.GetPosition();
    try { body.Write(uint16(32)); body.Write(uint(x.BonusEventTimeCooldownMin)); }
    catch { Failure(mark, 32); }
    mark = body.GetPosition();
    try { body.Write(uint16(33)); body.Write(uint(x.BonusEventTimeCooldownMax)); }
    catch { Failure(mark, 33); }
    mark = body.GetPosition();
    try { body.Write(uint16(34)); body.Write(uint(x.BonusEventTimeWarningDuration)); }
    catch { Failure(mark, 34); }
    mark = body.GetPosition();
    try { body.Write(uint16(35)); body.Write(uint(x.BonusEventIsGoldChance)); }
    catch { Failure(mark, 35); }
    mark = body.GetPosition();
    try { body.Write(uint16(36)); body.Write(float(x.StuntModePointCoef)); }
    catch { Failure(mark, 36); }
    mark = body.GetPosition();
    try { body.Write(uint16(37)); body.Write(uint(x.StuntStickHelperTime)); }
    catch { Failure(mark, 37); }
    mark = body.GetPosition();
    try { body.Write(uint16(38)); body.Write(uint(x.StuntJumpHelperTime)); }
    catch { Failure(mark, 38); }
    mark = body.GetPosition();
    try { body.Write(uint16(39)); body.Write(uint(x.StuntContactHelperTime)); }
    catch { Failure(mark, 39); }
    mark = body.GetPosition();
    try { body.Write(uint16(40)); body.Write(float(x.StuntBodyOffsetMax)); }
    catch { Failure(mark, 40); }
    mark = body.GetPosition();
    try { body.Write(uint16(41)); body.Write(float(x.StuntBodyOffsetPow)); }
    catch { Failure(mark, 41); }
    mark = body.GetPosition();
    try { body.Write(uint16(42)); body.Write(float(x.CameraHeight)); }
    catch { Failure(mark, 42); }
    mark = body.GetPosition();
    try { body.Write(uint16(43)); body.Write(float(x.CameraOffset)); }
    catch { Failure(mark, 43); }
    mark = body.GetPosition();
    try { body.Write(uint16(44)); body.Write(float(x.FovY)); }
    catch { Failure(mark, 44); }
    mark = body.GetPosition();
    try { body.Write(uint16(45)); body.Write(float(x.SpeedCoef)); }
    catch { Failure(mark, 45); }
    mark = body.GetPosition();
    try { body.Write(uint16(46)); body.Write(uint(x.AutoAdaptSpeedStrat)); }
    catch { Failure(mark, 46); }
    mark = body.GetPosition();
    try { body.Write(uint16(47)); body.Write(float(x.OutOfScreenTimeLimitSec)); }
    catch { Failure(mark, 47); }
    mark = body.GetPosition();
    try { body.Write(uint16(48)); body.Write(uint8(x.DrawPath ? 1 : 0)); }
    catch { Failure(mark, 48); }
    mark = body.GetPosition();
    try { body.Write(uint16(49)); body.Write(uint(x.SampleTimeStepMs)); }
    catch { Failure(mark, 49); }
    mark = body.GetPosition();
    try { body.Write(uint16(50)); body.Write(uint(x.SampleCount)); }
    catch { Failure(mark, 50); }
    mark = body.GetPosition();
    try { body.Write(uint16(51)); body.Write(float(x.MinGhostSpeed)); }
    catch { Failure(mark, 51); }
    mark = body.GetPosition();
    try { body.Write(uint16(52)); body.Write(float(x.MaxGhostSpeed)); }
    catch { Failure(mark, 52); }
    mark = body.GetPosition();
    try { body.Write(uint16(53)); body.Write(float(x.ReswpawnSpeedBonusCoef)); }
    catch { Failure(mark, 53); }
    mark = body.GetPosition();
    try { body.Write(uint16(54)); body.Write(float(x.ComeBackDistanceCoef)); }
    catch { Failure(mark, 54); }
    mark = body.GetPosition();
    try { body.Write(uint16(55)); body.Write(float(x.MinRespawnSpeed)); }
    catch { Failure(mark, 55); }
    mark = body.GetPosition();
    try { body.Write(uint16(56)); body.Write(int(x.AllowedRespawnCount)); }
    catch { Failure(mark, 56); }
    mark = body.GetPosition();
    try { body.Write(uint16(57)); body.Write(uint8(x.AllowSelfRespawn ? 1 : 0)); }
    catch { Failure(mark, 57); }
    mark = body.GetPosition();
    try { body.Write(uint16(58)); body.Write(uint(x.SpeedHistoryIntervalDurationMs)); }
    catch { Failure(mark, 58); }
    mark = body.GetPosition();
    try { body.Write(uint16(59)); body.Write(uint(x.HelperPathTimeStep)); }
    catch { Failure(mark, 59); }
    mark = body.GetPosition();
    try { body.Write(uint16(60)); body.Write(uint(x.LateRespawnTimeDurationMs)); }
    catch { Failure(mark, 60); }
    mark = body.GetPosition();
    try { body.Write(uint16(61)); body.Write(float(x.LateRespawnPenaltyCoef)); }
    catch { Failure(mark, 61); }
    mark = body.GetPosition();
    try { body.Write(uint16(62)); body.Write(uint8(x.ClampRespawnSpeed ? 1 : 0)); }
    catch { Failure(mark, 62); }
    try {
      Read_CGameMobil(x.LocalPlayerMobil, path + ".LocalPlayerMobil", depth+1);
    } catch { Section(8, path + ".LocalPlayerMobil", Unreadable); }
    try {
      uint n = x.RaceGhosts.Length;
      if (n == 0) Section(110, path + ".RaceGhosts", Empty);
      uint stop = 512;
      if (n > stop) Section(110, path + ".RaceGhosts", Limit);
      for (uint i = 0; i < n && i < stop && !Full(); i++) {
        if (objects >= MaxObjects) { Section(110, path + ".RaceGhosts", Limit); break; }
        try {
          Read_CGameCtnGhost(x.RaceGhosts[i], path + ".RaceGhosts" + "[" + i + "]", depth+1);
        } catch { Section(110, path + ".RaceGhosts" + "[" + i + "]", Unreadable); }
      }
    } catch { Section(110, path + ".RaceGhosts", Unreadable); }
  }

void Read_CGameAnalyzer(CGameAnalyzer@ x, const string &in path, uint depth) {
    if (Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(72, path, Limit); return; }
    objects++;
    if (x is null) { Section(72, path, Missing); return; }
    Section(72, path);
    uint64 mark;
    mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(int(x.Mode)); }
    catch { Failure(mark, 1); }
    try {
      Read_CMwStatsValue(x.FrameRate, path + ".FrameRate", depth+1);
    } catch { Section(74, path + ".FrameRate", Unreadable); }
  }

void Read_CMwStatsValue(CMwStatsValue@ x, const string &in path, uint depth) {
    if (Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(74, path, Limit); return; }
    objects++;
    if (x is null) { Section(74, path, Missing); return; }
    Section(74, path);
    uint64 mark;
    mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(uint(x.NbSamples)); }
    catch { Failure(mark, 1); }
    mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(float(x.Latest)); }
    catch { Failure(mark, 2); }
    mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(float(x.Mean)); }
    catch { Failure(mark, 3); }
    mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(float(x.MeanInv)); }
    catch { Failure(mark, 4); }
    mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(float(x.StdDev)); }
    catch { Failure(mark, 5); }
    mark = body.GetPosition();
    try { body.Write(uint16(6)); body.Write(float(x.Min)); }
    catch { Failure(mark, 6); }
    mark = body.GetPosition();
    try { body.Write(uint16(7)); body.Write(float(x.Max)); }
    catch { Failure(mark, 7); }
    mark = body.GetPosition();
    try { body.Write(uint16(8)); body.Write(float(x.Median)); }
    catch { Failure(mark, 8); }
    mark = body.GetPosition();
    try { body.Write(uint16(9)); body.Write(float(x.MedianStdDev)); }
    catch { Failure(mark, 9); }
    mark = body.GetPosition();
    try { body.Write(uint16(10)); body.Write(float(x.DeviatedMean)); }
    catch { Failure(mark, 10); }
  }

void Read_CGameHud3d(CGameHud3d@ x, const string &in path, uint depth) {
    if (Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(77, path, Limit); return; }
    objects++;
    if (x is null) { Section(77, path, Missing); return; }
    Section(77, path);
    uint64 mark;
    mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(uint8(x.Players ? 1 : 0)); }
    catch { Failure(mark, 1); }
    mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(uint8(x.Markers ? 1 : 0)); }
    catch { Failure(mark, 2); }
    mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(uint8(x.DisplayAvatar ? 1 : 0)); }
    catch { Failure(mark, 3); }
    mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(uint8(x.DisplayName ? 1 : 0)); }
    catch { Failure(mark, 4); }
    mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(uint8(x.DisplayBg ? 1 : 0)); }
    catch { Failure(mark, 5); }
    mark = body.GetPosition();
    try { body.Write(uint16(6)); body.Write(uint8(x.DisplayEchelon ? 1 : 0)); }
    catch { Failure(mark, 6); }
    mark = body.GetPosition();
    try { body.Write(uint16(7)); body.Write(uint8(x.DoDistanceFade ? 1 : 0)); }
    catch { Failure(mark, 7); }
    mark = body.GetPosition();
    try { body.Write(uint16(8)); body.Write(float(x.DisplaySize)); }
    catch { Failure(mark, 8); }
    mark = body.GetPosition();
    try { body.Write(uint16(9)); Vector(x.PlayerBaseTint); }
    catch { Failure(mark, 9); }
    mark = body.GetPosition();
    try { body.Write(uint16(10)); body.Write(float(x.PlayerBaseAlpha)); }
    catch { Failure(mark, 10); }
    mark = body.GetPosition();
    try { body.Write(uint16(11)); Vector(x.MarkerBaseTint); }
    catch { Failure(mark, 11); }
    mark = body.GetPosition();
    try { body.Write(uint16(12)); body.Write(float(x.MarkerBaseAlpha)); }
    catch { Failure(mark, 12); }
    mark = body.GetPosition();
    try { body.Write(uint16(13)); body.Write(float(x.WorldCartoucheAltitude)); }
    catch { Failure(mark, 13); }
    mark = body.GetPosition();
    try { body.Write(uint16(14)); body.Write(float(x.ScreenCartoucheAltitude)); }
    catch { Failure(mark, 14); }
    mark = body.GetPosition();
    try { body.Write(uint16(15)); body.Write(uint8(x.ForceNameShadow ? 1 : 0)); }
    catch { Failure(mark, 15); }
    mark = body.GetPosition();
    try { body.Write(uint16(16)); body.Write(float(x.NameClipLengthSizeRatio)); }
    catch { Failure(mark, 16); }
    mark = body.GetPosition();
    try { body.Write(uint16(17)); body.Write(float(x.NameRatioXY)); }
    catch { Failure(mark, 17); }
    mark = body.GetPosition();
    try { body.Write(uint16(18)); body.Write(float(x.LineWidthRatio)); }
    catch { Failure(mark, 18); }
    mark = body.GetPosition();
    try { body.Write(uint16(19)); body.Write(float(x.GaugeYPos)); }
    catch { Failure(mark, 19); }
    mark = body.GetPosition();
    try { body.Write(uint16(20)); body.Write(float(x.GaugeHeight)); }
    catch { Failure(mark, 20); }
    mark = body.GetPosition();
    try { body.Write(uint16(21)); body.Write(float(x.GaugeWidth)); }
    catch { Failure(mark, 21); }
    mark = body.GetPosition();
    try { body.Write(uint16(22)); body.Write(uint(x.VisibilityFadeDuration)); }
    catch { Failure(mark, 22); }
    mark = body.GetPosition();
    try { body.Write(uint16(23)); body.Write(uint(x.VisibilityTestPeriod)); }
    catch { Failure(mark, 23); }
  }

void Read_CGameTerminal(CGameTerminal@ x, const string &in path, uint depth) {
    if (Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(78, path, Limit); return; }
    objects++;
    if (x is null) { Section(78, path, Missing); return; }
    Section(78, path);
    uint64 mark;
    mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(uint(x.Id.Value)); }
    catch { Failure(mark, 1); }
    mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(int(x.SpectatorCameraType)); }
    catch { Failure(mark, 2); }
    mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(int(x.SpectatorCameraTarget)); }
    catch { Failure(mark, 3); }
    try {
      {
    auto candidate = cast<CTrackManiaPlayer>(x.ControlledPlayer);
    if (candidate !is null) Read_CTrackManiaPlayer(candidate, path + ".ControlledPlayer", depth+1);
    else Section(1, path + ".ControlledPlayer", x.ControlledPlayer is null ? Missing : WrongClass);
  }
Read_CGamePlayer(x.ControlledPlayer, path + ".ControlledPlayer", depth+1);
    } catch { Section(1, path + ".ControlledPlayer", Unreadable); }
    try {
      Read_CGamePlayerCameraSet(x.CameraSet, path + ".CameraSet", depth+1);
    } catch { Section(89, path + ".CameraSet", Unreadable); }
    try {
      Read_CGameCtnMediaClipPlayer(x.MediaClipPlayer, path + ".MediaClipPlayer", depth+1);
    } catch { Section(95, path + ".MediaClipPlayer", Unreadable); }
    try {
      Read_CGameCtnMediaClipPlayer(x.MediaAmbianceClipPlayer, path + ".MediaAmbianceClipPlayer", depth+1);
    } catch { Section(95, path + ".MediaAmbianceClipPlayer", Unreadable); }
  }

void Read_CTrackManiaRaceInterface(CTrackManiaRaceInterface@ x, const string &in path, uint depth) {
    if (Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(80, path, Limit); return; }
    objects++;
    if (x is null) { Section(80, path, Missing); return; }
    Section(80, path);
    uint64 mark;
    mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(uint(x.WarmUpRoundCur)); }
    catch { Failure(mark, 1); }
    mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(uint(x.WarmUpRoundCount)); }
    catch { Failure(mark, 2); }
    mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(uint(x.TimeCountDown)); }
    catch { Failure(mark, 3); }
    mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(uint(x.PlayerGeneralPosition)); }
    catch { Failure(mark, 4); }
    mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(uint(x.NbPlayers)); }
    catch { Failure(mark, 5); }
    mark = body.GetPosition();
    try { body.Write(uint16(6)); body.Write(uint(x.CurLapNum0)); }
    catch { Failure(mark, 6); }
    mark = body.GetPosition();
    try { body.Write(uint16(7)); body.Write(uint(x.CurLapNum1)); }
    catch { Failure(mark, 7); }
    mark = body.GetPosition();
    try { body.Write(uint16(8)); body.Write(uint(x.CurLapNum2)); }
    catch { Failure(mark, 8); }
    mark = body.GetPosition();
    try { body.Write(uint16(9)); body.Write(uint(x.CurLapNum3)); }
    catch { Failure(mark, 9); }
    mark = body.GetPosition();
    try { body.Write(uint16(10)); body.Write(uint(x.RaceChrono0)); }
    catch { Failure(mark, 10); }
    mark = body.GetPosition();
    try { body.Write(uint16(11)); body.Write(uint(x.RaceChrono1)); }
    catch { Failure(mark, 11); }
    mark = body.GetPosition();
    try { body.Write(uint16(12)); body.Write(uint(x.RaceChrono2)); }
    catch { Failure(mark, 12); }
    mark = body.GetPosition();
    try { body.Write(uint16(13)); body.Write(uint(x.RaceChrono3)); }
    catch { Failure(mark, 13); }
    mark = body.GetPosition();
    try { body.Write(uint16(14)); body.Write(uint(x.CarSpeedDisplay0)); }
    catch { Failure(mark, 14); }
    mark = body.GetPosition();
    try { body.Write(uint16(15)); body.Write(uint(x.CarSpeedDisplay1)); }
    catch { Failure(mark, 15); }
    mark = body.GetPosition();
    try { body.Write(uint16(16)); body.Write(uint(x.CarSpeedDisplay2)); }
    catch { Failure(mark, 16); }
    mark = body.GetPosition();
    try { body.Write(uint16(17)); body.Write(uint(x.CarSpeedDisplay3)); }
    catch { Failure(mark, 17); }
    mark = body.GetPosition();
    try { body.Write(uint16(18)); body.Write(uint(x.CarDistanceDisplay0)); }
    catch { Failure(mark, 18); }
    mark = body.GetPosition();
    try { body.Write(uint16(19)); body.Write(uint(x.CarDistanceDisplay1)); }
    catch { Failure(mark, 19); }
    mark = body.GetPosition();
    try { body.Write(uint16(20)); body.Write(uint(x.CarDistanceDisplay2)); }
    catch { Failure(mark, 20); }
    mark = body.GetPosition();
    try { body.Write(uint16(21)); body.Write(uint(x.CarDistanceDisplay3)); }
    catch { Failure(mark, 21); }
    mark = body.GetPosition();
    try { body.Write(uint16(22)); Text(x.CheckPointInfo_TimeText0); }
    catch { Failure(mark, 22); }
    mark = body.GetPosition();
    try { body.Write(uint16(23)); Text(x.CheckPointInfo_OffsetTimeText0); }
    catch { Failure(mark, 23); }
    mark = body.GetPosition();
    try { body.Write(uint16(24)); if (!Wide(x.CheckPointInfo_CurrentRacePositionText0)) { Failure(mark, 24, Unsupported); } }
    catch { Failure(mark, 24); }
    mark = body.GetPosition();
    try { body.Write(uint16(25)); Text(x.CheckPointInfo_TimeText1); }
    catch { Failure(mark, 25); }
    mark = body.GetPosition();
    try { body.Write(uint16(26)); Text(x.CheckPointInfo_OffsetTimeText1); }
    catch { Failure(mark, 26); }
    mark = body.GetPosition();
    try { body.Write(uint16(27)); if (!Wide(x.CheckPointInfo_CurrentRacePositionText1)) { Failure(mark, 27, Unsupported); } }
    catch { Failure(mark, 27); }
    mark = body.GetPosition();
    try { body.Write(uint16(28)); Text(x.CheckPointInfo_TimeText2); }
    catch { Failure(mark, 28); }
    mark = body.GetPosition();
    try { body.Write(uint16(29)); Text(x.CheckPointInfo_OffsetTimeText2); }
    catch { Failure(mark, 29); }
    mark = body.GetPosition();
    try { body.Write(uint16(30)); if (!Wide(x.CheckPointInfo_CurrentRacePositionText2)) { Failure(mark, 30, Unsupported); } }
    catch { Failure(mark, 30); }
    mark = body.GetPosition();
    try { body.Write(uint16(31)); Text(x.CheckPointInfo_TimeText3); }
    catch { Failure(mark, 31); }
    mark = body.GetPosition();
    try { body.Write(uint16(32)); Text(x.CheckPointInfo_OffsetTimeText3); }
    catch { Failure(mark, 32); }
    mark = body.GetPosition();
    try { body.Write(uint16(33)); if (!Wide(x.CheckPointInfo_CurrentRacePositionText3)) { Failure(mark, 33, Unsupported); } }
    catch { Failure(mark, 33); }
    try {
      Read_CTrackManiaPlayer(x.UiPlayer0, path + ".UiPlayer0", depth+1);
    } catch { Section(1, path + ".UiPlayer0", Unreadable); }
    try {
      Read_CTrackManiaPlayer(x.UiPlayer1, path + ".UiPlayer1", depth+1);
    } catch { Section(1, path + ".UiPlayer1", Unreadable); }
    try {
      Read_CTrackManiaPlayer(x.UiPlayer2, path + ".UiPlayer2", depth+1);
    } catch { Section(1, path + ".UiPlayer2", Unreadable); }
    try {
      Read_CTrackManiaPlayer(x.UiPlayer3, path + ".UiPlayer3", depth+1);
    } catch { Section(1, path + ".UiPlayer3", Unreadable); }
    try {
      Read_CTrackManiaPlayerInfo(x.UiPlayerInfo0, path + ".UiPlayerInfo0", depth+1);
    } catch { Section(28, path + ".UiPlayerInfo0", Unreadable); }
    try {
      Read_CTrackManiaPlayerInfo(x.UiPlayerInfo1, path + ".UiPlayerInfo1", depth+1);
    } catch { Section(28, path + ".UiPlayerInfo1", Unreadable); }
    try {
      Read_CTrackManiaPlayerInfo(x.UiPlayerInfo2, path + ".UiPlayerInfo2", depth+1);
    } catch { Section(28, path + ".UiPlayerInfo2", Unreadable); }
    try {
      Read_CTrackManiaPlayerInfo(x.UiPlayerInfo3, path + ".UiPlayerInfo3", depth+1);
    } catch { Section(28, path + ".UiPlayerInfo3", Unreadable); }
  }

void Queue_CGameScriptHandlerPlaygroundInterface(CGameScriptHandlerPlaygroundInterface@ x, const string &in path, uint depth = 0) {
    if (x is null) { Section(16, path + ".PendingEvents", Missing); return; }
    bool pageVisible = false;
    try { if (setup || results) pageVisible = x.PageIsVisible; }
    catch { pageVisible = false; }
    try {
      uint n = x.PendingEvents.Length;
      if (n == 0) Section(16, path + ".PendingEvents", Empty);
      uint stop = 512;
      if (n > stop) Section(16, path + ".PendingEvents", Limit);
      for (uint i = 0; i < n && i < stop && !Full(); i++) {
        if (objects >= MaxObjects) { Section(16, path + ".PendingEvents", Limit); break; }
        try {
          Read_CGameManialinkScriptEvent(x.PendingEvents[i], path + ".PendingEvents" + "[" + i + "]", depth+1, pageVisible);
        } catch { Section(16, path + ".PendingEvents" + "[" + i + "]", Unreadable); }
      }
    } catch { Section(16, path + ".PendingEvents", Unreadable); }
  }

void Read_CGameScriptHandlerPlaygroundInterface(CGameScriptHandlerPlaygroundInterface@ x, const string &in path, uint depth) {
    if (Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(81, path, Limit); return; }
    objects++;
    if (x is null) { Section(81, path, Missing); return; }
    Section(81, path);
    uint64 mark;
    mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(int(x.GameTime)); }
    catch { Failure(mark, 1); }
    mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(uint8(x.IsSpectator ? 1 : 0)); }
    catch { Failure(mark, 2); }
    mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(uint8(x.IsSpectatorClient ? 1 : 0)); }
    catch { Failure(mark, 3); }
    mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(uint8(x.UseClans ? 1 : 0)); }
    catch { Failure(mark, 4); }
    mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(uint8(x.UseForcedClans ? 1 : 0)); }
    catch { Failure(mark, 5); }
    mark = body.GetPosition();
    try { body.Write(uint16(6)); body.Write(uint8(x.IsInGameMenuDisplayed ? 1 : 0)); }
    catch { Failure(mark, 6); }
    mark = body.GetPosition();
    try { body.Write(uint16(7)); if (!Wide(x.CurrentServerModeName)) { Failure(mark, 7, Unsupported); } }
    catch { Failure(mark, 7); }
    mark = body.GetPosition();
    try { body.Write(uint16(8)); body.Write(uint8(x.IsSpectatorMode ? 1 : 0)); }
    catch { Failure(mark, 8); }
    mark = body.GetPosition();
    try { body.Write(uint16(9)); body.Write(uint8(x.PageIsVisible ? 1 : 0)); }
    catch { Failure(mark, 9); }
    mark = body.GetPosition();
    try { body.Write(uint16(10)); body.Write(uint(x.Now)); }
    catch { Failure(mark, 10); }
    mark = body.GetPosition();
    try { body.Write(uint16(11)); body.Write(uint(x.Period)); }
    catch { Failure(mark, 11); }
    mark = body.GetPosition();
    try { body.Write(uint16(12)); body.Write(uint(x.CurrentTime)); }
    catch { Failure(mark, 12); }
    mark = body.GetPosition();
    try { body.Write(uint16(13)); body.Write(uint8(x.IsTeamMode ? 1 : 0)); }
    catch { Failure(mark, 13); }
    mark = body.GetPosition();
    try { body.Write(uint16(14)); body.Write(uint8(x.IsForcedTeams ? 1 : 0)); }
    catch { Failure(mark, 14); }
    Queue_CGameScriptHandlerPlaygroundInterface(x, path, depth);
    try {
      Read_CGamePlayerInfo(x.LocalUser, path + ".LocalUser", depth+1);
    } catch { Section(26, path + ".LocalUser", Unreadable); }
    try {
      if ((setup || results) && !path.EndsWith(".ScriptHandler") && x.PageIsVisible) {
      Read_CGameManialinkPage(x.Page, path + ".Page", depth+1);
    }
    } catch { Section(40, path + ".Page", Unreadable); }
    try {
      Read_CGamePlaygroundClientScriptAPI(x.Playground, path + ".Playground", depth+1);
    } catch { Section(60, path + ".Playground", Unreadable); }
    try {
      Read_CGamePlaygroundUIConfig(x.UI, path + ".UI", depth+1);
    } catch { Section(87, path + ".UI", Unreadable); }
    try {
      Read_CGamePlaygroundUIConfig(x.ClientUI, path + ".ClientUI", depth+1);
    } catch { Section(87, path + ".ClientUI", Unreadable); }
    try {
      Read_CGameCtnChallenge(x.Map, path + ".Map", depth+1);
    } catch { Section(115, path + ".Map", Unreadable); }
  }

void Queue_CGameManiaAppPlayground(CGameManiaAppPlayground@ x, const string &in path, uint depth = 0) {
    if (x is null) { Section(14, path + ".PendingEvents", Missing); return; }
    try {
      uint n = x.PendingEvents.Length;
      if (n == 0) Section(14, path + ".PendingEvents", Empty);
      uint stop = 512;
      if (n > stop) Section(14, path + ".PendingEvents", Limit);
      for (uint i = 0; i < n && i < stop && !Full(); i++) {
        if (objects >= MaxObjects) { Section(14, path + ".PendingEvents", Limit); break; }
        try {
          Read_CGameManiaAppPlaygroundScriptEvent(x.PendingEvents[i], path + ".PendingEvents" + "[" + i + "]", depth+1);
        } catch { Section(14, path + ".PendingEvents" + "[" + i + "]", Unreadable); }
      }
    } catch { Section(14, path + ".PendingEvents", Unreadable); }
  }

void QueueLayers(CGameManiaAppPlayground@ x, const string &in path) {
    if (x is null) return;
    try {
      if (!x.IsVisible) return;
      uint n = x.UILayers.Length;
      if (n > 512) Section(38, path + ".UILayers", Limit);
      for (uint i = 0; i < n && i < 512 && !Full(); i++) {
        try {
          auto layer = x.UILayers[i];
          if (layer is null || !layer.IsVisible) continue;
          auto page = layer.LocalPage;
          if (page is null || page.ScriptHandler is null) continue;
          string source = path + ".UILayers[" + i + "].LocalPage.ScriptHandler";
          auto handler = page.ScriptHandler;
          if (handler is null) Section(42, source, WrongClass);
          else Queue_CGameManialinkScriptHandler(handler, source);
        } catch { Section(38, path + ".UILayers[" + i + "]", Unreadable); }
      }
    } catch { Section(38, path + ".UILayers", Unreadable); }
  }

void Read_CGameManiaAppPlayground(CGameManiaAppPlayground@ x, const string &in path, uint depth) {
    if (Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(83, path, Limit); return; }
    objects++;
    if (x is null) { Section(83, path, Missing); return; }
    Section(83, path);
    uint64 mark;
    mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(int(x.Now)); }
    catch { Failure(mark, 1); }
    mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(uint8(x.IsVisible ? 1 : 0)); }
    catch { Failure(mark, 2); }
    mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(uint8(x.EnableMenuNavigationInputs ? 1 : 0)); }
    catch { Failure(mark, 3); }
    Queue_CGameManiaAppPlayground(x, path, depth);
    try {
      Read_CGamePlayerInfo(x.LocalUser, path + ".LocalUser", depth+1);
    } catch { Section(26, path + ".LocalUser", Unreadable); }
    try {
      if (x.IsVisible) {
      uint n = x.UILayers.Length;
      if (n == 0) Section(38, path + ".UILayers", Empty);
      uint stop = 512;
      if (n > stop) Section(38, path + ".UILayers", Limit);
      for (uint i = 0; i < n && i < stop && !Full(); i++) {
        if (objects >= MaxObjects) { Section(38, path + ".UILayers", Limit); break; }
        try {
          Read_CGameUILayer(x.UILayers[i], path + ".UILayers" + "[" + i + "]", depth+1);
        } catch { Section(38, path + ".UILayers" + "[" + i + "]", Unreadable); }
      }
    }
    } catch { Section(38, path + ".UILayers", Unreadable); }
    try {
      Read_CGamePlaygroundClientScriptAPI(x.Playground, path + ".Playground", depth+1);
    } catch { Section(60, path + ".Playground", Unreadable); }
    try {
      Read_CGamePlaygroundUIConfig(x.UI, path + ".UI", depth+1);
    } catch { Section(87, path + ".UI", Unreadable); }
    try {
      Read_CGamePlaygroundUIConfig(x.ClientUI, path + ".ClientUI", depth+1);
    } catch { Section(87, path + ".ClientUI", Unreadable); }
    try {
      Read_CGameCtnChallenge(x.Map, path + ".Map", depth+1);
    } catch { Section(115, path + ".Map", Unreadable); }
  }

void Read_CGamePlaygroundUIConfigMgr(CGamePlaygroundUIConfigMgr@ x, const string &in path, uint depth) {
    if (Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(85, path, Limit); return; }
    objects++;
    if (x is null) { Section(85, path, Missing); return; }
    Section(85, path);
    uint64 mark;
    mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(uint(x.UISequenceMaxDuration)); }
    catch { Failure(mark, 1); }
    mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(uint8(x.HoldLoadingScreen ? 1 : 0)); }
    catch { Failure(mark, 2); }
    try {
      Read_CGamePlaygroundUIConfig(x.UIAll, path + ".UIAll", depth+1);
    } catch { Section(87, path + ".UIAll", Unreadable); }
    try {
      uint n = x.UI.Length;
      if (n == 0) Section(87, path + ".UI", Empty);
      uint stop = 512;
      if (n > stop) Section(87, path + ".UI", Limit);
      for (uint i = 0; i < n && i < stop && !Full(); i++) {
        if (objects >= MaxObjects) { Section(87, path + ".UI", Limit); break; }
        try {
          Read_CGamePlaygroundUIConfig(x.UI[i], path + ".UI" + "[" + i + "]", depth+1);
        } catch { Section(87, path + ".UI" + "[" + i + "]", Unreadable); }
      }
    } catch { Section(87, path + ".UI", Unreadable); }
    try {
      Read_CGamePlaygroundUIConfig(x.LocalPlayerConfig, path + ".LocalPlayerConfig", depth+1);
    } catch { Section(87, path + ".LocalPlayerConfig", Unreadable); }
    try {
      Read_CGamePlaygroundUIConfig(x.LocalPlayerConfig1, path + ".LocalPlayerConfig1", depth+1);
    } catch { Section(87, path + ".LocalPlayerConfig1", Unreadable); }
    try {
      Read_CGamePlaygroundUIConfig(x.LocalPlayerConfig2, path + ".LocalPlayerConfig2", depth+1);
    } catch { Section(87, path + ".LocalPlayerConfig2", Unreadable); }
    try {
      Read_CGamePlaygroundUIConfig(x.LocalPlayerConfig3, path + ".LocalPlayerConfig3", depth+1);
    } catch { Section(87, path + ".LocalPlayerConfig3", Unreadable); }
    try {
      if (results) {
      uint n = x.UILayers.Length;
      if (n == 0) Section(38, path + ".UILayers", Empty);
      uint stop = 512;
      if (n > stop) Section(38, path + ".UILayers", Limit);
      for (uint i = 0; i < n && i < stop && !Full(); i++) {
        if (objects >= MaxObjects) { Section(38, path + ".UILayers", Limit); break; }
        try {
          Read_CGameUILayer(x.UILayers[i], path + ".UILayers" + "[" + i + "]", depth+1);
        } catch { Section(38, path + ".UILayers" + "[" + i + "]", Unreadable); }
      }
    }
    } catch { Section(38, path + ".UILayers", Unreadable); }
    try {
      if (results) {
      uint n = x.UIReplayLayers.Length;
      if (n == 0) Section(38, path + ".UIReplayLayers", Empty);
      uint stop = 512;
      if (n > stop) Section(38, path + ".UIReplayLayers", Limit);
      for (uint i = 0; i < n && i < stop && !Full(); i++) {
        if (objects >= MaxObjects) { Section(38, path + ".UIReplayLayers", Limit); break; }
        try {
          Read_CGameUILayer(x.UIReplayLayers[i], path + ".UIReplayLayers" + "[" + i + "]", depth+1);
        } catch { Section(38, path + ".UIReplayLayers" + "[" + i + "]", Unreadable); }
      }
    }
    } catch { Section(38, path + ".UIReplayLayers", Unreadable); }
  }

void QueueLayers(CGamePlaygroundUIConfig@ x, const string &in path) {
    if (x is null) return;
    try {
      uint n = x.UILayers.Length;
      if (n > 512) Section(38, path + ".UILayers", Limit);
      for (uint i = 0; i < n && i < 512 && !Full(); i++) {
        try {
          auto layer = x.UILayers[i];
          if (layer is null || !layer.IsVisible) continue;
          auto page = layer.LocalPage;
          if (page is null || page.ScriptHandler is null) continue;
          string source = path + ".UILayers[" + i + "].LocalPage.ScriptHandler";
          auto handler = page.ScriptHandler;
          if (handler is null) Section(42, source, WrongClass);
          else Queue_CGameManialinkScriptHandler(handler, source);
        } catch { Section(38, path + ".UILayers[" + i + "]", Unreadable); }
      }
    } catch { Section(38, path + ".UILayers", Unreadable); }
  }

void Read_CGamePlaygroundUIConfig(CGamePlaygroundUIConfig@ x, const string &in path, uint depth) {
    if (Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(87, path, Limit); return; }
    objects++;
    if (x is null) { Section(87, path, Missing); return; }
    Section(87, path);
    uint64 mark;
    mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(int(x.UISequence)); }
    catch { Failure(mark, 1); }
    mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(uint8(x.UISequenceIsCompleted ? 1 : 0)); }
    catch { Failure(mark, 2); }
    mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(uint(x.UISequence_CustomMTRefTime)); }
    catch { Failure(mark, 3); }
    mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(uint8(x.UISequence_CanSkipIntroMT ? 1 : 0)); }
    catch { Failure(mark, 4); }
    mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(int(x.CountdownEndTime)); }
    catch { Failure(mark, 5); }
    mark = body.GetPosition();
    try { body.Write(uint16(6)); Vector(x.CountdownCoord); }
    catch { Failure(mark, 6); }
    mark = body.GetPosition();
    try { body.Write(uint16(7)); body.Write(int(x.UIStatus)); }
    catch { Failure(mark, 7); }
    mark = body.GetPosition();
    try { body.Write(uint16(8)); body.Write(int(x.BigMessageSound)); }
    catch { Failure(mark, 8); }
    mark = body.GetPosition();
    try { body.Write(uint16(9)); body.Write(uint(x.BigMessageSoundVariant)); }
    catch { Failure(mark, 9); }
    mark = body.GetPosition();
    try { body.Write(uint16(10)); body.Write(float(x.GaugeRatio)); }
    catch { Failure(mark, 10); }
    mark = body.GetPosition();
    try { body.Write(uint16(11)); body.Write(uint(x.GaugeClan)); }
    catch { Failure(mark, 11); }
    mark = body.GetPosition();
    try { body.Write(uint16(12)); body.Write(uint8(x.OverlayHideAll ? 1 : 0)); }
    catch { Failure(mark, 12); }
    mark = body.GetPosition();
    try { body.Write(uint16(13)); body.Write(uint8(x.OverlayHideNotices ? 1 : 0)); }
    catch { Failure(mark, 13); }
    mark = body.GetPosition();
    try { body.Write(uint16(14)); body.Write(uint8(x.OverlayHideMapInfo ? 1 : 0)); }
    catch { Failure(mark, 14); }
    mark = body.GetPosition();
    try { body.Write(uint16(15)); body.Write(uint8(x.OverlayHideOpponentsInfo ? 1 : 0)); }
    catch { Failure(mark, 15); }
    mark = body.GetPosition();
    try { body.Write(uint16(16)); body.Write(uint8(x.OverlayHideCheckPointList ? 1 : 0)); }
    catch { Failure(mark, 16); }
    mark = body.GetPosition();
    try { body.Write(uint16(17)); body.Write(uint8(x.OverlayHideRoundScores ? 1 : 0)); }
    catch { Failure(mark, 17); }
    mark = body.GetPosition();
    try { body.Write(uint16(18)); body.Write(uint8(x.OverlayHideCountdown ? 1 : 0)); }
    catch { Failure(mark, 18); }
    mark = body.GetPosition();
    try { body.Write(uint16(19)); body.Write(uint8(x.OverlayHideGauges ? 1 : 0)); }
    catch { Failure(mark, 19); }
    mark = body.GetPosition();
    try { body.Write(uint16(20)); body.Write(uint8(x.OverlayHide321Go ? 1 : 0)); }
    catch { Failure(mark, 20); }
    mark = body.GetPosition();
    try { body.Write(uint16(21)); body.Write(uint8(x.OverlayHideBackground ? 1 : 0)); }
    catch { Failure(mark, 21); }
    mark = body.GetPosition();
    try { body.Write(uint16(22)); body.Write(uint8(x.OverlayHideChrono ? 1 : 0)); }
    catch { Failure(mark, 22); }
    mark = body.GetPosition();
    try { body.Write(uint16(23)); body.Write(uint8(x.OverlayHideSpeedAndDist ? 1 : 0)); }
    catch { Failure(mark, 23); }
    mark = body.GetPosition();
    try { body.Write(uint16(24)); body.Write(uint8(x.OverlayHidePersonnalBestAndRank ? 1 : 0)); }
    catch { Failure(mark, 24); }
    mark = body.GetPosition();
    try { body.Write(uint16(25)); body.Write(uint8(x.OverlayHidePosition ? 1 : 0)); }
    catch { Failure(mark, 25); }
    mark = body.GetPosition();
    try { body.Write(uint16(26)); body.Write(uint8(x.OverlayHideCheckPointTime ? 1 : 0)); }
    catch { Failure(mark, 26); }
    mark = body.GetPosition();
    try { body.Write(uint16(27)); body.Write(uint8(x.OverlayHideEndMapLadderRecap ? 1 : 0)); }
    catch { Failure(mark, 27); }
    mark = body.GetPosition();
    try { body.Write(uint16(28)); body.Write(uint8(x.OverlayHideMultilapInfos ? 1 : 0)); }
    catch { Failure(mark, 28); }
    mark = body.GetPosition();
    try { body.Write(uint16(29)); body.Write(uint8(x.OverlayHideSpectatorControllers ? 1 : 0)); }
    catch { Failure(mark, 29); }
    mark = body.GetPosition();
    try { body.Write(uint16(30)); body.Write(uint8(x.OverlayHideSpectatorInfos ? 1 : 0)); }
    catch { Failure(mark, 30); }
    mark = body.GetPosition();
    try { body.Write(uint16(31)); body.Write(int(x.ScoreTableVisibility)); }
    catch { Failure(mark, 31); }
    mark = body.GetPosition();
    try { body.Write(uint16(32)); body.Write(int(x.SmallScoreTableVisibility)); }
    catch { Failure(mark, 32); }
    mark = body.GetPosition();
    try { body.Write(uint16(33)); body.Write(uint8(x.ScoreTableOnlyManialink ? 1 : 0)); }
    catch { Failure(mark, 33); }
    mark = body.GetPosition();
    try { body.Write(uint16(34)); body.Write(uint8(x.AltMenuNoDefaultScores ? 1 : 0)); }
    catch { Failure(mark, 34); }
    mark = body.GetPosition();
    try { body.Write(uint16(35)); body.Write(uint8(x.AltMenuNoCustomScores ? 1 : 0)); }
    catch { Failure(mark, 35); }
    mark = body.GetPosition();
    try { body.Write(uint16(36)); body.Write(uint8(x.OverlayScoreSummary ? 1 : 0)); }
    catch { Failure(mark, 36); }
    mark = body.GetPosition();
    try { body.Write(uint16(37)); body.Write(uint(x.ScoreSummary_Player1.Value)); }
    catch { Failure(mark, 37); }
    mark = body.GetPosition();
    try { body.Write(uint16(38)); body.Write(int(x.ScoreSummary_Points1)); }
    catch { Failure(mark, 38); }
    mark = body.GetPosition();
    try { body.Write(uint16(39)); body.Write(int(x.ScoreSummary_RoundPoints1)); }
    catch { Failure(mark, 39); }
    mark = body.GetPosition();
    try { body.Write(uint16(40)); body.Write(int(x.ScoreSummary_MatchPoints1)); }
    catch { Failure(mark, 40); }
    mark = body.GetPosition();
    try { body.Write(uint16(41)); body.Write(float(x.ScoreSummary_Gauge1)); }
    catch { Failure(mark, 41); }
    mark = body.GetPosition();
    try { body.Write(uint16(42)); body.Write(uint(x.ScoreSummary_Player2.Value)); }
    catch { Failure(mark, 42); }
    mark = body.GetPosition();
    try { body.Write(uint16(43)); body.Write(int(x.ScoreSummary_Points2)); }
    catch { Failure(mark, 43); }
    mark = body.GetPosition();
    try { body.Write(uint16(44)); body.Write(int(x.ScoreSummary_RoundPoints2)); }
    catch { Failure(mark, 44); }
    mark = body.GetPosition();
    try { body.Write(uint16(45)); body.Write(int(x.ScoreSummary_MatchPoints2)); }
    catch { Failure(mark, 45); }
    mark = body.GetPosition();
    try { body.Write(uint16(46)); body.Write(float(x.ScoreSummary_Gauge2)); }
    catch { Failure(mark, 46); }
    mark = body.GetPosition();
    try { body.Write(uint16(47)); body.Write(uint8(x.ScreenIn3dHideScoreSummary ? 1 : 0)); }
    catch { Failure(mark, 47); }
    mark = body.GetPosition();
    try { body.Write(uint16(48)); body.Write(uint8(x.ScreenIn3dHideVersus ? 1 : 0)); }
    catch { Failure(mark, 48); }
    mark = body.GetPosition();
    try { body.Write(uint16(49)); body.Write(uint8(x.ForceSpectator ? 1 : 0)); }
    catch { Failure(mark, 49); }
    mark = body.GetPosition();
    try { body.Write(uint16(50)); body.Write(uint(x.SpectatorForceCameraType)); }
    catch { Failure(mark, 50); }
    mark = body.GetPosition();
    try { body.Write(uint16(51)); body.Write(uint(x.SpectatorAutoTarget.Value)); }
    catch { Failure(mark, 51); }
    mark = body.GetPosition();
    try { body.Write(uint16(52)); body.Write(uint(x.SpectatorForcedTarget.Value)); }
    catch { Failure(mark, 52); }
    mark = body.GetPosition();
    try { body.Write(uint16(53)); body.Write(int(x.SpectatorForcedClan)); }
    catch { Failure(mark, 53); }
    mark = body.GetPosition();
    try { body.Write(uint16(54)); body.Write(float(x.SpectatorCamAutoLatitude)); }
    catch { Failure(mark, 54); }
    mark = body.GetPosition();
    try { body.Write(uint16(55)); body.Write(float(x.SpectatorCamAutoLongitude)); }
    catch { Failure(mark, 55); }
    mark = body.GetPosition();
    try { body.Write(uint16(56)); body.Write(float(x.SpectatorCamAutoRadius)); }
    catch { Failure(mark, 56); }
    mark = body.GetPosition();
    try { body.Write(uint16(57)); body.Write(int(x.SpectatorObserverMode)); }
    catch { Failure(mark, 57); }
    try {
      if (results && path.StartsWith("GetApp().CurrentPlayground.UIConfigs[")) {
      uint n = x.UILayers.Length;
      if (n == 0) Section(38, path + ".UILayers", Empty);
      uint stop = 512;
      if (n > stop) Section(38, path + ".UILayers", Limit);
      for (uint i = 0; i < n && i < stop && !Full(); i++) {
        if (objects >= MaxObjects) { Section(38, path + ".UILayers", Limit); break; }
        try {
          Read_CGameUILayer(x.UILayers[i], path + ".UILayers" + "[" + i + "]", depth+1);
        } catch { Section(38, path + ".UILayers" + "[" + i + "]", Unreadable); }
      }
    }
    } catch { Section(38, path + ".UILayers", Unreadable); }
  }

void Read_CGamePlayerCameraSet(CGamePlayerCameraSet@ x, const string &in path, uint depth) {
    if (Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(89, path, Limit); return; }
    objects++;
    if (x is null) { Section(89, path, Missing); return; }
    Section(89, path);
    uint64 mark;
    mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(uint(x.SwitchDuration)); }
    catch { Failure(mark, 1); }
    mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(int(x.DefaultCam)); }
    catch { Failure(mark, 2); }
    try {
      Read_CGameControlCameraMaster(x.CamsMaster, path + ".CamsMaster", depth+1);
    } catch { Section(90, path + ".CamsMaster", Unreadable); }
  }

void Read_CGameControlCameraMaster(CGameControlCameraMaster@ x, const string &in path, uint depth) {
    if (Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(90, path, Limit); return; }
    objects++;
    if (x is null) { Section(90, path, Missing); return; }
    Section(90, path);
    uint64 mark;
    mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(uint(x.CurrentCam)); }
    catch { Failure(mark, 1); }
    mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(uint8(x.IsSwitching ? 1 : 0)); }
    catch { Failure(mark, 2); }
    try {
      uint n = x.ManagedCams.Length;
      if (n == 0) Section(91, path + ".ManagedCams", Empty);
      uint stop = 512;
      if (n > stop) Section(91, path + ".ManagedCams", Limit);
      for (uint i = 0; i < n && i < stop && !Full(); i++) {
        if (objects >= MaxObjects) { Section(91, path + ".ManagedCams", Limit); break; }
        try {
          Read_CGameControlCamera(x.ManagedCams[i], path + ".ManagedCams" + "[" + i + "]", depth+1);
        } catch { Section(91, path + ".ManagedCams" + "[" + i + "]", Unreadable); }
      }
    } catch { Section(91, path + ".ManagedCams", Unreadable); }
  }

void Read_CGameControlCamera(CGameControlCamera@ x, const string &in path, uint depth) {
    if (Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(91, path, Limit); return; }
    objects++;
    if (x is null) { Section(91, path, Missing); return; }
    Section(91, path);
    uint64 mark;
    mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(uint8(x.IsActive ? 1 : 0)); }
    catch { Failure(mark, 1); }
    mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(uint8(x.IsFirstPerson ? 1 : 0)); }
    catch { Failure(mark, 2); }
    mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(uint(x.FollowedGameMobilId)); }
    catch { Failure(mark, 3); }
    mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(float(x.Fov)); }
    catch { Failure(mark, 4); }
    mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(float(x.NearZ)); }
    catch { Failure(mark, 5); }
    mark = body.GetPosition();
    try { body.Write(uint16(6)); body.Write(float(x.FarZ)); }
    catch { Failure(mark, 6); }
  }

void Read_CGameCamera(CGameCamera@ x, const string &in path, uint depth) {
    if (Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(92, path, Limit); return; }
    objects++;
    if (x is null) { Section(92, path, Missing); return; }
    Section(92, path);
    uint64 mark;
    mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(uint(x.GroupIndex)); }
    catch { Failure(mark, 1); }
    try {
      Read_CSceneCamera(x.SceneCamera, path + ".SceneCamera", depth+1);
    } catch { Section(93, path + ".SceneCamera", Unreadable); }
  }

void Read_CSceneCamera(CSceneCamera@ x, const string &in path, uint depth) {
    if (Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(93, path, Limit); return; }
    objects++;
    if (x is null) { Section(93, path, Missing); return; }
    Section(93, path);
    uint64 mark;
    mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(uint8(x.IsActive ? 1 : 0)); }
    catch { Failure(mark, 1); }
  }

void Read_CGameCtnMediaClipPlayer(CGameCtnMediaClipPlayer@ x, const string &in path, uint depth) {
    if (Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(95, path, Limit); return; }
    objects++;
    if (x is null) { Section(95, path, Missing); return; }
    Section(95, path);
    uint64 mark;
    mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(uint(x.LocalPlayerGameMobilId)); }
    catch { Failure(mark, 1); }
    try {
      Read_CGameCtnMediaClip(x.Clip, path + ".Clip", depth+1);
    } catch { Section(97, path + ".Clip", Unreadable); }
  }

void Read_CGameCtnMediaClip(CGameCtnMediaClip@ x, const string &in path, uint depth) {
    if (Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(97, path, Limit); return; }
    objects++;
    if (x is null) { Section(97, path, Missing); return; }
    Section(97, path);
    uint64 mark;
    mark = body.GetPosition();
    try { body.Write(uint16(1)); if (!Wide(x.Name)) { Failure(mark, 1, Unsupported); } }
    catch { Failure(mark, 1); }
    mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(uint8(x.StopOnRespawn ? 1 : 0)); }
    catch { Failure(mark, 2); }
    mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(uint(x.LocalPlayerGhostId)); }
    catch { Failure(mark, 3); }
    try {
      uint n = x.Tracks.Length;
      if (n == 0) Section(180, path + ".Tracks", Empty);
      uint stop = 512;
      if (n > stop) Section(180, path + ".Tracks", Limit);
      for (uint i = 0; i < n && i < stop && !Full(); i++) {
        if (objects >= MaxObjects) { Section(180, path + ".Tracks", Limit); break; }
        try {
          Read_CGameCtnMediaTrack(x.Tracks[i], path + ".Tracks" + "[" + i + "]", depth+1);
        } catch { Section(180, path + ".Tracks" + "[" + i + "]", Unreadable); }
      }
    } catch { Section(180, path + ".Tracks", Unreadable); }
  }

void Read_CGameOfficialRecord(CGameOfficialRecord@ x, const string &in path, uint depth) {
    if (Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(99, path, Limit); return; }
    objects++;
    if (x is null) { Section(99, path, Missing); return; }
    Section(99, path);
    uint64 mark;
    mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(int(x.State)); }
    catch { Failure(mark, 1); }
    mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(uint8(x.IsAllowed ? 1 : 0)); }
    catch { Failure(mark, 2); }
    mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(uint8(x.IsRunning ? 1 : 0)); }
    catch { Failure(mark, 3); }
    mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(uint8(x.IsBroken ? 1 : 0)); }
    catch { Failure(mark, 4); }
    mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(uint8(x.IsCustom ? 1 : 0)); }
    catch { Failure(mark, 5); }
    mark = body.GetPosition();
    try { body.Write(uint16(6)); body.Write(uint(x.RecordTime)); }
    catch { Failure(mark, 6); }
    mark = body.GetPosition();
    try { body.Write(uint16(7)); body.Write(uint(x.Record)); }
    catch { Failure(mark, 7); }
    mark = body.GetPosition();
    try { body.Write(uint16(8)); body.Write(uint(x.OldRecord)); }
    catch { Failure(mark, 8); }
    mark = body.GetPosition();
    try { body.Write(uint16(9)); body.Write(uint8(x.MustUploadReplay ? 1 : 0)); }
    catch { Failure(mark, 9); }
    try {
      Read_CGameCtnChallengeInfo(x.ChallengeInfo, path + ".ChallengeInfo", depth+1);
    } catch { Section(117, path + ".ChallengeInfo", Unreadable); }
  }

void Read_CTrackManiaScore(CTrackManiaScore@ x, const string &in path, uint depth) {
    if (Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(100, path, Limit); return; }
    objects++;
    if (x is null) { Section(100, path, Missing); return; }
    Section(100, path);
    uint64 mark;
    mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(uint(x.Score)); }
    catch { Failure(mark, 1); }
    mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(int(x.LastRaceDeltaPoints)); }
    catch { Failure(mark, 2); }
    mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(uint(x.LastRaceTime)); }
    catch { Failure(mark, 3); }
    mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(uint(x.BestTime)); }
    catch { Failure(mark, 4); }
    mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(uint(x.BestStuntsScore)); }
    catch { Failure(mark, 5); }
    mark = body.GetPosition();
    try { body.Write(uint16(6)); body.Write(uint(x.LapsNbCheckpoint)); }
    catch { Failure(mark, 6); }
    mark = body.GetPosition();
    try { body.Write(uint16(7)); body.Write(uint(x.RaceInputsDuration)); }
    catch { Failure(mark, 7); }
    mark = body.GetPosition();
    try { body.Write(uint16(8)); body.Write(uint(x.RaceSimDataSimulationSeed)); }
    catch { Failure(mark, 8); }
    mark = body.GetPosition();
    try { body.Write(uint16(9)); body.Write(uint(x.BestRaceInputsTimeStartInReplay)); }
    catch { Failure(mark, 9); }
    mark = body.GetPosition();
    try { body.Write(uint16(10)); Text(x.StrRaceBestTime); }
    catch { Failure(mark, 10); }
    mark = body.GetPosition();
    try { body.Write(uint16(11)); Text(x.StrPrevRaceTime); }
    catch { Failure(mark, 11); }
    mark = body.GetPosition();
    try { body.Write(uint16(12)); Text(x.StrPrevRaceDeltaPoints); }
    catch { Failure(mark, 12); }
    mark = body.GetPosition();
    try { body.Write(uint16(13)); Text(x.StrBestStuntsScore); }
    catch { Failure(mark, 13); }
    mark = body.GetPosition();
    try { body.Write(uint16(14)); body.Write(uint(x.TeamNum)); }
    catch { Failure(mark, 14); }
    mark = body.GetPosition();
    try { body.Write(uint16(15)); body.Write(int(x.Points)); }
    catch { Failure(mark, 15); }
    mark = body.GetPosition();
    try { body.Write(uint16(16)); body.Write(int(x.PrevRaceDeltaPoints)); }
    catch { Failure(mark, 16); }
    try {
      Read_CTmRaceResultNod(x.BestRace, path + ".BestRace", depth+1);
    } catch { Section(103, path + ".BestRace", Unreadable); }
    try {
      Read_CTmRaceResultNod(x.BestLap, path + ".BestLap", depth+1);
    } catch { Section(103, path + ".BestLap", Unreadable); }
    try {
      Read_CTmRaceResultNod(x.PrevRace, path + ".PrevRace", depth+1);
    } catch { Section(103, path + ".PrevRace", Unreadable); }
    try {
      Read_CTmRaceResultNod(x.TempResult, path + ".TempResult", depth+1);
    } catch { Section(103, path + ".TempResult", Unreadable); }
  }

void Read_CTmRaceRulesScore(CTmRaceRulesScore@ x, const string &in path, uint depth) {
    if (Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(101, path, Limit); return; }
    objects++;
    if (x is null) { Section(101, path, Missing); return; }
    Section(101, path);
    uint64 mark;
    mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(uint(x.TeamNum)); }
    catch { Failure(mark, 1); }
    mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(int(x.Points)); }
    catch { Failure(mark, 2); }
    mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(int(x.PrevRaceDeltaPoints)); }
    catch { Failure(mark, 3); }
    try {
      Read_CTmRaceResultNod(x.BestRace, path + ".BestRace", depth+1);
    } catch { Section(103, path + ".BestRace", Unreadable); }
    try {
      Read_CTmRaceResultNod(x.BestLap, path + ".BestLap", depth+1);
    } catch { Section(103, path + ".BestLap", Unreadable); }
    try {
      Read_CTmRaceResultNod(x.PrevRace, path + ".PrevRace", depth+1);
    } catch { Section(103, path + ".PrevRace", Unreadable); }
    try {
      Read_CTmRaceResultNod(x.TempResult, path + ".TempResult", depth+1);
    } catch { Section(103, path + ".TempResult", Unreadable); }
  }

void Read_CTmRaceResultNod(CTmRaceResultNod@ x, const string &in path, uint depth) {
    if (Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(103, path, Limit); return; }
    objects++;
    if (x is null) { Section(103, path, Missing); return; }
    Section(103, path);
    uint64 mark;
    mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(int(x.Time)); }
    catch { Failure(mark, 1); }
    mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(int(x.StuntsScore)); }
    catch { Failure(mark, 2); }
    mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(int(x.NbRespawns)); }
    catch { Failure(mark, 3); }
    mark = body.GetPosition();
    try { body.Write(uint16(4)); uint count = x.Checkpoints.Length;
      if (count > MaxItems) { Failure(mark, 4, Limit); }
      else {
        body.Write(count);
        for (uint j = 0; j < count && !Full(); j++) {
          body.Write(int(x.Checkpoints[j]));
        }
      } }
    catch { Failure(mark, 4); }
  }

void Read_CGamePlaygroundControlScores(CGamePlaygroundControlScores@ x, const string &in path, uint depth) {
    if (Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(105, path, Limit); return; }
    objects++;
    if (x is null) { Section(105, path, Missing); return; }
    Section(105, path);
    uint64 mark;
    mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(uint8(x.Rank ? 1 : 0)); }
    catch { Failure(mark, 1); }
    mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(uint8(x.IsLocalPlayer ? 1 : 0)); }
    catch { Failure(mark, 2); }
    mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(uint8(x.IsSpectator ? 1 : 0)); }
    catch { Failure(mark, 3); }
    mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(uint8(x.Score ? 1 : 0)); }
    catch { Failure(mark, 4); }
    mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(uint8(x.ScoreInc ? 1 : 0)); }
    catch { Failure(mark, 5); }
    mark = body.GetPosition();
    try { body.Write(uint16(6)); body.Write(uint8(x.LapScore ? 1 : 0)); }
    catch { Failure(mark, 6); }
    mark = body.GetPosition();
    try { body.Write(uint16(7)); body.Write(uint8(x.CupModeResult ? 1 : 0)); }
    catch { Failure(mark, 7); }
    mark = body.GetPosition();
    try { body.Write(uint16(8)); body.Write(uint8(x.NotPlaying ? 1 : 0)); }
    catch { Failure(mark, 8); }
    mark = body.GetPosition();
    try { body.Write(uint16(9)); body.Write(uint(x.Page)); }
    catch { Failure(mark, 9); }
    mark = body.GetPosition();
    try { body.Write(uint16(10)); body.Write(uint(x.PageCount)); }
    catch { Failure(mark, 10); }
    mark = body.GetPosition();
    try { body.Write(uint16(11)); body.Write(uint(x.ListLineCount)); }
    catch { Failure(mark, 11); }
    mark = body.GetPosition();
    try { body.Write(uint16(12)); body.Write(uint(x.ListColumnCount)); }
    catch { Failure(mark, 12); }
  }

void Read_CTrackManiaControlPlayerInfoCard(CTrackManiaControlPlayerInfoCard@ x, const string &in path, uint depth) {
    if (Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(107, path, Limit); return; }
    objects++;
    if (x is null) { Section(107, path, Missing); return; }
    Section(107, path);
    uint64 mark;
    mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(uint8(x.ReadyToGoNext ? 1 : 0)); }
    catch { Failure(mark, 1); }
    mark = body.GetPosition();
    try { body.Write(uint16(2)); if (!Wide(x.StrPlayerName)) { Failure(mark, 2, Unsupported); } }
    catch { Failure(mark, 2); }
    mark = body.GetPosition();
    try { body.Write(uint16(3)); Text(x.StrCurrentRaceRank); }
    catch { Failure(mark, 3); }
    mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(uint(x.SpectatorMode)); }
    catch { Failure(mark, 4); }
    mark = body.GetPosition();
    try { body.Write(uint16(5)); Text(x.StrTotalRoundScore); }
    catch { Failure(mark, 5); }
    mark = body.GetPosition();
    try { body.Write(uint16(6)); Text(x.StrLastRaceRoundScore); }
    catch { Failure(mark, 6); }
    mark = body.GetPosition();
    try { body.Write(uint16(7)); Text(x.StrBestTimeOrScore); }
    catch { Failure(mark, 7); }
    mark = body.GetPosition();
    try { body.Write(uint16(8)); Text(x.StrPlayerRaceBestTimeOrScoreDelay); }
    catch { Failure(mark, 8); }
    mark = body.GetPosition();
    try { body.Write(uint16(9)); Text(x.StrPlayerBestRaceTime); }
    catch { Failure(mark, 9); }
    mark = body.GetPosition();
    try { body.Write(uint16(10)); Text(x.StrPlayerBestRaceScore); }
    catch { Failure(mark, 10); }
    mark = body.GetPosition();
    try { body.Write(uint16(11)); Text(x.StrRaceBestTime); }
    catch { Failure(mark, 11); }
    mark = body.GetPosition();
    try { body.Write(uint16(12)); Text(x.StrPrevRaceTimeOrScore); }
    catch { Failure(mark, 12); }
    mark = body.GetPosition();
    try { body.Write(uint16(13)); Text(x.StrOffsetFromBestAtCurrentCP_MmSsCc); }
    catch { Failure(mark, 13); }
    mark = body.GetPosition();
    try { body.Write(uint16(14)); Text(x.StrRaceBestScore); }
    catch { Failure(mark, 14); }
    mark = body.GetPosition();
    try { body.Write(uint16(15)); Text(x.StrScoreOffsetFromBestAtCurrentCP); }
    catch { Failure(mark, 15); }
    mark = body.GetPosition();
    try { body.Write(uint16(16)); body.Write(uint8(x.IsStuntsMode ? 1 : 0)); }
    catch { Failure(mark, 16); }
    mark = body.GetPosition();
    try { body.Write(uint16(17)); body.Write(uint8(x.IsRoundsMode ? 1 : 0)); }
    catch { Failure(mark, 17); }
  }

void Read_CTrackManiaControlRaceScoreCard(CTrackManiaControlRaceScoreCard@ x, const string &in path, uint depth) {
    if (Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(108, path, Limit); return; }
    objects++;
    if (x is null) { Section(108, path, Missing); return; }
    Section(108, path);
    uint64 mark;
    mark = body.GetPosition();
    try { body.Write(uint16(1)); if (!Wide(x.StrName)) { Failure(mark, 1, Unsupported); } }
    catch { Failure(mark, 1); }
    mark = body.GetPosition();
    try { body.Write(uint16(2)); Text(x.StrRank); }
    catch { Failure(mark, 2); }
    mark = body.GetPosition();
    try { body.Write(uint16(3)); Text(x.StrScore); }
    catch { Failure(mark, 3); }
    mark = body.GetPosition();
    try { body.Write(uint16(4)); Text(x.StrCheckpoint); }
    catch { Failure(mark, 4); }
    mark = body.GetPosition();
    try { body.Write(uint16(5)); Text(x.StrLastRaceTime); }
    catch { Failure(mark, 5); }
    mark = body.GetPosition();
    try { body.Write(uint16(6)); Text(x.StrBestTime); }
    catch { Failure(mark, 6); }
    mark = body.GetPosition();
    try { body.Write(uint16(7)); Text(x.StrPrevRaceDeltaPoints); }
    catch { Failure(mark, 7); }
    mark = body.GetPosition();
    try { body.Write(uint16(8)); Text(x.StrBestStuntsScore); }
    catch { Failure(mark, 8); }
  }

void Read_CGameCtnGhost(CGameCtnGhost@ x, const string &in path, uint depth) {
    if (Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(110, path, Limit); return; }
    objects++;
    if (x is null) { Section(110, path, Missing); return; }
    Section(110, path);
    uint64 mark;
    mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(uint(x.Duration)); }
    catch { Failure(mark, 1); }
    mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(uint(x.Size)); }
    catch { Failure(mark, 2); }
    mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(uint(x.ModelIdentName.Value)); }
    catch { Failure(mark, 3); }
    mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(int(x.ModelIdentCollection)); }
    catch { Failure(mark, 4); }
    mark = body.GetPosition();
    try { body.Write(uint16(5)); Text(x.RecordingContext); }
    catch { Failure(mark, 5); }
    mark = body.GetPosition();
    try { body.Write(uint16(6)); Vector(x.LightTrailColor); }
    catch { Failure(mark, 6); }
    mark = body.GetPosition();
    try { body.Write(uint16(7)); body.Write(uint(x.RaceTime)); }
    catch { Failure(mark, 7); }
    mark = body.GetPosition();
    try { body.Write(uint16(8)); body.Write(uint(x.NbRespawns)); }
    catch { Failure(mark, 8); }
    mark = body.GetPosition();
    try { body.Write(uint16(9)); body.Write(uint(x.StuntsScore)); }
    catch { Failure(mark, 9); }
    mark = body.GetPosition();
    try { body.Write(uint16(10)); body.Write(uint(x.EventsDuration)); }
    catch { Failure(mark, 10); }
    mark = body.GetPosition();
    try { body.Write(uint16(11)); if (!Wide(x.GhostNickname)) { Failure(mark, 11, Unsupported); } }
    catch { Failure(mark, 11); }
    mark = body.GetPosition();
    try { body.Write(uint16(12)); body.Write(uint(x.Id.Value)); }
    catch { Failure(mark, 12); }
  }

void Read_CGameCtnReplayRecord(CGameCtnReplayRecord@ x, const string &in path, uint depth) {
    if (Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(112, path, Limit); return; }
    objects++;
    if (x is null) { Section(112, path, Missing); return; }
    Section(112, path);
    uint64 mark;
    mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(uint(x.Duration)); }
    catch { Failure(mark, 1); }
    try {
      Read_CGameCtnMediaClip(x.Clip, path + ".Clip", depth+1);
    } catch { Section(97, path + ".Clip", Unreadable); }
    try {
      uint n = x.Ghosts.Length;
      if (n == 0) Section(110, path + ".Ghosts", Empty);
      uint stop = 512;
      if (n > stop) Section(110, path + ".Ghosts", Limit);
      for (uint i = 0; i < n && i < stop && !Full(); i++) {
        if (objects >= MaxObjects) { Section(110, path + ".Ghosts", Limit); break; }
        try {
          Read_CGameCtnGhost(x.Ghosts[i], path + ".Ghosts" + "[" + i + "]", depth+1);
        } catch { Section(110, path + ".Ghosts" + "[" + i + "]", Unreadable); }
      }
    } catch { Section(110, path + ".Ghosts", Unreadable); }
    try {
      Read_CGameCtnChallenge(x.Challenge, path + ".Challenge", depth+1);
    } catch { Section(115, path + ".Challenge", Unreadable); }
  }

void Read_CGameHighScore(CGameHighScore@ x, const string &in path, uint depth) {
    if (Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(114, path, Limit); return; }
    objects++;
    if (x is null) { Section(114, path, Missing); return; }
    Section(114, path);
    uint64 mark;
    mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(uint(x.Time)); }
    catch { Failure(mark, 1); }
    mark = body.GetPosition();
    try { body.Write(uint16(2)); if (!Wide(x.Score)) { Failure(mark, 2, Unsupported); } }
    catch { Failure(mark, 2); }
    mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(uint(x.Rank)); }
    catch { Failure(mark, 3); }
    mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(uint(x.Count)); }
    catch { Failure(mark, 4); }
    mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(int(x.Medal)); }
    catch { Failure(mark, 5); }
    mark = body.GetPosition();
    try { if (!setup) { body.Write(uint16(6)); if (!Wide(x.Name)) { Failure(mark, 6, Unsupported); } } else Skip(6, Excluded); }
    catch { Failure(mark, 6); }
    mark = body.GetPosition();
    try { body.Write(uint16(7)); Text(x.GhostName); }
    catch { Failure(mark, 7); }
  }

void Read_CGameCtnChallenge(CGameCtnChallenge@ x, const string &in path, uint depth) {
    if (Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(115, path, Limit); return; }
    objects++;
    if (x is null) { Section(115, path, Missing); return; }
    Section(115, path);
    uint64 mark;
    mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(uint(x.Id.Value)); }
    catch { Failure(mark, 1); }
    mark = body.GetPosition();
    try { body.Write(uint16(2)); Text(x.IdName); }
    catch { Failure(mark, 2); }
    mark = body.GetPosition();
    try { body.Write(uint16(3)); Text(x.EdChallengeId); }
    catch { Failure(mark, 3); }
    mark = body.GetPosition();
    try { body.Write(uint16(4)); if (!Wide(x.MapName)) { Failure(mark, 4, Unsupported); } }
    catch { Failure(mark, 4); }
    mark = body.GetPosition();
    try { body.Write(uint16(5)); Text(x.CollectionName); }
    catch { Failure(mark, 5); }
    mark = body.GetPosition();
    try { body.Write(uint16(6)); Text(x.DecorationName); }
    catch { Failure(mark, 6); }
    mark = body.GetPosition();
    try { body.Write(uint16(7)); if (!Wide(x.MapType)) { Failure(mark, 7, Unsupported); } }
    catch { Failure(mark, 7); }
    mark = body.GetPosition();
    try { body.Write(uint16(8)); if (!Wide(x.MapStyle)) { Failure(mark, 8, Unsupported); } }
    catch { Failure(mark, 8); }
    mark = body.GetPosition();
    try { body.Write(uint16(9)); body.Write(uint(x.TitleId.Value)); }
    catch { Failure(mark, 9); }
    mark = body.GetPosition();
    try { body.Write(uint16(10)); body.Write(uint(x.TMObjective_AuthorTime)); }
    catch { Failure(mark, 10); }
    mark = body.GetPosition();
    try { body.Write(uint16(11)); body.Write(uint(x.TMObjective_GoldTime)); }
    catch { Failure(mark, 11); }
    mark = body.GetPosition();
    try { body.Write(uint16(12)); body.Write(uint(x.TMObjective_SilverTime)); }
    catch { Failure(mark, 12); }
    mark = body.GetPosition();
    try { body.Write(uint16(13)); body.Write(uint(x.TMObjective_BronzeTime)); }
    catch { Failure(mark, 13); }
    mark = body.GetPosition();
    try { body.Write(uint16(14)); body.Write(uint(x.TMObjective_NbLaps)); }
    catch { Failure(mark, 14); }
    mark = body.GetPosition();
    try { body.Write(uint16(15)); body.Write(uint8(x.TMObjective_IsLapRace ? 1 : 0)); }
    catch { Failure(mark, 15); }
    mark = body.GetPosition();
    try { body.Write(uint16(16)); if (!Wide(x.ObjectiveTextAuthor)) { Failure(mark, 16, Unsupported); } }
    catch { Failure(mark, 16); }
    mark = body.GetPosition();
    try { body.Write(uint16(17)); if (!Wide(x.ObjectiveTextGold)) { Failure(mark, 17, Unsupported); } }
    catch { Failure(mark, 17); }
    mark = body.GetPosition();
    try { body.Write(uint16(18)); if (!Wide(x.ObjectiveTextSilver)) { Failure(mark, 18, Unsupported); } }
    catch { Failure(mark, 18); }
    mark = body.GetPosition();
    try { body.Write(uint16(19)); if (!Wide(x.ObjectiveTextBronze)) { Failure(mark, 19, Unsupported); } }
    catch { Failure(mark, 19); }
    mark = body.GetPosition();
    try { body.Write(uint16(20)); body.Write(uint(x.CopperPrice)); }
    catch { Failure(mark, 20); }
    mark = body.GetPosition();
    try { body.Write(uint16(21)); Vector(x.Size); }
    catch { Failure(mark, 21); }
    mark = body.GetPosition();
    try { body.Write(uint16(22)); if (!Wide(x.MapTypeOrLegacyMode)) { Failure(mark, 22, Unsupported); } }
    catch { Failure(mark, 22); }
    mark = body.GetPosition();
    try { body.Write(uint16(23)); body.Write(uint(x.VehicleName.Value)); }
    catch { Failure(mark, 23); }
    mark = body.GetPosition();
    try { body.Write(uint16(24)); body.Write(int(x.VehicleCollection)); }
    catch { Failure(mark, 24); }
    mark = body.GetPosition();
    try { body.Write(uint16(25)); body.Write(uint8(x.NeedUnlock ? 1 : 0)); }
    catch { Failure(mark, 25); }
    mark = body.GetPosition();
    try { body.Write(uint16(26)); body.Write(int(x.Kind)); }
    catch { Failure(mark, 26); }
    mark = body.GetPosition();
    try { body.Write(uint16(27)); body.Write(int(x.Difficulty)); }
    catch { Failure(mark, 27); }
    mark = body.GetPosition();
    try { body.Write(uint16(28)); Vector(x.MapCoordTarget); }
    catch { Failure(mark, 28); }
    mark = body.GetPosition();
    try { body.Write(uint16(29)); Vector(x.MapCoordOrigin); }
    catch { Failure(mark, 29); }
    mark = body.GetPosition();
    try { body.Write(uint16(30)); body.Write(uint(x.VertexCount)); }
    catch { Failure(mark, 30); }
    mark = body.GetPosition();
    try { body.Write(uint16(31)); body.Write(uint(x.DecoBaseHeightOffset)); }
    catch { Failure(mark, 31); }
    mark = body.GetPosition();
    try { body.Write(uint16(32)); body.Write(uint(x.TargetTime)); }
    catch { Failure(mark, 32); }
    try {
      Read_CGameCtnMediaClip(x.ClipIntro, path + ".ClipIntro", depth+1);
    } catch { Section(97, path + ".ClipIntro", Unreadable); }
    try {
      Read_CGameCtnMediaClip(x.ClipAmbiance, path + ".ClipAmbiance", depth+1);
    } catch { Section(97, path + ".ClipAmbiance", Unreadable); }
    try {
      Read_CGameCtnChallengeInfo(x.MapInfo, path + ".MapInfo", depth+1);
    } catch { Section(117, path + ".MapInfo", Unreadable); }
    try {
      if (((mapActive && mapOffset == 0) || path == "GetApp().Challenge")) {
      Read_CGameCtnChallengeParameters(x.ChallengeParameters, path + ".ChallengeParameters", depth+1);
    }
    } catch { Section(119, path + ".ChallengeParameters", Unreadable); }
    try {
      if (mapActive && mapOffset == 0) {
      Read_CGameCtnCollection(x.Collection, path + ".Collection", depth+1);
    }
    } catch { Section(125, path + ".Collection", Unreadable); }
    try {
      if (mapActive && mapOffset == 0) {
      Read_CGameCtnDecoration(x.Decoration, path + ".Decoration", depth+1);
    }
    } catch { Section(127, path + ".Decoration", Unreadable); }
    try {
      Read_CGameCtnMediaClipGroup(x.ClipGroupInGame, path + ".ClipGroupInGame", depth+1);
    } catch { Section(170, path + ".ClipGroupInGame", Unreadable); }
    try {
      Read_CGameCtnMediaClipGroup(x.ClipGroupEndRace, path + ".ClipGroupEndRace", depth+1);
    } catch { Section(170, path + ".ClipGroupEndRace", Unreadable); }
    try {
      if (mapActive && !setup) {
      uint n = x.Blocks.Length;
      if (n == 0) Section(131, path + ".Blocks", Empty);
      uint stop = mapOffset + MapChunk;
      if (n > stop) moreMap = true;
      for (uint i = mapOffset; i < n && i < stop && !Full(); i++) {
        if (objects >= MaxObjects) { Section(131, path + ".Blocks", Limit); break; }
        try {
          Read_CGameCtnBlock(x.Blocks[i], path + ".Blocks" + "[" + i + "]", depth+1);
        } catch { Section(131, path + ".Blocks" + "[" + i + "]", Unreadable); }
      }
    }
    } catch { Section(131, path + ".Blocks", Unreadable); }
    try {
      if (mapActive && !setup) {
      uint n = x.BakedBlocks.Length;
      if (n == 0) Section(131, path + ".BakedBlocks", Empty);
      uint stop = mapOffset + MapChunk;
      if (n > stop) moreMap = true;
      for (uint i = mapOffset; i < n && i < stop && !Full(); i++) {
        if (objects >= MaxObjects) { Section(131, path + ".BakedBlocks", Limit); break; }
        try {
          Read_CGameCtnBlock(x.BakedBlocks[i], path + ".BakedBlocks" + "[" + i + "]", depth+1);
        } catch { Section(131, path + ".BakedBlocks" + "[" + i + "]", Unreadable); }
      }
    }
    } catch { Section(131, path + ".BakedBlocks", Unreadable); }
    try {
      if (mapActive && !setup) {
      uint n = x.AnchoredObjects.Length;
      if (n == 0) Section(137, path + ".AnchoredObjects", Empty);
      uint stop = mapOffset + MapChunk;
      if (n > stop) moreMap = true;
      for (uint i = mapOffset; i < n && i < stop && !Full(); i++) {
        if (objects >= MaxObjects) { Section(137, path + ".AnchoredObjects", Limit); break; }
        try {
          Read_CGameCtnAnchoredObject(x.AnchoredObjects[i], path + ".AnchoredObjects" + "[" + i + "]", depth+1);
        } catch { Section(137, path + ".AnchoredObjects" + "[" + i + "]", Unreadable); }
      }
    }
    } catch { Section(137, path + ".AnchoredObjects", Unreadable); }
    try {
      if (mapActive && !setup) {
      uint n = x.TrafficElemDescs.Length;
      if (n == 0) Section(143, path + ".TrafficElemDescs", Empty);
      uint stop = mapOffset + MapChunk;
      if (n > stop) moreMap = true;
      for (uint i = mapOffset; i < n && i < stop && !Full(); i++) {
        if (objects >= MaxObjects) { Section(143, path + ".TrafficElemDescs", Limit); break; }
        try {
          Read_CGameCtnChallengeTrafficElemDesc(x.TrafficElemDescs[i], path + ".TrafficElemDescs" + "[" + i + "]", depth+1);
        } catch { Section(143, path + ".TrafficElemDescs" + "[" + i + "]", Unreadable); }
      }
    }
    } catch { Section(143, path + ".TrafficElemDescs", Unreadable); }
    try {
      if (mapActive && !setup) {
      uint n = x.CarMarksBuffer.Length;
      if (n == 0) Section(144, path + ".CarMarksBuffer", Empty);
      uint stop = mapOffset + MapChunk;
      if (n > stop) moreMap = true;
      for (uint i = mapOffset; i < n && i < stop && !Full(); i++) {
        if (objects >= MaxObjects) { Section(144, path + ".CarMarksBuffer", Limit); break; }
        try {
          Read_CSceneVehicleCarMarksSamples(x.CarMarksBuffer[i], path + ".CarMarksBuffer" + "[" + i + "]", depth+1);
        } catch { Section(144, path + ".CarMarksBuffer" + "[" + i + "]", Unreadable); }
      }
    }
    } catch { Section(144, path + ".CarMarksBuffer", Unreadable); }
  }

void Read_CGameCtnChallengeInfo(CGameCtnChallengeInfo@ x, const string &in path, uint depth) {
    if (Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(117, path, Limit); return; }
    objects++;
    if (x is null) { Section(117, path, Missing); return; }
    Section(117, path);
    uint64 mark;
    mark = body.GetPosition();
    try { body.Write(uint16(1)); Text(x.MapUid); }
    catch { Failure(mark, 1); }
    mark = body.GetPosition();
    try { body.Write(uint16(2)); if (!Wide(x.Name)) { Failure(mark, 2, Unsupported); } }
    catch { Failure(mark, 2); }
    mark = body.GetPosition();
    try { body.Write(uint16(3)); if (!Wide(x.NameForUi)) { Failure(mark, 3, Unsupported); } }
    catch { Failure(mark, 3); }
    mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(uint(x.CopperPrice)); }
    catch { Failure(mark, 4); }
    mark = body.GetPosition();
    try { body.Write(uint16(5)); Text(x.CollectionName); }
    catch { Failure(mark, 5); }
    mark = body.GetPosition();
    try { body.Write(uint16(6)); if (!Wide(x.MapType)) { Failure(mark, 6, Unsupported); } }
    catch { Failure(mark, 6); }
    mark = body.GetPosition();
    try { body.Write(uint16(7)); if (!Wide(x.MapStyle)) { Failure(mark, 7, Unsupported); } }
    catch { Failure(mark, 7); }
    mark = body.GetPosition();
    try { body.Write(uint16(8)); body.Write(uint8(x.IsPlayable ? 1 : 0)); }
    catch { Failure(mark, 8); }
    mark = body.GetPosition();
    try { body.Write(uint16(9)); body.Write(uint(x.TMObjective_AuthorTime)); }
    catch { Failure(mark, 9); }
    mark = body.GetPosition();
    try { body.Write(uint16(10)); body.Write(uint(x.TMObjective_GoldTime)); }
    catch { Failure(mark, 10); }
    mark = body.GetPosition();
    try { body.Write(uint16(11)); body.Write(uint(x.TMObjective_SilverTime)); }
    catch { Failure(mark, 11); }
    mark = body.GetPosition();
    try { body.Write(uint16(12)); body.Write(uint(x.TMObjective_BronzeTime)); }
    catch { Failure(mark, 12); }
    mark = body.GetPosition();
    try { body.Write(uint16(13)); body.Write(uint8(x.TMObjective_IsLapRace ? 1 : 0)); }
    catch { Failure(mark, 13); }
    mark = body.GetPosition();
    try { body.Write(uint16(14)); Vector(x.MapCoordOrigin); }
    catch { Failure(mark, 14); }
    mark = body.GetPosition();
    try { body.Write(uint16(15)); Vector(x.MapCoordTarget); }
    catch { Failure(mark, 15); }
    mark = body.GetPosition();
    try { body.Write(uint16(16)); body.Write(int(x.Kind)); }
    catch { Failure(mark, 16); }
    mark = body.GetPosition();
    try { body.Write(uint16(17)); body.Write(uint8(x.LapRace ? 1 : 0)); }
    catch { Failure(mark, 17); }
    mark = body.GetPosition();
    try { body.Write(uint16(18)); body.Write(uint8(x.Selected ? 1 : 0)); }
    catch { Failure(mark, 18); }
    mark = body.GetPosition();
    try { body.Write(uint16(19)); body.Write(uint8(x.Unlocked ? 1 : 0)); }
    catch { Failure(mark, 19); }
    mark = body.GetPosition();
    try { body.Write(uint16(20)); body.Write(uint8(x.CreatedWithEditorSimple ? 1 : 0)); }
    catch { Failure(mark, 20); }
    mark = body.GetPosition();
    try { body.Write(uint16(21)); body.Write(int(x.Medal)); }
    catch { Failure(mark, 21); }
    mark = body.GetPosition();
    try { body.Write(uint16(22)); body.Write(int(x.OfficialMedal)); }
    catch { Failure(mark, 22); }
    mark = body.GetPosition();
    try { body.Write(uint16(23)); body.Write(uint(x.BestTime)); }
    catch { Failure(mark, 23); }
    mark = body.GetPosition();
    try { body.Write(uint16(24)); body.Write(uint(x.OfficialBestRecord)); }
    catch { Failure(mark, 24); }
    mark = body.GetPosition();
    try { body.Write(uint16(25)); body.Write(uint(x.GoldTime)); }
    catch { Failure(mark, 25); }
    mark = body.GetPosition();
    try { body.Write(uint16(26)); body.Write(uint(x.OfficialSkillMedal)); }
    catch { Failure(mark, 26); }
    try {
      uint n = x.SoloScores.Length;
      if (n == 0) Section(114, path + ".SoloScores", Empty);
      uint stop = 512;
      if (n > stop) Section(114, path + ".SoloScores", Limit);
      for (uint i = 0; i < n && i < stop && !Full(); i++) {
        if (objects >= MaxObjects) { Section(114, path + ".SoloScores", Limit); break; }
        try {
          Read_CGameHighScore(x.SoloScores[i], path + ".SoloScores" + "[" + i + "]", depth+1);
        } catch { Section(114, path + ".SoloScores" + "[" + i + "]", Unreadable); }
      }
    } catch { Section(114, path + ".SoloScores", Unreadable); }
  }

void Read_CGameCtnChallengeParameters(CGameCtnChallengeParameters@ x, const string &in path, uint depth) {
    if (Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(119, path, Limit); return; }
    objects++;
    if (x is null) { Section(119, path, Missing); return; }
    Section(119, path);
    uint64 mark;
    mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(uint(x.AuthorScore)); }
    catch { Failure(mark, 1); }
    mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(uint(x.AuthorTime)); }
    catch { Failure(mark, 2); }
    mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(uint(x.GoldTime)); }
    catch { Failure(mark, 3); }
    mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(uint(x.SilverTime)); }
    catch { Failure(mark, 4); }
    mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(uint(x.BronzeTime)); }
    catch { Failure(mark, 5); }
    mark = body.GetPosition();
    try { body.Write(uint16(6)); if (!Wide(x.MapType)) { Failure(mark, 6, Unsupported); } }
    catch { Failure(mark, 6); }
    mark = body.GetPosition();
    try { body.Write(uint16(7)); if (!Wide(x.MapStyle)) { Failure(mark, 7, Unsupported); } }
    catch { Failure(mark, 7); }
    mark = body.GetPosition();
    try { body.Write(uint16(8)); if (!Wide(x.Type)) { Failure(mark, 8, Unsupported); } }
    catch { Failure(mark, 8); }
    mark = body.GetPosition();
    try { body.Write(uint16(9)); if (!Wide(x.Style)) { Failure(mark, 9, Unsupported); } }
    catch { Failure(mark, 9); }
    mark = body.GetPosition();
    try { body.Write(uint16(10)); body.Write(uint8(x.IsValidatedForScriptModes ? 1 : 0)); }
    catch { Failure(mark, 10); }
    try {
      Read_CGameCtnGhost(x.RaceValidateGhost, path + ".RaceValidateGhost", depth+1);
    } catch { Section(110, path + ".RaceValidateGhost", Unreadable); }
  }

void Read_CGameCtnCampaign(CGameCtnCampaign@ x, const string &in path, uint depth) {
    if (Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(121, path, Limit); return; }
    objects++;
    if (x is null) { Section(121, path, Missing); return; }
    Section(121, path);
    uint64 mark;
    mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(uint(x.CollectionId.Value)); }
    catch { Failure(mark, 1); }
    mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(uint(x.IconId.Value)); }
    catch { Failure(mark, 2); }
    mark = body.GetPosition();
    try { body.Write(uint16(3)); if (!Wide(x.Name)) { Failure(mark, 3, Unsupported); } }
    catch { Failure(mark, 3); }
    mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(int(x.Type)); }
    catch { Failure(mark, 4); }
    mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(uint(x.Index)); }
    catch { Failure(mark, 5); }
    mark = body.GetPosition();
    try { body.Write(uint16(6)); body.Write(int(x.UnlockType)); }
    catch { Failure(mark, 6); }
    mark = body.GetPosition();
    try { body.Write(uint16(7)); body.Write(int(x.RequiredPlayersCount)); }
    catch { Failure(mark, 7); }
    mark = body.GetPosition();
    try { body.Write(uint16(8)); body.Write(uint8(x.IsInternal ? 1 : 0)); }
    catch { Failure(mark, 8); }
    mark = body.GetPosition();
    try { body.Write(uint16(9)); if (!Wide(x.UnlockedByCampaign)) { Failure(mark, 9, Unsupported); } }
    catch { Failure(mark, 9); }
    mark = body.GetPosition();
    try { body.Write(uint16(10)); body.Write(uint(x.NbMedals)); }
    catch { Failure(mark, 10); }
    mark = body.GetPosition();
    try { body.Write(uint16(11)); body.Write(uint(x.NbBronzeMedals)); }
    catch { Failure(mark, 11); }
    mark = body.GetPosition();
    try { body.Write(uint16(12)); body.Write(uint(x.NbSilverMedals)); }
    catch { Failure(mark, 12); }
    mark = body.GetPosition();
    try { body.Write(uint16(13)); body.Write(uint(x.NbGoldMedals)); }
    catch { Failure(mark, 13); }
    mark = body.GetPosition();
    try { body.Write(uint16(14)); body.Write(uint(x.NbAuthorMedals)); }
    catch { Failure(mark, 14); }
    mark = body.GetPosition();
    try { body.Write(uint16(15)); body.Write(int(x.Medal)); }
    catch { Failure(mark, 15); }
    mark = body.GetPosition();
    try { body.Write(uint16(16)); if (!Wide(x.ModeScriptName)) { Failure(mark, 16, Unsupported); } }
    catch { Failure(mark, 16); }
    try {
      if (mapActive && !setup) {
      uint n = x.ChallengeGroups.Length;
      if (n == 0) Section(123, path + ".ChallengeGroups", Empty);
      uint stop = mapOffset + MapChunk;
      if (n > stop) moreMap = true;
      for (uint i = mapOffset; i < n && i < stop && !Full(); i++) {
        if (objects >= MaxObjects) { Section(123, path + ".ChallengeGroups", Limit); break; }
        try {
          Read_CGameCtnChallengeGroup(x.ChallengeGroups[i], path + ".ChallengeGroups" + "[" + i + "]", depth+1);
        } catch { Section(123, path + ".ChallengeGroups" + "[" + i + "]", Unreadable); }
      }
    }
    } catch { Section(123, path + ".ChallengeGroups", Unreadable); }
  }

void Read_CGameCtnChallengeGroup(CGameCtnChallengeGroup@ x, const string &in path, uint depth) {
    if (Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(123, path, Limit); return; }
    objects++;
    if (x is null) { Section(123, path, Missing); return; }
    Section(123, path);
    uint64 mark;
    mark = body.GetPosition();
    try { body.Write(uint16(1)); if (!Wide(x.Name)) { Failure(mark, 1, Unsupported); } }
    catch { Failure(mark, 1); }
    mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(int(x.Medal)); }
    catch { Failure(mark, 2); }
    mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(uint8(x.Unlocked ? 1 : 0)); }
    catch { Failure(mark, 3); }
  }

void Read_CGameCtnCollection(CGameCtnCollection@ x, const string &in path, uint depth) {
    if (Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(125, path, Limit); return; }
    objects++;
    if (x is null) { Section(125, path, Missing); return; }
    Section(125, path);
    uint64 mark;
    mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(int(x.CollectionId)); }
    catch { Failure(mark, 1); }
    mark = body.GetPosition();
    try { body.Write(uint16(2)); if (!Wide(x.DisplayName)) { Failure(mark, 2, Unsupported); } }
    catch { Failure(mark, 2); }
    mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(float(x.SquareSize)); }
    catch { Failure(mark, 3); }
    mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(float(x.SquareHeight)); }
    catch { Failure(mark, 4); }
    mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(float(x.BoardSquareHeight)); }
    catch { Failure(mark, 5); }
    mark = body.GetPosition();
    try { body.Write(uint16(6)); body.Write(float(x.BoardSquareBorder)); }
    catch { Failure(mark, 6); }
    mark = body.GetPosition();
    try { body.Write(uint16(7)); body.Write(float(x.TerrainHeightOffset)); }
    catch { Failure(mark, 7); }
    mark = body.GetPosition();
    try { body.Write(uint16(8)); body.Write(uint8(x.IsWaterMultiHeight ? 1 : 0)); }
    catch { Failure(mark, 8); }
    mark = body.GetPosition();
    try { body.Write(uint16(9)); body.Write(float(x.CameraMinHeight)); }
    catch { Failure(mark, 9); }
    mark = body.GetPosition();
    try { body.Write(uint16(10)); body.Write(uint(x.VehicleName.Value)); }
    catch { Failure(mark, 10); }
    mark = body.GetPosition();
    try { body.Write(uint16(11)); body.Write(int(x.VehicleCollection)); }
    catch { Failure(mark, 11); }
    mark = body.GetPosition();
    try { body.Write(uint16(12)); body.Write(uint(x.Water0_Id.Value)); }
    catch { Failure(mark, 12); }
    mark = body.GetPosition();
    try { body.Write(uint16(13)); body.Write(float(x.Water0_OffsetTop)); }
    catch { Failure(mark, 13); }
    mark = body.GetPosition();
    try { body.Write(uint16(14)); body.Write(float(x.Water0_OffsetBottom)); }
    catch { Failure(mark, 14); }
    mark = body.GetPosition();
    try { body.Write(uint16(15)); body.Write(uint(x.Water1_Id.Value)); }
    catch { Failure(mark, 15); }
    mark = body.GetPosition();
    try { body.Write(uint16(16)); body.Write(float(x.Water1_OffsetTop)); }
    catch { Failure(mark, 16); }
    mark = body.GetPosition();
    try { body.Write(uint16(17)); body.Write(float(x.Water1_OffsetBottom)); }
    catch { Failure(mark, 17); }
    mark = body.GetPosition();
    try { body.Write(uint16(18)); body.Write(float(x.WaterTop)); }
    catch { Failure(mark, 18); }
    mark = body.GetPosition();
    try { body.Write(uint16(19)); Vector(x.MapRectMin); }
    catch { Failure(mark, 19); }
    mark = body.GetPosition();
    try { body.Write(uint16(20)); Vector(x.MapRectMax); }
    catch { Failure(mark, 20); }
  }

void Read_CGameCtnDecoration(CGameCtnDecoration@ x, const string &in path, uint depth) {
    if (Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(127, path, Limit); return; }
    objects++;
    if (x is null) { Section(127, path, Missing); return; }
    Section(127, path);
    uint64 mark;
    mark = body.GetPosition();
    try { body.Write(uint16(1)); Text(x.IdName); }
    catch { Failure(mark, 1); }
    mark = body.GetPosition();
    try { body.Write(uint16(2)); if (!Wide(x.Name)) { Failure(mark, 2, Unsupported); } }
    catch { Failure(mark, 2); }
    mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(uint8(x.IsWaterOutsidePlayField ? 1 : 0)); }
    catch { Failure(mark, 3); }
    mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(uint(x.DecorationZoneFrontierId.Value)); }
    catch { Failure(mark, 4); }
    mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(int(x.CollectionId)); }
    catch { Failure(mark, 5); }
    try {
      if (mapActive && mapOffset == 0) {
      Read_CGameCtnDecorationMood(x.DecoMood, path + ".DecoMood", depth+1);
    }
    } catch { Section(129, path + ".DecoMood", Unreadable); }
  }

void Read_CGameCtnDecorationMood(CGameCtnDecorationMood@ x, const string &in path, uint depth) {
    if (Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(129, path, Limit); return; }
    objects++;
    if (x is null) { Section(129, path, Missing); return; }
    Section(129, path);
    uint64 mark;
    mark = body.GetPosition();
    try { body.Write(uint16(1)); Text(x.IdName); }
    catch { Failure(mark, 1); }
    mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(float(x.Latitude)); }
    catch { Failure(mark, 2); }
    mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(float(x.Longitude)); }
    catch { Failure(mark, 3); }
    mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(float(x.DeltaGMT)); }
    catch { Failure(mark, 4); }
    mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(float(x.SunMoonIntensity)); }
    catch { Failure(mark, 5); }
    mark = body.GetPosition();
    try { body.Write(uint16(6)); Text(x.TimeSunRise); }
    catch { Failure(mark, 6); }
    mark = body.GetPosition();
    try { body.Write(uint16(7)); Text(x.TimeSunFall); }
    catch { Failure(mark, 7); }
    mark = body.GetPosition();
    try { body.Write(uint16(8)); body.Write(uint8(x.EnableStars ? 1 : 0)); }
    catch { Failure(mark, 8); }
  }

void Read_CGameCtnBlock(CGameCtnBlock@ x, const string &in path, uint depth) {
    if (Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(131, path, Limit); return; }
    objects++;
    if (x is null) { Section(131, path, Missing); return; }
    Section(131, path);
    uint64 mark;
    mark = body.GetPosition();
    try { body.Write(uint16(1)); Text(x.IdName); }
    catch { Failure(mark, 1); }
    mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(uint(x.DescId.Value)); }
    catch { Failure(mark, 2); }
    mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(int(x.CollectionId)); }
    catch { Failure(mark, 3); }
    mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(uint(x.CoordX)); }
    catch { Failure(mark, 4); }
    mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(uint(x.CoordY)); }
    catch { Failure(mark, 5); }
    mark = body.GetPosition();
    try { body.Write(uint16(6)); body.Write(uint(x.CoordZ)); }
    catch { Failure(mark, 6); }
    mark = body.GetPosition();
    try { body.Write(uint16(7)); Vector(x.Coord); }
    catch { Failure(mark, 7); }
    mark = body.GetPosition();
    try { body.Write(uint16(8)); body.Write(int(x.Dir)); }
    catch { Failure(mark, 8); }
    mark = body.GetPosition();
    try { body.Write(uint16(9)); body.Write(int(x.Direction)); }
    catch { Failure(mark, 9); }
    mark = body.GetPosition();
    try { body.Write(uint16(10)); body.Write(uint(x.MobilIndex)); }
    catch { Failure(mark, 10); }
    mark = body.GetPosition();
    try { body.Write(uint16(11)); body.Write(uint8(x.CanHaveAnchor ? 1 : 0)); }
    catch { Failure(mark, 11); }
    mark = body.GetPosition();
    try { body.Write(uint16(12)); body.Write(uint(x.BlockScriptId)); }
    catch { Failure(mark, 12); }
    try {
      Read_CGameCtnBlockInfo(x.BlockInfo, path + ".BlockInfo", depth+1);
    } catch { Section(133, path + ".BlockInfo", Unreadable); }
    try {
      Read_CGameCtnBlockInfo(x.BlockModel, path + ".BlockModel", depth+1);
    } catch { Section(133, path + ".BlockModel", Unreadable); }
    try {
      uint n = x.BlockUnits.Length;
      if (n == 0) Section(135, path + ".BlockUnits", Empty);
      uint stop = 512;
      if (n > stop) Section(135, path + ".BlockUnits", Limit);
      for (uint i = 0; i < n && i < stop && !Full(); i++) {
        if (objects >= MaxObjects) { Section(135, path + ".BlockUnits", Limit); break; }
        try {
          Read_CGameCtnBlockUnit(x.BlockUnits[i], path + ".BlockUnits" + "[" + i + "]", depth+1);
        } catch { Section(135, path + ".BlockUnits" + "[" + i + "]", Unreadable); }
      }
    } catch { Section(135, path + ".BlockUnits", Unreadable); }
    try {
      uint n = x.BlockUnitsE.Length;
      if (n == 0) Section(135, path + ".BlockUnitsE", Empty);
      uint stop = 512;
      if (n > stop) Section(135, path + ".BlockUnitsE", Limit);
      for (uint i = 0; i < n && i < stop && !Full(); i++) {
        if (objects >= MaxObjects) { Section(135, path + ".BlockUnitsE", Limit); break; }
        try {
          Read_CGameCtnBlockUnit(x.BlockUnitsE[i], path + ".BlockUnitsE" + "[" + i + "]", depth+1);
        } catch { Section(135, path + ".BlockUnitsE" + "[" + i + "]", Unreadable); }
      }
    } catch { Section(135, path + ".BlockUnitsE", Unreadable); }
    try {
      Read_CGameWaypointSpecialProperty(x.WaypointSpecialProperty, path + ".WaypointSpecialProperty", depth+1);
    } catch { Section(141, path + ".WaypointSpecialProperty", Unreadable); }
  }

void Read_CGameCtnBlockInfo(CGameCtnBlockInfo@ x, const string &in path, uint depth) {
    if (Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(133, path, Limit); return; }
    objects++;
    if (x is null) { Section(133, path, Missing); return; }
    Section(133, path);
    uint64 mark;
    mark = body.GetPosition();
    try { body.Write(uint16(1)); Text(x.IdName); }
    catch { Failure(mark, 1); }
    mark = body.GetPosition();
    try { body.Write(uint16(2)); if (!Wide(x.NameE)) { Failure(mark, 2, Unsupported); } }
    catch { Failure(mark, 2); }
    mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(int(x.EdWaypointType)); }
    catch { Failure(mark, 3); }
    mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(int(x.BaseType)); }
    catch { Failure(mark, 4); }
    mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(int(x.Dir)); }
    catch { Failure(mark, 5); }
    mark = body.GetPosition();
    try { body.Write(uint16(6)); body.Write(uint8(x.EdNoRespawn ? 1 : 0)); }
    catch { Failure(mark, 6); }
    mark = body.GetPosition();
    try { body.Write(uint16(7)); body.Write(uint8(x.IsRoad ? 1 : 0)); }
    catch { Failure(mark, 7); }
    mark = body.GetPosition();
    try { body.Write(uint16(8)); body.Write(uint8(x.IsTerrain ? 1 : 0)); }
    catch { Failure(mark, 8); }
    mark = body.GetPosition();
    try { body.Write(uint16(9)); body.Write(uint8(x.IsPodium ? 1 : 0)); }
    catch { Failure(mark, 9); }
    mark = body.GetPosition();
    try { body.Write(uint16(10)); body.Write(int(x.WaypointType)); }
    catch { Failure(mark, 10); }
    mark = body.GetPosition();
    try { body.Write(uint16(11)); body.Write(int(x.WayPointType)); }
    catch { Failure(mark, 11); }
    mark = body.GetPosition();
    try { body.Write(uint16(12)); body.Write(uint8(x.NoRespawn ? 1 : 0)); }
    catch { Failure(mark, 12); }
    mark = body.GetPosition();
    try { body.Write(uint16(13)); body.Write(uint8(x.IsPillar ? 1 : 0)); }
    catch { Failure(mark, 13); }
    mark = body.GetPosition();
    try { body.Write(uint16(14)); body.Write(uint(x.SymmetricalBlockInfoId.Value)); }
    catch { Failure(mark, 14); }
    mark = body.GetPosition();
    try { body.Write(uint16(15)); body.Write(int(x.CollectionId)); }
    catch { Failure(mark, 15); }
    mark = body.GetPosition();
    try { body.Write(uint16(16)); body.Write(uint8(x.SpawnUnderground ? 1 : 0)); }
    catch { Failure(mark, 16); }
    try {
      Read_CGameWaypointSpecialProperty(x.WaypointSpecialProperty, path + ".WaypointSpecialProperty", depth+1);
    } catch { Section(141, path + ".WaypointSpecialProperty", Unreadable); }
  }

void Read_CGameCtnBlockUnit(CGameCtnBlockUnit@ x, const string &in path, uint depth) {
    if (Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(135, path, Limit); return; }
    objects++;
    if (x is null) { Section(135, path, Missing); return; }
    Section(135, path);
    uint64 mark;
    mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(uint(x.PlacePylons)); }
    catch { Failure(mark, 1); }
    mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(uint(x.AcceptPylons)); }
    catch { Failure(mark, 2); }
    mark = body.GetPosition();
    try { body.Write(uint16(3)); Vector(x.Offset); }
    catch { Failure(mark, 3); }
  }

void Read_CGameCtnAnchoredObject(CGameCtnAnchoredObject@ x, const string &in path, uint depth) {
    if (Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(137, path, Limit); return; }
    objects++;
    if (x is null) { Section(137, path, Missing); return; }
    Section(137, path);
    uint64 mark;
    mark = body.GetPosition();
    try { body.Write(uint16(1)); Vector(x.BlockUnitCoord); }
    catch { Failure(mark, 1); }
    mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(uint(x.AnchorTreeId.Value)); }
    catch { Failure(mark, 2); }
    mark = body.GetPosition();
    try { body.Write(uint16(3)); Vector(x.AbsolutePosition); }
    catch { Failure(mark, 3); }
    mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(float(x.Yaw)); }
    catch { Failure(mark, 4); }
    mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(float(x.Pitch)); }
    catch { Failure(mark, 5); }
    mark = body.GetPosition();
    try { body.Write(uint16(6)); body.Write(float(x.Roll)); }
    catch { Failure(mark, 6); }
    mark = body.GetPosition();
    try { body.Write(uint16(7)); body.Write(uint8(x.IsFlying ? 1 : 0)); }
    catch { Failure(mark, 7); }
    mark = body.GetPosition();
    try { body.Write(uint16(8)); body.Write(float(x.Scale)); }
    catch { Failure(mark, 8); }
    mark = body.GetPosition();
    try { body.Write(uint16(9)); body.Write(uint8(x.IsLocationInitialised ? 1 : 0)); }
    catch { Failure(mark, 9); }
    mark = body.GetPosition();
    try { body.Write(uint16(10)); Vector(x.BlockLocation); }
    catch { Failure(mark, 10); }
    mark = body.GetPosition();
    try { body.Write(uint16(11)); Vector(x.LocationInBlock); }
    catch { Failure(mark, 11); }
    try {
      Read_CGameItemModel(x.ItemModel, path + ".ItemModel", depth+1);
    } catch { Section(139, path + ".ItemModel", Unreadable); }
    try {
      Read_CGameWaypointSpecialProperty(x.WaypointSpecialProperty, path + ".WaypointSpecialProperty", depth+1);
    } catch { Section(141, path + ".WaypointSpecialProperty", Unreadable); }
  }

void Read_CGameItemModel(CGameItemModel@ x, const string &in path, uint depth) {
    if (Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(139, path, Limit); return; }
    objects++;
    if (x is null) { Section(139, path, Missing); return; }
    Section(139, path);
    uint64 mark;
    mark = body.GetPosition();
    try { body.Write(uint16(1)); Text(x.IdName); }
    catch { Failure(mark, 1); }
    mark = body.GetPosition();
    try { body.Write(uint16(2)); if (!Wide(x.NameE)) { Failure(mark, 2, Unsupported); } }
    catch { Failure(mark, 2); }
    mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(int(x.ItemTypeE)); }
    catch { Failure(mark, 3); }
    mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(int(x.CollectionId)); }
    catch { Failure(mark, 4); }
    mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(uint8(x.HasPath ? 1 : 0)); }
    catch { Failure(mark, 5); }
    mark = body.GetPosition();
    try { body.Write(uint16(6)); body.Write(uint8(x.CanFly ? 1 : 0)); }
    catch { Failure(mark, 6); }
    mark = body.GetPosition();
    try { body.Write(uint16(7)); body.Write(int(x.DefaultCam)); }
    catch { Failure(mark, 7); }
    mark = body.GetPosition();
    try { body.Write(uint16(8)); body.Write(int(x.WaypointType)); }
    catch { Failure(mark, 8); }
    mark = body.GetPosition();
    try { body.Write(uint16(9)); Vector(x.GroundPoint); }
    catch { Failure(mark, 9); }
    mark = body.GetPosition();
    try { body.Write(uint16(10)); body.Write(int(x.ItemType)); }
    catch { Failure(mark, 10); }
    mark = body.GetPosition();
    try { body.Write(uint16(11)); body.Write(uint(x.Occupation)); }
    catch { Failure(mark, 11); }
  }

void Read_CGameWaypointSpecialProperty(CGameWaypointSpecialProperty@ x, const string &in path, uint depth) {
    if (Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(141, path, Limit); return; }
    objects++;
    if (x is null) { Section(141, path, Missing); return; }
    Section(141, path);
    uint64 mark;
    mark = body.GetPosition();
    try { body.Write(uint16(1)); Text(x.Tag); }
    catch { Failure(mark, 1); }
    mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(uint(x.Order)); }
    catch { Failure(mark, 2); }
  }

void Read_CGameCtnChallengeTrafficElemDesc(CGameCtnChallengeTrafficElemDesc@ x, const string &in path, uint depth) {
    if (Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(143, path, Limit); return; }
    objects++;
    if (x is null) { Section(143, path, Missing); return; }
    Section(143, path);
    uint64 mark;
    mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(uint(x.ElemId.Value)); }
    catch { Failure(mark, 1); }
    mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(uint(x.PathId.Value)); }
    catch { Failure(mark, 2); }
    mark = body.GetPosition();
    try { body.Write(uint16(3)); Text(x.Name); }
    catch { Failure(mark, 3); }
    mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(uint(x.Faction)); }
    catch { Failure(mark, 4); }
    mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(uint(x.TimeOffset)); }
    catch { Failure(mark, 5); }
    mark = body.GetPosition();
    try { body.Write(uint16(6)); body.Write(uint(x.TrafficObjectId.Value)); }
    catch { Failure(mark, 6); }
    mark = body.GetPosition();
    try { body.Write(uint16(7)); body.Write(uint(x.TrafficObjectCollection.Value)); }
    catch { Failure(mark, 7); }
  }

void Read_CSceneVehicleCarMarksSamples(CSceneVehicleCarMarksSamples@ x, const string &in path, uint depth) {
    if (Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(144, path, Limit); return; }
    objects++;
    if (x is null) { Section(144, path, Missing); return; }
    Section(144, path);
    uint64 mark;
    mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(uint(x.ByteSize)); }
    catch { Failure(mark, 1); }
    mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(uint8(x.Disabled ? 1 : 0)); }
    catch { Failure(mark, 2); }
    mark = body.GetPosition();
    try { body.Write(uint16(3)); uint count = x.Stops.Length;
      if (count > MaxItems) { Failure(mark, 3, Limit); }
      else {
        body.Write(count);
        for (uint j = 0; j < count && !Full(); j++) {
          body.Write(uint(x.Stops[j]));
        }
      } }
    catch { Failure(mark, 3); }
  }

void Read_CGamePlayer(CGamePlayer@ x, const string &in path, uint depth) {
    if (Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(162, path, Limit); return; }
    objects++;
    if (x is null) { Section(162, path, Missing); return; }
    try {
      Read_CGamePlayerInfo(x.User, path + ".User", depth+1);
    } catch { Section(26, path + ".User", Unreadable); }
  }

void Read_CGameCtnPlayground(CGameCtnPlayground@ x, const string &in path, uint depth) {
    if (Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(164, path, Limit); return; }
    objects++;
    if (x is null) { Section(164, path, Missing); return; }
    try {
      Read_CGameCtnGhost(x.PlayerRecordedGhost, path + ".PlayerRecordedGhost", depth+1);
    } catch { Section(110, path + ".PlayerRecordedGhost", Unreadable); }
    try {
      Read_CGameCtnGhost(x.PlayerBestGhost, path + ".PlayerBestGhost", depth+1);
    } catch { Section(110, path + ".PlayerBestGhost", Unreadable); }
  }

void Read_CGamePlaygroundInterface(CGamePlaygroundInterface@ x, const string &in path, uint depth) {
    if (Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(166, path, Limit); return; }
    objects++;
    if (x is null) { Section(166, path, Missing); return; }
    try {
      Read_CGameManialinkScriptHandler(x.ManialinkScriptHandlerBasic, path + ".ManialinkScriptHandlerBasic", depth+1);
    } catch { Section(42, path + ".ManialinkScriptHandlerBasic", Unreadable); }
    try {
      Read_CGameHud3d(x.Hud3d, path + ".Hud3d", depth+1);
    } catch { Section(77, path + ".Hud3d", Unreadable); }
    try {
      Read_CGameScriptHandlerPlaygroundInterface(x.ManialinkScriptHandler, path + ".ManialinkScriptHandler", depth+1);
    } catch { Section(81, path + ".ManialinkScriptHandler", Unreadable); }
    try {
      Read_CGameCtnChallenge(x.Challenge, path + ".Challenge", depth+1);
    } catch { Section(115, path + ".Challenge", Unreadable); }
    try {
      Read_CGamePodium(x.Podium, path + ".Podium", depth+1);
    } catch { Section(172, path + ".Podium", Unreadable); }
    try {
      if (results) {
      {
    auto candidate = cast<CControlContainer>(x.ManialinkPage);
    if (candidate !is null) Read_CControlContainer(candidate, path + ".ManialinkPage", depth+1);
    else Section(168, path + ".ManialinkPage", x.ManialinkPage is null ? Missing : WrongClass);
  }
    }
    } catch { Section(168, path + ".ManialinkPage", Unreadable); }
    try {
      Read_CControlContainer(x.InterfaceRoot, path + ".InterfaceRoot", depth+1);
    } catch { Section(168, path + ".InterfaceRoot", Unreadable); }
  }

void Read_CControlContainer(CControlContainer@ x, const string &in path, uint depth) {
    if (Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(168, path, Limit); return; }
    objects++;
    if (x is null) { Section(168, path, Missing); return; }
    if (!x.IsVisible) return;
    try {
      uint n = x.Childs.Length;
      if (n == 0) Section(105, path + ".Childs", Empty);
      uint stop = 128;
      if (n > stop) Section(105, path + ".Childs", Limit);
      for (uint i = 0; i < n && i < stop && !Full(); i++) {
        if (objects >= MaxObjects) { Section(105, path + ".Childs", Limit); break; }
        try {
          if (x.Childs[i] is null || !x.Childs[i].IsVisible) continue;
          {
    auto candidate = cast<CGamePlaygroundControlScores>(x.Childs[i]);
    if (candidate !is null) Read_CGamePlaygroundControlScores(candidate, path + ".Childs" + "[" + i + "]", depth+1);
  }
{
    auto candidate = cast<CTrackManiaControlPlayerInfoCard>(x.Childs[i]);
    if (candidate !is null) Read_CTrackManiaControlPlayerInfoCard(candidate, path + ".Childs" + "[" + i + "]", depth+1);
  }
{
    auto candidate = cast<CTrackManiaControlRaceScoreCard>(x.Childs[i]);
    if (candidate !is null) Read_CTrackManiaControlRaceScoreCard(candidate, path + ".Childs" + "[" + i + "]", depth+1);
  }
{
    auto candidate = cast<CControlContainer>(x.Childs[i]);
    if (candidate !is null) Read_CControlContainer(candidate, path + ".Childs" + "[" + i + "]", depth+1);
  }
if (results) {
    auto candidate = cast<CControlEntry>(x.Childs[i]);
    if (candidate !is null) Read_CControlEntry(candidate, path + ".Childs" + "[" + i + "]", depth+1);
  }
if (results) {
    auto candidate = cast<CControlLabel>(x.Childs[i]);
    if (candidate !is null) Read_CControlLabel(candidate, path + ".Childs" + "[" + i + "]", depth+1);
  }
        } catch { Section(105, path + ".Childs" + "[" + i + "]", Unreadable); }
      }
    } catch { Section(105, path + ".Childs", Unreadable); }
  }

void Read_CGameCtnMediaClipGroup(CGameCtnMediaClipGroup@ x, const string &in path, uint depth) {
    if (Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(170, path, Limit); return; }
    objects++;
    if (x is null) { Section(170, path, Missing); return; }
    try {
      uint n = x.Clips.Length;
      if (n == 0) Section(97, path + ".Clips", Empty);
      uint stop = 512;
      if (n > stop) Section(97, path + ".Clips", Limit);
      for (uint i = 0; i < n && i < stop && !Full(); i++) {
        if (objects >= MaxObjects) { Section(97, path + ".Clips", Limit); break; }
        try {
          Read_CGameCtnMediaClip(x.Clips[i], path + ".Clips" + "[" + i + "]", depth+1);
        } catch { Section(97, path + ".Clips" + "[" + i + "]", Unreadable); }
      }
    } catch { Section(97, path + ".Clips", Unreadable); }
  }

void Read_CGamePodium(CGamePodium@ x, const string &in path, uint depth) {
    if (Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(172, path, Limit); return; }
    objects++;
    if (x is null) { Section(172, path, Missing); return; }
    try {
      Read_CSceneCamera(x.PodiumCamera, path + ".PodiumCamera", depth+1);
    } catch { Section(93, path + ".PodiumCamera", Unreadable); }
  }

void Read_CGameManialinkLabel(CGameManialinkLabel@ x, const string &in path, uint depth) {
    if (Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(178, path, Limit); return; }
    objects++;
    if (x is null) { Section(178, path, Missing); return; }
    if (!results || !x.Visible || !Initials(x.Value, true)) return;
    Section(178, path);
    uint64 mark;
    mark = body.GetPosition();
    try { body.Write(uint16(1)); Text(x.ControlId); }
    catch { Failure(mark, 1); }
    mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(uint8(x.Visible ? 1 : 0)); }
    catch { Failure(mark, 2); }
    mark = body.GetPosition();
    try { body.Write(uint16(3)); if (!Wide(x.Value)) { Failure(mark, 3, Unsupported); } }
    catch { Failure(mark, 3); }
    mark = body.GetPosition();
    try { body.Write(uint16(4)); Vector(x.AbsolutePosition_V3); }
    catch { Failure(mark, 4); }
  }

void Read_CControlLabel(CControlLabel@ x, const string &in path, uint depth) {
    if (Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(179, path, Limit); return; }
    objects++;
    if (x is null) { Section(179, path, Missing); return; }
    if (!results || !x.IsVisible || !Initials(x.Label, true)) return;
    Section(179, path);
    uint64 mark;
    mark = body.GetPosition();
    try { body.Write(uint16(1)); Text(x.IdName); }
    catch { Failure(mark, 1); }
    mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(uint8(x.IsVisible ? 1 : 0)); }
    catch { Failure(mark, 2); }
    mark = body.GetPosition();
    try { body.Write(uint16(3)); if (!Wide(x.Label)) { Failure(mark, 3, Unsupported); } }
    catch { Failure(mark, 3); }
  }

void Read_CGameCtnMediaTrack(CGameCtnMediaTrack@ x, const string &in path, uint depth) {
    if (Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(180, path, Limit); return; }
    objects++;
    if (x is null) { Section(180, path, Missing); return; }
    try {
      uint n = x.Blocks.Length;
      if (n == 0) Section(181, path + ".Blocks", Empty);
      uint stop = 512;
      if (n > stop) Section(181, path + ".Blocks", Limit);
      for (uint i = 0; i < n && i < stop && !Full(); i++) {
        if (objects >= MaxObjects) { Section(181, path + ".Blocks", Limit); break; }
        try {
          {
    auto candidate = cast<CGameCtnMediaBlockGhost>(x.Blocks[i]);
    if (candidate !is null) Read_CGameCtnMediaBlockGhost(candidate, path + ".Blocks" + "[" + i + "]", depth+1);
  }
        } catch { Section(181, path + ".Blocks" + "[" + i + "]", Unreadable); }
      }
    } catch { Section(181, path + ".Blocks", Unreadable); }
  }

void Read_CGameCtnMediaBlockGhost(CGameCtnMediaBlockGhost@ x, const string &in path, uint depth) {
    if (Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(181, path, Limit); return; }
    objects++;
    if (x is null) { Section(181, path, Missing); return; }
    Section(181, path);
    uint64 mark;
    mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(float(x.Start)); }
    catch { Failure(mark, 1); }
    mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(float(x.End)); }
    catch { Failure(mark, 2); }
    mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(float(x.StartOffset)); }
    catch { Failure(mark, 3); }
    mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(uint8(x.IsActive ? 1 : 0)); }
    catch { Failure(mark, 4); }
    mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(uint8(x.IsInstalled ? 1 : 0)); }
    catch { Failure(mark, 5); }
    try {
      Read_CGameCtnGhost(x.GhostModel, path + ".GhostModel", depth+1);
    } catch { Section(110, path + ".GhostModel", Unreadable); }
  }

void Read_CTrackManiaRace1PGhosts(CTrackManiaRace1PGhosts@ x, const string &in path, uint depth) {
    if (Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(182, path, Limit); return; }
    objects++;
    if (x is null) { Section(182, path, Missing); return; }
    try {
      uint n = x.MedalGhosts.Length;
      if (n == 0) Section(110, path + ".MedalGhosts", Empty);
      uint stop = 512;
      if (n > stop) Section(110, path + ".MedalGhosts", Limit);
      for (uint i = 0; i < n && i < stop && !Full(); i++) {
        if (objects >= MaxObjects) { Section(110, path + ".MedalGhosts", Limit); break; }
        try {
          Read_CGameCtnGhost(x.MedalGhosts[i], path + ".MedalGhosts" + "[" + i + "]", depth+1);
        } catch { Section(110, path + ".MedalGhosts" + "[" + i + "]", Unreadable); }
      }
    } catch { Section(110, path + ".MedalGhosts", Unreadable); }
    try {
      uint n = x.ChallengeGhostInfos.Length;
      if (n == 0) Section(183, path + ".ChallengeGhostInfos", Empty);
      uint stop = 512;
      if (n > stop) Section(183, path + ".ChallengeGhostInfos", Limit);
      for (uint i = 0; i < n && i < stop && !Full(); i++) {
        if (objects >= MaxObjects) { Section(183, path + ".ChallengeGhostInfos", Limit); break; }
        try {
          Read_CGameCtnGhostInfo(x.ChallengeGhostInfos[i], path + ".ChallengeGhostInfos" + "[" + i + "]", depth+1);
        } catch { Section(183, path + ".ChallengeGhostInfos" + "[" + i + "]", Unreadable); }
      }
    } catch { Section(183, path + ".ChallengeGhostInfos", Unreadable); }
  }

void Read_CGameCtnGhostInfo(CGameCtnGhostInfo@ x, const string &in path, uint depth) {
    if (Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(183, path, Limit); return; }
    objects++;
    if (x is null) { Section(183, path, Missing); return; }
    Section(183, path);
    uint64 mark;
    mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(uint(x.Time)); }
    catch { Failure(mark, 1); }
    mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(uint(x.StuntsScore)); }
    catch { Failure(mark, 2); }
    mark = body.GetPosition();
    try { body.Write(uint16(3)); if (!Wide(x.Nickname)) { Failure(mark, 3, Unsupported); } }
    catch { Failure(mark, 3); }
  }

}
#endif
