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
  const uint SelectionWords = 44;
  const uint Schema = 0xf053d2a;

void WriteDictionary() {

  if (selected[388]) EnumCode(1, 12, 0, int(CTrackManiaPlayer::ERaceState::BeforeStart));

  if (selected[388]) EnumCode(1, 12, 1, int(CTrackManiaPlayer::ERaceState::Running));

  if (selected[388]) EnumCode(1, 12, 2, int(CTrackManiaPlayer::ERaceState::Finished));

  if (selected[388]) EnumCode(1, 12, 3, int(CTrackManiaPlayer::ERaceState::Eliminated));

  if (selected[538]) EnumCode(12, 1, 0, int(CTmRaceRulesEvent::EType::Unknown));

  if (selected[538]) EnumCode(12, 1, 1, int(CTmRaceRulesEvent::EType::StartLine));

  if (selected[538]) EnumCode(12, 1, 2, int(CTmRaceRulesEvent::EType::WayPoint));

  if (selected[538]) EnumCode(12, 1, 3, int(CTmRaceRulesEvent::EType::GiveUp));

  if (selected[538]) EnumCode(12, 1, 4, int(CTmRaceRulesEvent::EType::Respawn));

  if (selected[538]) EnumCode(12, 1, 5, int(CTmRaceRulesEvent::EType::Stunt));

  if (selected[538]) EnumCode(12, 1, 6, int(CTmRaceRulesEvent::EType::OnPlayerAdded));

  if (selected[538]) EnumCode(12, 1, 7, int(CTmRaceRulesEvent::EType::OnPlayerRemoved));

  if (selected[538]) EnumCode(12, 1, 8, int(CTmRaceRulesEvent::EType::OnCommand));

  if (selected[566]) EnumCode(14, 1, 0, int(CGameManiaAppScriptEvent::EType::LayerCustomEvent));

  if (selected[566]) EnumCode(14, 1, 1, int(CGameManiaAppScriptEvent::EType::KeyPress));

  if (selected[566]) EnumCode(14, 1, 2, int(CGameManiaAppScriptEvent::EType::ExternalCustomEvent));

  if (selected[566]) EnumCode(14, 1, 3, int(CGameManiaAppScriptEvent::EType::MenuNavigation));

  if (selected[566]) EnumCode(14, 1, 4, int(CGameManiaAppScriptEvent::EType::ChildModuleEvent));

  if (selected[566]) EnumCode(14, 1, 5, int(CGameManiaAppScriptEvent::EType::ParentModuleEvent));

  if (selected[577]) EnumCode(16, 1, 0, int(CGameManialinkScriptEvent::EType::KeyPress));

  if (selected[577]) EnumCode(16, 1, 1, int(CGameManialinkScriptEvent::EType::MouseClick));

  if (selected[577]) EnumCode(16, 1, 2, int(CGameManialinkScriptEvent::EType::MouseOver));

  if (selected[577]) EnumCode(16, 1, 3, int(CGameManialinkScriptEvent::EType::MouseOut));

  if (selected[577]) EnumCode(16, 1, 4, int(CGameManialinkScriptEvent::EType::EntrySubmit));

  if (selected[577]) EnumCode(16, 1, 5, int(CGameManialinkScriptEvent::EType::MenuNavigation));

  if (selected[577]) EnumCode(16, 1, 6, int(CGameManialinkScriptEvent::EType::PluginCustomEvent));

  if (selected[585]) EnumCode(18, 1, 0, int(CGameManiaAppScriptEvent::EType::LayerCustomEvent));

  if (selected[585]) EnumCode(18, 1, 1, int(CGameManiaAppScriptEvent::EType::KeyPress));

  if (selected[585]) EnumCode(18, 1, 2, int(CGameManiaAppScriptEvent::EType::ExternalCustomEvent));

  if (selected[585]) EnumCode(18, 1, 3, int(CGameManiaAppScriptEvent::EType::MenuNavigation));

  if (selected[585]) EnumCode(18, 1, 4, int(CGameManiaAppScriptEvent::EType::ChildModuleEvent));

  if (selected[585]) EnumCode(18, 1, 5, int(CGameManiaAppScriptEvent::EType::ParentModuleEvent));

  if (selected[1040]) EnumCode(87, 1, 0, int(CGamePlaygroundUIConfig::EUISequence::None));

  if (selected[1040]) EnumCode(87, 1, 1, int(CGamePlaygroundUIConfig::EUISequence::Playing));

  if (selected[1040]) EnumCode(87, 1, 2, int(CGamePlaygroundUIConfig::EUISequence::Intro));

  if (selected[1040]) EnumCode(87, 1, 3, int(CGamePlaygroundUIConfig::EUISequence::Outro));

  if (selected[1040]) EnumCode(87, 1, 4, int(CGamePlaygroundUIConfig::EUISequence::Podium));

  if (selected[1040]) EnumCode(87, 1, 5, int(CGamePlaygroundUIConfig::EUISequence::CustomMTClip));

  if (selected[1040]) EnumCode(87, 1, 6, int(CGamePlaygroundUIConfig::EUISequence::EndRound));

  if (selected[1040]) EnumCode(87, 1, 7, int(CGamePlaygroundUIConfig::EUISequence::PlayersPresentation));

  if (selected[1040]) EnumCode(87, 1, 8, int(CGamePlaygroundUIConfig::EUISequence::UIInteraction));

  if (selected[1040]) EnumCode(87, 1, 9, int(CGamePlaygroundUIConfig::EUISequence::RollingBackgroundIntro));

  if (selected[1040]) EnumCode(87, 1, 10, int(CGamePlaygroundUIConfig::EUISequence::CustomMTClip_WithUIInteraction));

}

void Read_CTrackManiaPlayer(CTrackManiaPlayer@ x, const string &in path, uint depth) {
    if (!selected[189] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(1, path, Limit); return; }
    objects++;
    if (x is null) { Section(1, path, Missing); return; }
    Section(1, path);
    uint64 mark;
    if (selected[377]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); Vector(x.Position); }
    catch { Failure(mark, 1); } }
    if (selected[378]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(float(x.Speed)); }
    catch { Failure(mark, 2); } }
    if (selected[379]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(uint(x.DisplaySpeed)); }
    catch { Failure(mark, 3); } }
    if (selected[380]) { mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(float(x.InputSteer)); }
    catch { Failure(mark, 4); } }
    if (selected[381]) { mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(float(x.InputGasPedal)); }
    catch { Failure(mark, 5); } }
    if (selected[382]) { mark = body.GetPosition();
    try { body.Write(uint16(6)); body.Write(uint8(x.InputIsBraking ? 1 : 0)); }
    catch { Failure(mark, 6); } }
    if (selected[383]) { mark = body.GetPosition();
    try { body.Write(uint16(7)); body.Write(uint(x.WheelsContactCount)); }
    catch { Failure(mark, 7); } }
    if (selected[384]) { mark = body.GetPosition();
    try { body.Write(uint16(8)); body.Write(uint(x.WheelsSkiddingCount)); }
    catch { Failure(mark, 8); } }
    if (selected[385]) { mark = body.GetPosition();
    try { body.Write(uint16(9)); body.Write(float(x.DamageHullRatio)); }
    catch { Failure(mark, 9); } }
    if (selected[386]) { mark = body.GetPosition();
    try { body.Write(uint16(10)); body.Write(float(x.DamageWindowRatio)); }
    catch { Failure(mark, 10); } }
    if (selected[387]) { mark = body.GetPosition();
    try { body.Write(uint16(11)); body.Write(int(x.CurrentClan)); }
    catch { Failure(mark, 11); } }
    if (selected[388]) { mark = body.GetPosition();
    try { body.Write(uint16(12)); body.Write(int(x.RaceState)); }
    catch { Failure(mark, 12); } }
    if (selected[389]) { mark = body.GetPosition();
    try { body.Write(uint16(13)); body.Write(uint8(x.IsSpawned ? 1 : 0)); }
    catch { Failure(mark, 13); } }
    if (selected[390]) { mark = body.GetPosition();
    try { body.Write(uint16(14)); body.Write(uint(x.RaceStartTime)); }
    catch { Failure(mark, 14); } }
    if (selected[391]) { mark = body.GetPosition();
    try { body.Write(uint16(15)); body.Write(uint(x.LapStartTime)); }
    catch { Failure(mark, 15); } }
    if (selected[392]) { mark = body.GetPosition();
    try { body.Write(uint16(16)); body.Write(uint(x.CurrentNbLaps)); }
    catch { Failure(mark, 16); } }
    if (selected[393]) { mark = body.GetPosition();
    try { body.Write(uint16(17)); body.Write(int(x.CurTriggerIndex)); }
    catch { Failure(mark, 17); } }
    if (selected[394]) { mark = body.GetPosition();
    try { body.Write(uint16(18)); body.Write(uint(x.CurCheckpointRaceTime)); }
    catch { Failure(mark, 18); } }
    if (selected[395]) { mark = body.GetPosition();
    try { body.Write(uint16(19)); body.Write(uint(x.CurCheckpointLapTime)); }
    catch { Failure(mark, 19); } }
    if (selected[396]) { mark = body.GetPosition();
    try { body.Write(uint16(20)); body.Write(int(x.CoopSymbiosysPercentTotal)); }
    catch { Failure(mark, 20); } }
    if (selected[397]) { mark = body.GetPosition();
    try { body.Write(uint16(21)); body.Write(uint(x.CoopCheckpointCurController)); }
    catch { Failure(mark, 21); } }
    if (selected[398]) { mark = body.GetPosition();
    try { body.Write(uint16(22)); body.Write(int(x.CoopMode)); }
    catch { Failure(mark, 22); } }
    if (selected[399]) { mark = body.GetPosition();
    try { body.Write(uint16(23)); body.Write(uint(x.ControllerCount)); }
    catch { Failure(mark, 23); } }
    if (selected[400]) { mark = body.GetPosition();
    try { body.Write(uint16(24)); body.Write(int(x.ControllerId0)); }
    catch { Failure(mark, 24); } }
    if (selected[401]) { mark = body.GetPosition();
    try { body.Write(uint16(25)); body.Write(int(x.ControllerId1)); }
    catch { Failure(mark, 25); } }
    if (selected[402]) { mark = body.GetPosition();
    try { body.Write(uint16(26)); body.Write(int(x.ControllerId2)); }
    catch { Failure(mark, 26); } }
    if (selected[403]) { mark = body.GetPosition();
    try { body.Write(uint16(27)); body.Write(int(x.ControllerId3)); }
    catch { Failure(mark, 27); } }
    if (selected[404]) { mark = body.GetPosition();
    try { body.Write(uint16(28)); body.Write(uint(x.CoopModeControllerCount)); }
    catch { Failure(mark, 28); } }
    if (selected[405]) { mark = body.GetPosition();
    try { body.Write(uint16(29)); body.Write(int(x.CoopModeControllerId0)); }
    catch { Failure(mark, 29); } }
    if (selected[406]) { mark = body.GetPosition();
    try { body.Write(uint16(30)); body.Write(int(x.CoopModeControllerId1)); }
    catch { Failure(mark, 30); } }
    if (selected[407]) { mark = body.GetPosition();
    try { body.Write(uint16(31)); body.Write(int(x.CoopModeControllerId2)); }
    catch { Failure(mark, 31); } }
    if (selected[408]) { mark = body.GetPosition();
    try { body.Write(uint16(32)); body.Write(int(x.CoopModeControllerId3)); }
    catch { Failure(mark, 32); } }
    if (selected[409]) { mark = body.GetPosition();
    try { body.Write(uint16(33)); body.Write(uint8(x.ForcedAerialCamera ? 1 : 0)); }
    catch { Failure(mark, 33); } }
    if (selected[410]) { mark = body.GetPosition();
    try { body.Write(uint16(34)); body.Write(uint8(x.ButtonSmashFrenzy ? 1 : 0)); }
    catch { Failure(mark, 34); } }
    if (selected[411]) { mark = body.GetPosition();
    try { body.Write(uint16(35)); body.Write(uint8(x.EnableTurboButton ? 1 : 0)); }
    catch { Failure(mark, 35); } }
    if (selected[412]) { mark = body.GetPosition();
    try { body.Write(uint16(36)); body.Write(uint8(x.MaxiAirControl ? 1 : 0)); }
    catch { Failure(mark, 36); } }
    if (selected[413]) { mark = body.GetPosition();
    try { body.Write(uint16(37)); body.Write(uint8(x.EnableEmptyCars ? 1 : 0)); }
    catch { Failure(mark, 37); } }
    if (selected[414]) { mark = body.GetPosition();
    try { body.Write(uint16(38)); body.Write(int(x.JumpMode)); }
    catch { Failure(mark, 38); } }
    if (selected[415]) { mark = body.GetPosition();
    try { body.Write(uint16(39)); body.Write(uint8(x.TinyCar ? 1 : 0)); }
    catch { Failure(mark, 39); } }
    if (selected[416]) { mark = body.GetPosition();
    try { body.Write(uint16(40)); body.Write(uint8(x.EnableCatchUpSpeed ? 1 : 0)); }
    catch { Failure(mark, 40); } }
    if (selected[417]) { mark = body.GetPosition();
    try { body.Write(uint16(41)); body.Write(uint8(x.EnableStuntMode ? 1 : 0)); }
    catch { Failure(mark, 41); } }
    if (selected[418]) { mark = body.GetPosition();
    try { body.Write(uint16(42)); body.Write(uint8(x.EnableOnlineMode ? 1 : 0)); }
    catch { Failure(mark, 42); } }
    if (selected[419]) { mark = body.GetPosition();
    try { body.Write(uint16(43)); body.Write(float(x.AccelCoef)); }
    catch { Failure(mark, 43); } }
    if (selected[420]) { mark = body.GetPosition();
    try { body.Write(uint16(44)); body.Write(float(x.ControlCoef)); }
    catch { Failure(mark, 44); } }
    if (selected[421]) { mark = body.GetPosition();
    try { body.Write(uint16(45)); body.Write(float(x.GravityCoef)); }
    catch { Failure(mark, 45); } }
    if (selected[422]) { mark = body.GetPosition();
    try { body.Write(uint16(46)); Vector(x.AimDirection); }
    catch { Failure(mark, 46); } }
    if (selected[423]) { mark = body.GetPosition();
    try { body.Write(uint16(47)); body.Write(float(x.AimYaw)); }
    catch { Failure(mark, 47); } }
    if (selected[424]) { mark = body.GetPosition();
    try { body.Write(uint16(48)); body.Write(float(x.AimPitch)); }
    catch { Failure(mark, 48); } }
    if (selected[425]) { mark = body.GetPosition();
    try { body.Write(uint16(49)); body.Write(float(x.Upwardness)); }
    catch { Failure(mark, 49); } }
    if (selected[426]) { mark = body.GetPosition();
    try { body.Write(uint16(50)); body.Write(uint(x.CurRaceContinuousRank)); }
    catch { Failure(mark, 50); } }
    if (selected[427]) { mark = body.GetPosition();
    try { body.Write(uint16(51)); body.Write(float(x.Distance)); }
    catch { Failure(mark, 51); } }
    if (selected[428]) { mark = body.GetPosition();
    try { body.Write(uint16(52)); body.Write(float(x.EngineRpm)); }
    catch { Failure(mark, 52); } }
    if (selected[429]) { mark = body.GetPosition();
    try { body.Write(uint16(53)); body.Write(int(x.EngineCurGear)); }
    catch { Failure(mark, 53); } }
    if (selected[430]) { mark = body.GetPosition();
    try { body.Write(uint16(54)); body.Write(float(x.EngineTurboRatio)); }
    catch { Failure(mark, 54); } }
    if (selected[431]) { mark = body.GetPosition();
    try { body.Write(uint16(55)); body.Write(uint(x.InWaterDuration)); }
    catch { Failure(mark, 55); } }
    if (selected[432]) { mark = body.GetPosition();
    try { body.Write(uint16(56)); body.Write(uint(x.FreeWheelingDuration)); }
    catch { Failure(mark, 56); } }
    if (selected[433]) { mark = body.GetPosition();
    try { body.Write(uint16(57)); body.Write(uint(x.FlyingDuration)); }
    catch { Failure(mark, 57); } }
    if (selected[434]) { mark = body.GetPosition();
    try { body.Write(uint16(58)); body.Write(uint(x.SparklingDuration)); }
    catch { Failure(mark, 58); } }
    if (selected[435]) { mark = body.GetPosition();
    try { body.Write(uint16(59)); body.Write(uint(x.LightTrailsDuration)); }
    catch { Failure(mark, 59); } }
    if (selected[436]) { mark = body.GetPosition();
    try { body.Write(uint16(60)); body.Write(uint(x.SkiddingDuration)); }
    catch { Failure(mark, 60); } }
    if (selected[437]) { mark = body.GetPosition();
    try { body.Write(uint16(61)); body.Write(float(x.SkiddingDistance)); }
    catch { Failure(mark, 61); } }
    if (selected[438]) { mark = body.GetPosition();
    try { body.Write(uint16(62)); body.Write(float(x.FlyingDistance)); }
    catch { Failure(mark, 62); } }
    if (selected[439]) { mark = body.GetPosition();
    try { body.Write(uint16(63)); body.Write(uint8(x.BonusModeIsJump ? 1 : 0)); }
    catch { Failure(mark, 63); } }
    if (selected[440]) { mark = body.GetPosition();
    try { body.Write(uint16(64)); body.Write(uint8(x.BonusModeIsTurbo ? 1 : 0)); }
    catch { Failure(mark, 64); } }
    if (selected[441]) { mark = body.GetPosition();
    try { body.Write(uint16(65)); body.Write(uint8(x.BonusModeIsMiniCar ? 1 : 0)); }
    catch { Failure(mark, 65); } }
    if (selected[442]) { mark = body.GetPosition();
    try { body.Write(uint16(66)); body.Write(uint8(x.BonusModeIsBigCar ? 1 : 0)); }
    catch { Failure(mark, 66); } }
    if (selected[443]) { mark = body.GetPosition();
    try { body.Write(uint16(67)); body.Write(uint8(x.BonusModeIsEmptyCars ? 1 : 0)); }
    catch { Failure(mark, 67); } }
    if (selected[444]) { mark = body.GetPosition();
    try { body.Write(uint16(68)); body.Write(uint8(x.BonusModeIsSpeedyCars ? 1 : 0)); }
    catch { Failure(mark, 68); } }
    if (selected[445]) { mark = body.GetPosition();
    try { body.Write(uint16(69)); body.Write(uint8(x.BonusModeIsGold ? 1 : 0)); }
    catch { Failure(mark, 69); } }
    if (selected[446]) { mark = body.GetPosition();
    try { body.Write(uint16(70)); body.Write(uint(x.BonusModeEmptyCarsStock)); }
    catch { Failure(mark, 70); } }
    if (selected[447]) { mark = body.GetPosition();
    try { body.Write(uint16(71)); body.Write(uint(x.BonusModeTurboStock)); }
    catch { Failure(mark, 71); } }
    if (selected[448]) { mark = body.GetPosition();
    try { body.Write(uint16(72)); body.Write(uint(x.BonusModeJumpStock)); }
    catch { Failure(mark, 72); } }
    if (selected[449]) { mark = body.GetPosition();
    try { body.Write(uint16(73)); body.Write(uint(x.BonusBumpCooldown)); }
    catch { Failure(mark, 73); } }
    if (selected[450]) { mark = body.GetPosition();
    try { body.Write(uint16(74)); body.Write(uint8(x.BonusIsPossible ? 1 : 0)); }
    catch { Failure(mark, 74); } }
    if (selected[451]) { mark = body.GetPosition();
    try { body.Write(uint16(75)); body.Write(uint(x.BonusModeTimeTillEvent)); }
    catch { Failure(mark, 75); } }
    if (selected[452]) { mark = body.GetPosition();
    try { body.Write(uint16(76)); body.Write(uint(x.BonusModeTimeTillEndEvent)); }
    catch { Failure(mark, 76); } }
    if (selected[453]) { mark = body.GetPosition();
    try { body.Write(uint16(77)); body.Write(uint(x.BonusModeTimeTillEventWarning)); }
    catch { Failure(mark, 77); } }
    if (selected[454]) { mark = body.GetPosition();
    try { body.Write(uint16(78)); body.Write(int(x.BonusModeEventType)); }
    catch { Failure(mark, 78); } }
    if (selected[455]) { mark = body.GetPosition();
    try { body.Write(uint16(79)); body.Write(uint8(x.BonusModeEventIsGold ? 1 : 0)); }
    catch { Failure(mark, 79); } }
    if (selected[456]) { mark = body.GetPosition();
    try { body.Write(uint16(80)); body.Write(uint(x.StuntLastTime)); }
    catch { Failure(mark, 80); } }
    if (selected[457]) { mark = body.GetPosition();
    try { body.Write(uint16(81)); body.Write(uint(x.StuntPoints)); }
    catch { Failure(mark, 81); } }
    if (selected[458]) { mark = body.GetPosition();
    try { body.Write(uint16(82)); body.Write(uint(x.StuntCombo)); }
    catch { Failure(mark, 82); } }
    if (selected[459]) { mark = body.GetPosition();
    try { body.Write(uint16(83)); body.Write(uint8(x.StuntPerfectLanding ? 1 : 0)); }
    catch { Failure(mark, 83); } }
    if (selected[460]) { mark = body.GetPosition();
    try { body.Write(uint16(84)); body.Write(uint8(x.StuntMasterLanding ? 1 : 0)); }
    catch { Failure(mark, 84); } }
    if (selected[461]) { mark = body.GetPosition();
    try { body.Write(uint16(85)); body.Write(uint8(x.StuntEpicLanding ? 1 : 0)); }
    catch { Failure(mark, 85); } }
    if (selected[462]) { mark = body.GetPosition();
    try { body.Write(uint16(86)); body.Write(int(x.StuntLast)); }
    catch { Failure(mark, 86); } }
    if (selected[463]) { mark = body.GetPosition();
    try { body.Write(uint16(87)); body.Write(uint(x.StuntTurboGauge)); }
    catch { Failure(mark, 87); } }
    if (selected[464]) { mark = body.GetPosition();
    try { body.Write(uint16(88)); body.Write(uint(x.StuntTurboGaugeMax)); }
    catch { Failure(mark, 88); } }
    if (selected[465]) { mark = body.GetPosition();
    try { body.Write(uint16(89)); body.Write(uint(x.TimeElapsedSinceLastStunt)); }
    catch { Failure(mark, 89); } }
    if (selected[466]) { mark = body.GetPosition();
    try { body.Write(uint16(90)); body.Write(uint(x.StuntAngle)); }
    catch { Failure(mark, 90); } }
    if (selected[467]) { mark = body.GetPosition();
    try { body.Write(uint16(91)); body.Write(uint(x.UniqueCameraRespawnCount)); }
    catch { Failure(mark, 91); } }
    if (selected[468]) { mark = body.GetPosition();
    try { body.Write(uint16(92)); body.Write(uint(x.UniqueCameraAvailableRespawnLeft)); }
    catch { Failure(mark, 92); } }
    if (selected[469]) { mark = body.GetPosition();
    try { body.Write(uint16(93)); body.Write(uint(x.TimeLeftForStuntCombo)); }
    catch { Failure(mark, 93); } }
    if (selected[470]) { mark = body.GetPosition();
    try { body.Write(uint16(94)); body.Write(uint(x.TimeTillSmashRespawn)); }
    catch { Failure(mark, 94); } }
    if (selected[471]) { mark = body.GetPosition();
    try { body.Write(uint16(95)); body.Write(uint(x.TimeTillSmashGiveUp)); }
    catch { Failure(mark, 95); } }
    if (selected[472]) { mark = body.GetPosition();
    try { body.Write(uint16(96)); body.Write(uint8(x.SmashNeedHelp ? 1 : 0)); }
    catch { Failure(mark, 96); } }
    if (selected[473]) { mark = body.GetPosition();
    try { body.Write(uint16(97)); body.Write(uint8(x.StuntStickNeedHelp ? 1 : 0)); }
    catch { Failure(mark, 97); } }
    if (selected[474]) { mark = body.GetPosition();
    try { body.Write(uint16(98)); body.Write(uint8(x.StuntJumpNeedHelp ? 1 : 0)); }
    catch { Failure(mark, 98); } }
    if (selected[475]) { mark = body.GetPosition();
    try { body.Write(uint16(99)); body.Write(float(x.StuntJumpCharge)); }
    catch { Failure(mark, 99); } }
    if (selected[476]) { mark = body.GetPosition();
    try { body.Write(uint16(100)); body.Write(float(x.StuntMasterCharge)); }
    catch { Failure(mark, 100); } }
    if (selected[477]) { mark = body.GetPosition();
    try { body.Write(uint16(101)); body.Write(float(x.StuntEpicCharge)); }
    catch { Failure(mark, 101); } }
    if (selected[478]) { mark = body.GetPosition();
    try { body.Write(uint16(102)); body.Write(uint(x.BonusEventStartTime)); }
    catch { Failure(mark, 102); } }
    if (selected[479]) { mark = body.GetPosition();
    try { body.Write(uint16(103)); body.Write(uint(x.BonusEventDuration)); }
    catch { Failure(mark, 103); } }
    if (selected[480]) { mark = body.GetPosition();
    try { body.Write(uint16(104)); body.Write(uint(x.BonusEventWarningDuration)); }
    catch { Failure(mark, 104); } }
    if (selected[481]) { mark = body.GetPosition();
    try { body.Write(uint16(105)); body.Write(int(x.TimeBeforeDeadlyZone)); }
    catch { Failure(mark, 105); } }
    if (selected[482]) { mark = body.GetPosition();
    try { body.Write(uint16(106)); body.Write(uint8(x.IsDeadlyZoneActive ? 1 : 0)); }
    catch { Failure(mark, 106); } }
    if (selected[483]) { mark = body.GetPosition();
    try { body.Write(uint16(107)); body.Write(uint(x.NbRespawns)); }
    catch { Failure(mark, 107); } }
    if (selected[484]) { mark = body.GetPosition();
    try { body.Write(uint16(108)); body.Write(uint8(x.AutoPilotEnabled ? 1 : 0)); }
    catch { Failure(mark, 108); } }
    if (selected[485]) { mark = body.GetPosition();
    try { body.Write(uint16(109)); Vector(x.SpawnLoc); }
    catch { Failure(mark, 109); } }
    if (selected[486]) { mark = body.GetPosition();
    try { body.Write(uint16(110)); body.Write(uint(x.CurLapIndex)); }
    catch { Failure(mark, 110); } }
    if (selected[487]) { mark = body.GetPosition();
    try { body.Write(uint16(111)); if (!Wide(x.Name)) { Failure(mark, 111, Unsupported); } }
    catch { Failure(mark, 111); } }
    if (selected[488]) { mark = body.GetPosition();
    try { body.Write(uint16(112)); body.Write(int(x.RequestedClan)); }
    catch { Failure(mark, 112); } }
    if (selected[489]) { mark = body.GetPosition();
    try { body.Write(uint16(113)); body.Write(uint8(x.RequestsSpectate ? 1 : 0)); }
    catch { Failure(mark, 113); } }
    if (selected[490]) { mark = body.GetPosition();
    try { body.Write(uint16(114)); body.Write(uint(x.Id.Value)); }
    catch { Failure(mark, 114); } }
    if (selected[196]) { try {
      Read_CGameMobil(x.Mobil, path + ".Mobil", depth+1);
    } catch { Section(8, path + ".Mobil", Unreadable); } }
    if (selected[288]) { try {
      Read_CTrackManiaScore(x.Score, path + ".Score", depth+1);
    } catch { Section(100, path + ".Score", Unreadable); } }
    if (selected[291]) { try {
      Read_CTmRaceResultNod(x.CurRace, path + ".CurRace", depth+1);
    } catch { Section(103, path + ".CurRace", Unreadable); } }
    if (selected[291]) { try {
      Read_CTmRaceResultNod(x.CurLap, path + ".CurLap", depth+1);
    } catch { Section(103, path + ".CurLap", Unreadable); } }
  }

void Read_CTmRaceRulesPlayer(CTmRaceRulesPlayer@ x, const string &in path, uint depth) {
    if (!selected[194] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(6, path, Limit); return; }
    objects++;
    if (x is null) { Section(6, path, Missing); return; }
    Section(6, path);
    uint64 mark;
    if (selected[491]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(int(x.CurrentClan)); }
    catch { Failure(mark, 1); } }
    if (selected[492]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(int(x.RaceStartTime)); }
    catch { Failure(mark, 2); } }
    if (selected[493]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(uint8(x.IsSpawned ? 1 : 0)); }
    catch { Failure(mark, 3); } }
    if (selected[494]) { mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(int(x.CurrentNbLaps)); }
    catch { Failure(mark, 4); } }
    if (selected[495]) { mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(int(x.CurTriggerIndex)); }
    catch { Failure(mark, 5); } }
    if (selected[496]) { mark = body.GetPosition();
    try { body.Write(uint16(6)); Vector(x.Position); }
    catch { Failure(mark, 6); } }
    if (selected[497]) { mark = body.GetPosition();
    try { body.Write(uint16(7)); body.Write(float(x.AimYaw)); }
    catch { Failure(mark, 7); } }
    if (selected[498]) { mark = body.GetPosition();
    try { body.Write(uint16(8)); body.Write(float(x.AimPitch)); }
    catch { Failure(mark, 8); } }
    if (selected[499]) { mark = body.GetPosition();
    try { body.Write(uint16(9)); Vector(x.AimDirection); }
    catch { Failure(mark, 9); } }
    if (selected[500]) { mark = body.GetPosition();
    try { body.Write(uint16(10)); body.Write(uint(x.ForceModelId.Value)); }
    catch { Failure(mark, 10); } }
    if (selected[501]) { mark = body.GetPosition();
    try { body.Write(uint16(11)); body.Write(float(x.AccelCoef)); }
    catch { Failure(mark, 11); } }
    if (selected[502]) { mark = body.GetPosition();
    try { body.Write(uint16(12)); body.Write(float(x.ControlCoef)); }
    catch { Failure(mark, 12); } }
    if (selected[503]) { mark = body.GetPosition();
    try { body.Write(uint16(13)); body.Write(float(x.GravityCoef)); }
    catch { Failure(mark, 13); } }
    if (selected[504]) { mark = body.GetPosition();
    try { body.Write(uint16(14)); body.Write(int(x.CoopMode)); }
    catch { Failure(mark, 14); } }
    if (selected[505]) { mark = body.GetPosition();
    try { body.Write(uint16(15)); body.Write(uint(x.ControllerCount)); }
    catch { Failure(mark, 15); } }
    if (selected[506]) { mark = body.GetPosition();
    try { body.Write(uint16(16)); body.Write(int(x.ControllerId0)); }
    catch { Failure(mark, 16); } }
    if (selected[507]) { mark = body.GetPosition();
    try { body.Write(uint16(17)); body.Write(int(x.ControllerId1)); }
    catch { Failure(mark, 17); } }
    if (selected[508]) { mark = body.GetPosition();
    try { body.Write(uint16(18)); body.Write(int(x.ControllerId2)); }
    catch { Failure(mark, 18); } }
    if (selected[509]) { mark = body.GetPosition();
    try { body.Write(uint16(19)); body.Write(int(x.ControllerId3)); }
    catch { Failure(mark, 19); } }
    if (selected[510]) { mark = body.GetPosition();
    try { body.Write(uint16(20)); body.Write(uint(x.CoopModeControllerCount)); }
    catch { Failure(mark, 20); } }
    if (selected[511]) { mark = body.GetPosition();
    try { body.Write(uint16(21)); body.Write(int(x.CoopModeControllerId0)); }
    catch { Failure(mark, 21); } }
    if (selected[512]) { mark = body.GetPosition();
    try { body.Write(uint16(22)); body.Write(int(x.CoopModeControllerId1)); }
    catch { Failure(mark, 22); } }
    if (selected[513]) { mark = body.GetPosition();
    try { body.Write(uint16(23)); body.Write(int(x.CoopModeControllerId2)); }
    catch { Failure(mark, 23); } }
    if (selected[514]) { mark = body.GetPosition();
    try { body.Write(uint16(24)); body.Write(int(x.CoopModeControllerId3)); }
    catch { Failure(mark, 24); } }
    if (selected[515]) { mark = body.GetPosition();
    try { body.Write(uint16(25)); body.Write(uint8(x.ForcedAerialCamera ? 1 : 0)); }
    catch { Failure(mark, 25); } }
    if (selected[516]) { mark = body.GetPosition();
    try { body.Write(uint16(26)); body.Write(uint8(x.ButtonSmashFrenzy ? 1 : 0)); }
    catch { Failure(mark, 26); } }
    if (selected[517]) { mark = body.GetPosition();
    try { body.Write(uint16(27)); body.Write(uint8(x.EnableTurboButton ? 1 : 0)); }
    catch { Failure(mark, 27); } }
    if (selected[518]) { mark = body.GetPosition();
    try { body.Write(uint16(28)); body.Write(uint8(x.MaxiAirControl ? 1 : 0)); }
    catch { Failure(mark, 28); } }
    if (selected[519]) { mark = body.GetPosition();
    try { body.Write(uint16(29)); body.Write(uint8(x.EnableEmptyCars ? 1 : 0)); }
    catch { Failure(mark, 29); } }
    if (selected[520]) { mark = body.GetPosition();
    try { body.Write(uint16(30)); body.Write(int(x.JumpMode)); }
    catch { Failure(mark, 30); } }
    if (selected[521]) { mark = body.GetPosition();
    try { body.Write(uint16(31)); body.Write(uint8(x.TinyCar ? 1 : 0)); }
    catch { Failure(mark, 31); } }
    if (selected[522]) { mark = body.GetPosition();
    try { body.Write(uint16(32)); body.Write(uint8(x.EnableCatchUpSpeed ? 1 : 0)); }
    catch { Failure(mark, 32); } }
    if (selected[523]) { mark = body.GetPosition();
    try { body.Write(uint16(33)); body.Write(uint8(x.EnableStuntMode ? 1 : 0)); }
    catch { Failure(mark, 33); } }
    if (selected[524]) { mark = body.GetPosition();
    try { body.Write(uint16(34)); body.Write(uint8(x.EnableOnlineMode ? 1 : 0)); }
    catch { Failure(mark, 34); } }
    if (selected[525]) { mark = body.GetPosition();
    try { body.Write(uint16(35)); if (!Wide(x.Name)) { Failure(mark, 35, Unsupported); } }
    catch { Failure(mark, 35); } }
    if (selected[526]) { mark = body.GetPosition();
    try { body.Write(uint16(36)); body.Write(int(x.RequestedClan)); }
    catch { Failure(mark, 36); } }
    if (selected[527]) { mark = body.GetPosition();
    try { body.Write(uint16(37)); body.Write(uint8(x.RequestsSpectate ? 1 : 0)); }
    catch { Failure(mark, 37); } }
    if (selected[528]) { mark = body.GetPosition();
    try { body.Write(uint16(38)); body.Write(uint(x.Id.Value)); }
    catch { Failure(mark, 38); } }
    if (selected[196]) { try {
      Read_CGameMobil(x.Mobil, path + ".Mobil", depth+1);
    } catch { Section(8, path + ".Mobil", Unreadable); } }
    if (selected[214]) { try {
      Read_CGamePlayerInfo(x.User, path + ".User", depth+1);
    } catch { Section(26, path + ".User", Unreadable); } }
    if (selected[289]) { try {
      Read_CTmRaceRulesScore(x.Score, path + ".Score", depth+1);
    } catch { Section(101, path + ".Score", Unreadable); } }
    if (selected[291]) { try {
      Read_CTmRaceResultNod(x.CurRace, path + ".CurRace", depth+1);
    } catch { Section(103, path + ".CurRace", Unreadable); } }
    if (selected[291]) { try {
      Read_CTmRaceResultNod(x.CurLap, path + ".CurLap", depth+1);
    } catch { Section(103, path + ".CurLap", Unreadable); } }
  }

void Read_CGameMobil(CGameMobil@ x, const string &in path, uint depth) {
    if (!selected[196] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(8, path, Limit); return; }
    objects++;
    if (x is null) { Section(8, path, Missing); return; }
    Section(8, path);
    uint64 mark;
    if (selected[529]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(uint(x.GameMobilId)); }
    catch { Failure(mark, 1); } }
    if (selected[530]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(uint(x.AudioGroupId)); }
    catch { Failure(mark, 2); } }
    if (selected[531]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(uint(x.ReplicaId)); }
    catch { Failure(mark, 3); } }
    if (selected[532]) { mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(uint(x.Id.Value)); }
    catch { Failure(mark, 4); } }
    if (selected[197]) { try {
      Read_CSceneMobil(x.SceneMobil, path + ".SceneMobil", depth+1);
    } catch { Section(9, path + ".SceneMobil", Unreadable); } }
  }

void Read_CSceneMobil(CSceneMobil@ x, const string &in path, uint depth) {
    if (!selected[197] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(9, path, Limit); return; }
    objects++;
    if (x is null) { Section(9, path, Missing); return; }
    Section(9, path);
    uint64 mark;
    if (selected[533]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(uint(x.Id.Value)); }
    catch { Failure(mark, 1); } }
    if (selected[534]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(uint8(x.IsVisible ? 1 : 0)); }
    catch { Failure(mark, 2); } }
    if (selected[535]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(uint8(x.PlayerType ? 1 : 0)); }
    catch { Failure(mark, 3); } }
    if (selected[536]) { mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(uint(x.CastedShadows)); }
    catch { Failure(mark, 4); } }
    if (selected[537]) { mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(uint8(x.SelfShadow ? 1 : 0)); }
    catch { Failure(mark, 5); } }
  }

void Read_CTmRaceRulesEvent(CTmRaceRulesEvent@ x, const string &in path, uint depth) {
    if (!selected[200] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(12, path, Limit); return; }
    objects++;
    if (x is null) { Section(12, path, Missing); return; }
    Section(12, path);
    uint64 mark;
    if (selected[538]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(int(x.Type)); }
    catch { Failure(mark, 1); } }
    if (selected[539]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(uint(x.RaceTime)); }
    catch { Failure(mark, 2); } }
    if (selected[540]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(uint(x.CheckpointInRace)); }
    catch { Failure(mark, 3); } }
    if (selected[541]) { mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(uint(x.CheckpointInLap)); }
    catch { Failure(mark, 4); } }
    if (selected[542]) { mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(uint8(x.IsEndLap ? 1 : 0)); }
    catch { Failure(mark, 5); } }
    if (selected[543]) { mark = body.GetPosition();
    try { body.Write(uint16(6)); body.Write(uint8(x.IsEndRace ? 1 : 0)); }
    catch { Failure(mark, 6); } }
    if (selected[544]) { mark = body.GetPosition();
    try { body.Write(uint16(7)); body.Write(uint(x.LapTime)); }
    catch { Failure(mark, 7); } }
    if (selected[545]) { mark = body.GetPosition();
    try { body.Write(uint16(8)); body.Write(int(x.StuntsScore)); }
    catch { Failure(mark, 8); } }
    if (selected[546]) { mark = body.GetPosition();
    try { body.Write(uint16(9)); body.Write(uint(x.NbRespawns)); }
    catch { Failure(mark, 9); } }
    if (selected[547]) { mark = body.GetPosition();
    try { body.Write(uint16(10)); body.Write(uint(x.BlockId.Value)); }
    catch { Failure(mark, 10); } }
    if (selected[548]) { mark = body.GetPosition();
    try { body.Write(uint16(11)); body.Write(float(x.Speed)); }
    catch { Failure(mark, 11); } }
    if (selected[549]) { mark = body.GetPosition();
    try { body.Write(uint16(12)); body.Write(float(x.Distance)); }
    catch { Failure(mark, 12); } }
    if (selected[550]) { mark = body.GetPosition();
    try { body.Write(uint16(13)); body.Write(float(x.Damages)); }
    catch { Failure(mark, 13); } }
    if (selected[551]) { mark = body.GetPosition();
    try { body.Write(uint16(14)); body.Write(int(x.StuntFigure)); }
    catch { Failure(mark, 14); } }
    if (selected[552]) { mark = body.GetPosition();
    try { body.Write(uint16(15)); body.Write(uint(x.Angle)); }
    catch { Failure(mark, 15); } }
    if (selected[553]) { mark = body.GetPosition();
    try { body.Write(uint16(16)); body.Write(uint(x.Points)); }
    catch { Failure(mark, 16); } }
    if (selected[554]) { mark = body.GetPosition();
    try { body.Write(uint16(17)); body.Write(uint(x.Combo)); }
    catch { Failure(mark, 17); } }
    if (selected[555]) { mark = body.GetPosition();
    try { body.Write(uint16(18)); body.Write(uint8(x.IsStraight ? 1 : 0)); }
    catch { Failure(mark, 18); } }
    if (selected[556]) { mark = body.GetPosition();
    try { body.Write(uint16(19)); body.Write(uint8(x.IsReverse ? 1 : 0)); }
    catch { Failure(mark, 19); } }
    if (selected[557]) { mark = body.GetPosition();
    try { body.Write(uint16(20)); body.Write(uint8(x.IsMasterJump ? 1 : 0)); }
    catch { Failure(mark, 20); } }
    if (selected[558]) { mark = body.GetPosition();
    try { body.Write(uint16(21)); body.Write(float(x.Factor)); }
    catch { Failure(mark, 21); } }
    if (selected[559]) { mark = body.GetPosition();
    try { body.Write(uint16(22)); body.Write(uint8(x.PlayerWasSpawned ? 1 : 0)); }
    catch { Failure(mark, 22); } }
    if (selected[560]) { mark = body.GetPosition();
    try { body.Write(uint16(23)); body.Write(uint8(x.PlayerWasInLadderMatch ? 1 : 0)); }
    catch { Failure(mark, 23); } }
    if (selected[561]) { mark = body.GetPosition();
    try { if (x.Type == CTmRaceRulesEvent::EType::OnCommand && Reviewed("CTmRaceRulesEvent.CommandName", x.CommandName)) { body.Write(uint16(24)); Text(x.CommandName); } else Skip(24, Excluded); }
    catch { Failure(mark, 24); } }
    if (selected[562]) { mark = body.GetPosition();
    try { if (x.Type == CTmRaceRulesEvent::EType::OnCommand && Reviewed("CTmRaceRulesEvent.CommandName", x.CommandName)) { body.Write(uint16(25)); body.Write(uint8(x.CommandValueBoolean ? 1 : 0)); } else Skip(25, Excluded); }
    catch { Failure(mark, 25); } }
    if (selected[563]) { mark = body.GetPosition();
    try { if (x.Type == CTmRaceRulesEvent::EType::OnCommand && Reviewed("CTmRaceRulesEvent.CommandName", x.CommandName)) { body.Write(uint16(26)); body.Write(int(x.CommandValueInteger)); } else Skip(26, Excluded); }
    catch { Failure(mark, 26); } }
    if (selected[564]) { mark = body.GetPosition();
    try { if (x.Type == CTmRaceRulesEvent::EType::OnCommand && Reviewed("CTmRaceRulesEvent.CommandName", x.CommandName)) { body.Write(uint16(27)); body.Write(float(x.CommandValueReal)); } else Skip(27, Excluded); }
    catch { Failure(mark, 27); } }
    if (selected[565]) { mark = body.GetPosition();
    try { if (x.Type == CTmRaceRulesEvent::EType::OnCommand && Reviewed("CTmRaceRulesEvent.CommandName", x.CommandName)) { body.Write(uint16(28)); if (!Wide(x.CommandValueText)) { Failure(mark, 28, Unsupported); } } else Skip(28, Excluded); }
    catch { Failure(mark, 28); } }
    if (selected[194]) { try {
      Read_CTmRaceRulesPlayer(x.Player, path + ".Player", depth+1);
    } catch { Section(6, path + ".Player", Unreadable); } }
    if (selected[214]) { try {
      Read_CGamePlayerInfo(x.User, path + ".User", depth+1);
    } catch { Section(26, path + ".User", Unreadable); } }
  }

void Read_CGameManiaAppPlaygroundScriptEvent(CGameManiaAppPlaygroundScriptEvent@ x, const string &in path, uint depth) {
    if (!selected[202] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(14, path, Limit); return; }
    objects++;
    if (x is null) { Section(14, path, Missing); return; }
    if (x.Type == CGameManiaAppScriptEvent::EType::KeyPress || x.Type == CGameManiaAppScriptEvent::EType::ExternalCustomEvent) return;
    Section(14, path);
    uint64 mark;
    if (selected[566]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(int(x.Type)); }
    catch { Failure(mark, 1); } }
    if (selected[567]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); if (!Wide(x.PlaygroundScriptEventType)) { Failure(mark, 2, Unsupported); } }
    catch { Failure(mark, 2); } }
    if (selected[568]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); if (!Wide(x.CustomEventType)) { Failure(mark, 3, Unsupported); } }
    catch { Failure(mark, 3); } }
    if (selected[569]) { mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(int(x.MenuNavAction)); }
    catch { Failure(mark, 4); } }
    if (selected[570]) { mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(uint8(x.IsActionAutoRepeat ? 1 : 0)); }
    catch { Failure(mark, 5); } }
    if (selected[571]) { mark = body.GetPosition();
    try { body.Write(uint16(6)); if (!Wide(x.ChildModuleEventType)) { Failure(mark, 6, Unsupported); } }
    catch { Failure(mark, 6); } }
    if (selected[572]) { mark = body.GetPosition();
    try { body.Write(uint16(7)); if (!Wide(x.ParentModuleEventType)) { Failure(mark, 7, Unsupported); } }
    catch { Failure(mark, 7); } }
    if (selected[573]) { mark = body.GetPosition();
    try { if (Reviewed("CGameManiaAppPlaygroundScriptEvent.PlaygroundScriptEventType", x.PlaygroundScriptEventType)) { body.Write(uint16(8)); uint count = x.PlaygroundScriptEventData.Length;
      if (count > MaxItems) { Failure(mark, 8, Limit); }
      else {
        body.Write(count);
        for (uint j = 0; j < count && !Full(); j++) {
          if (!Wide(x.PlaygroundScriptEventData[j])) { Failure(mark, 8, Unsupported); break; }
        }
      } } else Skip(8, Excluded); }
    catch { Failure(mark, 8); } }
    if (selected[574]) { mark = body.GetPosition();
    try { if (Reviewed("CGameManiaAppPlaygroundScriptEvent.CustomEventType", x.CustomEventType)) { body.Write(uint16(9)); uint count = x.CustomEventData.Length;
      if (count > MaxItems) { Failure(mark, 9, Limit); }
      else {
        body.Write(count);
        for (uint j = 0; j < count && !Full(); j++) {
          if (!Wide(x.CustomEventData[j])) { Failure(mark, 9, Unsupported); break; }
        }
      } } else Skip(9, Excluded); }
    catch { Failure(mark, 9); } }
    if (selected[575]) { mark = body.GetPosition();
    try { if (Reviewed("CGameManiaAppPlaygroundScriptEvent.ChildModuleEventType", x.ChildModuleEventType)) { body.Write(uint16(10)); uint count = x.ChildModuleEventData.Length;
      if (count > MaxItems) { Failure(mark, 10, Limit); }
      else {
        body.Write(count);
        for (uint j = 0; j < count && !Full(); j++) {
          if (!Wide(x.ChildModuleEventData[j])) { Failure(mark, 10, Unsupported); break; }
        }
      } } else Skip(10, Excluded); }
    catch { Failure(mark, 10); } }
    if (selected[576]) { mark = body.GetPosition();
    try { if (Reviewed("CGameManiaAppPlaygroundScriptEvent.ParentModuleEventType", x.ParentModuleEventType)) { body.Write(uint16(11)); uint count = x.ParentModuleEventData.Length;
      if (count > MaxItems) { Failure(mark, 11, Limit); }
      else {
        body.Write(count);
        for (uint j = 0; j < count && !Full(); j++) {
          if (!Wide(x.ParentModuleEventData[j])) { Failure(mark, 11, Unsupported); break; }
        }
      } } else Skip(11, Excluded); }
    catch { Failure(mark, 11); } }
  }

void Read_CGameManialinkScriptEvent(CGameManialinkScriptEvent@ x, const string &in path, uint depth, bool pageVisible) {
    if (!selected[204] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(16, path, Limit); return; }
    objects++;
    if (x is null) { Section(16, path, Missing); return; }
    if (x.Type == CGameManialinkScriptEvent::EType::KeyPress) return;
    Section(16, path);
    uint64 mark;
    if (selected[577]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(int(x.Type)); }
    catch { Failure(mark, 1); } }
    if (selected[578]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); Text(x.ControlId); }
    catch { Failure(mark, 2); } }
    if (selected[579]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(int(x.MenuNavAction)); }
    catch { Failure(mark, 3); } }
    if (selected[580]) { mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(uint8(x.IsActionAutoRepeat ? 1 : 0)); }
    catch { Failure(mark, 4); } }
    if (selected[581]) { mark = body.GetPosition();
    try { body.Write(uint16(5)); if (!Wide(x.CustomEventType)) { Failure(mark, 5, Unsupported); } }
    catch { Failure(mark, 5); } }
    if (selected[582]) { mark = body.GetPosition();
    try { body.Write(uint16(6)); if (!Wide(x.PluginCustomEventType)) { Failure(mark, 6, Unsupported); } }
    catch { Failure(mark, 6); } }
    if (selected[583]) { mark = body.GetPosition();
    try { if (Reviewed("CGameManialinkScriptEvent.CustomEventType", x.CustomEventType)) { body.Write(uint16(7)); uint count = x.CustomEventData.Length;
      if (count > MaxItems) { Failure(mark, 7, Limit); }
      else {
        body.Write(count);
        for (uint j = 0; j < count && !Full(); j++) {
          if (!Wide(x.CustomEventData[j])) { Failure(mark, 7, Unsupported); break; }
        }
      } } else Skip(7, Excluded); }
    catch { Failure(mark, 7); } }
    if (selected[584]) { mark = body.GetPosition();
    try { if (Reviewed("CGameManialinkScriptEvent.PluginCustomEventType", x.PluginCustomEventType)) { body.Write(uint16(8)); uint count = x.PluginCustomEventData.Length;
      if (count > MaxItems) { Failure(mark, 8, Limit); }
      else {
        body.Write(count);
        for (uint j = 0; j < count && !Full(); j++) {
          if (!Wide(x.PluginCustomEventData[j])) { Failure(mark, 8, Unsupported); break; }
        }
      } } else Skip(8, Excluded); }
    catch { Failure(mark, 8); } }
    if (selected[232]) { try {
      if ((setup || results) && pageVisible && (setup || x.Type == CGameManialinkScriptEvent::EType::EntrySubmit)) {
      {
    auto candidate = cast<CGameManialinkEntry>(x.Control);
    if (candidate !is null) Read_CGameManialinkEntry(candidate, path + ".Control", depth+1);
    else Section(44, path + ".Control", x.Control is null ? Missing : WrongClass);
  }
    }
    } catch { Section(44, path + ".Control", Unreadable); } }
  }

void Read_CGameManiaAppScriptEvent(CGameManiaAppScriptEvent@ x, const string &in path, uint depth) {
    if (!selected[206] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(18, path, Limit); return; }
    objects++;
    if (x is null) { Section(18, path, Missing); return; }
    if (x.Type == CGameManiaAppScriptEvent::EType::KeyPress || x.Type == CGameManiaAppScriptEvent::EType::ExternalCustomEvent) return;
    Section(18, path);
    uint64 mark;
    if (selected[585]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(int(x.Type)); }
    catch { Failure(mark, 1); } }
    if (selected[586]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); if (!Wide(x.CustomEventType)) { Failure(mark, 2, Unsupported); } }
    catch { Failure(mark, 2); } }
    if (selected[587]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(int(x.MenuNavAction)); }
    catch { Failure(mark, 3); } }
    if (selected[588]) { mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(uint8(x.IsActionAutoRepeat ? 1 : 0)); }
    catch { Failure(mark, 4); } }
    if (selected[589]) { mark = body.GetPosition();
    try { body.Write(uint16(5)); if (!Wide(x.ChildModuleEventType)) { Failure(mark, 5, Unsupported); } }
    catch { Failure(mark, 5); } }
    if (selected[590]) { mark = body.GetPosition();
    try { body.Write(uint16(6)); if (!Wide(x.ParentModuleEventType)) { Failure(mark, 6, Unsupported); } }
    catch { Failure(mark, 6); } }
    if (selected[591]) { mark = body.GetPosition();
    try { if (Reviewed("CGameManiaAppScriptEvent.CustomEventType", x.CustomEventType)) { body.Write(uint16(7)); uint count = x.CustomEventData.Length;
      if (count > MaxItems) { Failure(mark, 7, Limit); }
      else {
        body.Write(count);
        for (uint j = 0; j < count && !Full(); j++) {
          if (!Wide(x.CustomEventData[j])) { Failure(mark, 7, Unsupported); break; }
        }
      } } else Skip(7, Excluded); }
    catch { Failure(mark, 7); } }
    if (selected[592]) { mark = body.GetPosition();
    try { if (Reviewed("CGameManiaAppScriptEvent.ChildModuleEventType", x.ChildModuleEventType)) { body.Write(uint16(8)); uint count = x.ChildModuleEventData.Length;
      if (count > MaxItems) { Failure(mark, 8, Limit); }
      else {
        body.Write(count);
        for (uint j = 0; j < count && !Full(); j++) {
          if (!Wide(x.ChildModuleEventData[j])) { Failure(mark, 8, Unsupported); break; }
        }
      } } else Skip(8, Excluded); }
    catch { Failure(mark, 8); } }
    if (selected[593]) { mark = body.GetPosition();
    try { if (Reviewed("CGameManiaAppScriptEvent.ParentModuleEventType", x.ParentModuleEventType)) { body.Write(uint16(9)); uint count = x.ParentModuleEventData.Length;
      if (count > MaxItems) { Failure(mark, 9, Limit); }
      else {
        body.Write(count);
        for (uint j = 0; j < count && !Full(); j++) {
          if (!Wide(x.ParentModuleEventData[j])) { Failure(mark, 9, Unsupported); break; }
        }
      } } else Skip(9, Excluded); }
    catch { Failure(mark, 9); } }
  }

void Read_CGameManialinkFrame(CGameManialinkFrame@ x, const string &in path, uint depth) {
    if (!selected[211] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(23, path, Limit); return; }
    objects++;
    if (x is null) { Section(23, path, Missing); return; }
    if (!x.Visible) return;
    Section(23, path);
    uint64 mark;
    if (selected[594]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); Text(x.ControlId); }
    catch { Failure(mark, 1); } }
    if (selected[595]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(uint8(x.Visible ? 1 : 0)); }
    catch { Failure(mark, 2); } }
    if (selected[596]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(uint8(x.IsFocused ? 1 : 0)); }
    catch { Failure(mark, 3); } }
    if (selected[211] || selected[232] || selected[366]) { try {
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
    } catch { Section(23, path + ".Controls", Unreadable); } }
  }

void Read_CTrackManiaRaceMultiLocal(CTrackManiaRaceMultiLocal@ x, const string &in path, uint depth) {
    if (!selected[213] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(25, path, Limit); return; }
    objects++;
    if (x is null) { Section(25, path, Missing); return; }
    Section(25, path);
    uint64 mark;
    if (selected[597]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(float(x.PlayerTimeLeft1)); }
    catch { Failure(mark, 1); } }
    if (selected[598]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(float(x.PlayerTimeLeft2)); }
    catch { Failure(mark, 2); } }
    if (selected[599]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(float(x.PlayerTimeLeft3)); }
    catch { Failure(mark, 3); } }
    if (selected[600]) { mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(float(x.PlayerTimeLeft4)); }
    catch { Failure(mark, 4); } }
    if (selected[601]) { mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(float(x.PlayerTimeLeft5)); }
    catch { Failure(mark, 5); } }
    if (selected[602]) { mark = body.GetPosition();
    try { body.Write(uint16(6)); body.Write(float(x.PlayerTimeLeft6)); }
    catch { Failure(mark, 6); } }
    if (selected[603]) { mark = body.GetPosition();
    try { body.Write(uint16(7)); body.Write(float(x.PlayerTimeLeft7)); }
    catch { Failure(mark, 7); } }
    if (selected[604]) { mark = body.GetPosition();
    try { body.Write(uint16(8)); body.Write(float(x.PlayerTimeLeft8)); }
    catch { Failure(mark, 8); } }
    if (selected[605]) { mark = body.GetPosition();
    try { body.Write(uint16(9)); if (!Wide(x.PlayerName1)) { Failure(mark, 9, Unsupported); } }
    catch { Failure(mark, 9); } }
    if (selected[606]) { mark = body.GetPosition();
    try { body.Write(uint16(10)); if (!Wide(x.PlayerName2)) { Failure(mark, 10, Unsupported); } }
    catch { Failure(mark, 10); } }
    if (selected[607]) { mark = body.GetPosition();
    try { body.Write(uint16(11)); if (!Wide(x.PlayerName3)) { Failure(mark, 11, Unsupported); } }
    catch { Failure(mark, 11); } }
    if (selected[608]) { mark = body.GetPosition();
    try { body.Write(uint16(12)); if (!Wide(x.PlayerName4)) { Failure(mark, 12, Unsupported); } }
    catch { Failure(mark, 12); } }
    if (selected[609]) { mark = body.GetPosition();
    try { body.Write(uint16(13)); if (!Wide(x.PlayerName5)) { Failure(mark, 13, Unsupported); } }
    catch { Failure(mark, 13); } }
    if (selected[610]) { mark = body.GetPosition();
    try { body.Write(uint16(14)); if (!Wide(x.PlayerName6)) { Failure(mark, 14, Unsupported); } }
    catch { Failure(mark, 14); } }
    if (selected[611]) { mark = body.GetPosition();
    try { body.Write(uint16(15)); if (!Wide(x.PlayerName7)) { Failure(mark, 15, Unsupported); } }
    catch { Failure(mark, 15); } }
    if (selected[612]) { mark = body.GetPosition();
    try { body.Write(uint16(16)); if (!Wide(x.PlayerName8)) { Failure(mark, 16, Unsupported); } }
    catch { Failure(mark, 16); } }
    if (selected[613]) { mark = body.GetPosition();
    try { body.Write(uint16(17)); Text(x.PlayerBestScore1); }
    catch { Failure(mark, 17); } }
    if (selected[614]) { mark = body.GetPosition();
    try { body.Write(uint16(18)); Text(x.PlayerBestScore2); }
    catch { Failure(mark, 18); } }
    if (selected[615]) { mark = body.GetPosition();
    try { body.Write(uint16(19)); Text(x.PlayerBestScore3); }
    catch { Failure(mark, 19); } }
    if (selected[616]) { mark = body.GetPosition();
    try { body.Write(uint16(20)); Text(x.PlayerBestScore4); }
    catch { Failure(mark, 20); } }
    if (selected[617]) { mark = body.GetPosition();
    try { body.Write(uint16(21)); Text(x.PlayerBestScore5); }
    catch { Failure(mark, 21); } }
    if (selected[618]) { mark = body.GetPosition();
    try { body.Write(uint16(22)); Text(x.PlayerBestScore6); }
    catch { Failure(mark, 22); } }
    if (selected[619]) { mark = body.GetPosition();
    try { body.Write(uint16(23)); Text(x.PlayerBestScore7); }
    catch { Failure(mark, 23); } }
    if (selected[620]) { mark = body.GetPosition();
    try { body.Write(uint16(24)); Text(x.PlayerBestScore8); }
    catch { Failure(mark, 24); } }
    if (selected[621]) { mark = body.GetPosition();
    try { body.Write(uint16(25)); body.Write(uint(x.PlayerGeneralPosition)); }
    catch { Failure(mark, 25); } }
    if (selected[216]) { try {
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
    } catch { Section(28, path + ".MultiLocalPlayerInfos", Unreadable); } }
  }

void Read_CGamePlayerInfo(CGamePlayerInfo@ x, const string &in path, uint depth) {
    if (!selected[214] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(26, path, Limit); return; }
    objects++;
    if (x is null) { Section(26, path, Missing); return; }
    Section(26, path);
    uint64 mark;
    if (selected[622]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(uint(x.Id.Value)); }
    catch { Failure(mark, 1); } }
    if (selected[623]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); if (!Wide(x.Name)) { Failure(mark, 2, Unsupported); } }
    catch { Failure(mark, 2); } }
    if (selected[624]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); Vector(x.Color); }
    catch { Failure(mark, 3); } }
    if (selected[625]) { mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(uint8(x.IsFakeUser ? 1 : 0)); }
    catch { Failure(mark, 4); } }
    if (selected[626]) { mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(uint(x.RequestedClan)); }
    catch { Failure(mark, 5); } }
    if (selected[627]) { mark = body.GetPosition();
    try { body.Write(uint16(6)); body.Write(uint8(x.RequestsSpectate ? 1 : 0)); }
    catch { Failure(mark, 6); } }
    if (selected[628]) { mark = body.GetPosition();
    try { body.Write(uint16(7)); body.Write(uint(x.PlaygroundTeamRequested)); }
    catch { Failure(mark, 7); } }
    if (selected[629]) { mark = body.GetPosition();
    try { body.Write(uint16(8)); body.Write(float(x.LightTrailLinearHue)); }
    catch { Failure(mark, 8); } }
    if (selected[630]) { mark = body.GetPosition();
    try { body.Write(uint16(9)); body.Write(uint(x.PlaygroundRoundNum)); }
    catch { Failure(mark, 9); } }
    if (selected[631]) { mark = body.GetPosition();
    try { body.Write(uint16(10)); Text(x.GameStateName); }
    catch { Failure(mark, 10); } }
    if (selected[632]) { mark = body.GetPosition();
    try { body.Write(uint16(11)); body.Write(int(x.PlayerType)); }
    catch { Failure(mark, 11); } }
    if (selected[633]) { mark = body.GetPosition();
    try { body.Write(uint16(12)); body.Write(uint(x.State)); }
    catch { Failure(mark, 12); } }
    if (selected[634]) { mark = body.GetPosition();
    try { body.Write(uint16(13)); body.Write(uint(x.ChallengeSequenceNumber)); }
    catch { Failure(mark, 13); } }
    if (selected[635]) { mark = body.GetPosition();
    try { body.Write(uint16(14)); body.Write(int(x.SpectatorMode)); }
    catch { Failure(mark, 14); } }
    if (selected[636]) { mark = body.GetPosition();
    try { body.Write(uint16(15)); body.Write(uint8(x.WishSpectator ? 1 : 0)); }
    catch { Failure(mark, 15); } }
    if (selected[637]) { mark = body.GetPosition();
    try { body.Write(uint16(16)); body.Write(uint8(x.ForcedSpectator ? 1 : 0)); }
    catch { Failure(mark, 16); } }
  }

void Read_CTrackManiaPlayerInfo(CTrackManiaPlayerInfo@ x, const string &in path, uint depth) {
    if (!selected[216] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(28, path, Limit); return; }
    objects++;
    if (x is null) { Section(28, path, Missing); return; }
    Section(28, path);
    uint64 mark;
    if (selected[638]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(uint(x.Id.Value)); }
    catch { Failure(mark, 1); } }
    if (selected[639]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); if (!Wide(x.Name)) { Failure(mark, 2, Unsupported); } }
    catch { Failure(mark, 2); } }
    if (selected[640]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(uint8(x.ReadyToGoNext ? 1 : 0)); }
    catch { Failure(mark, 3); } }
    if (selected[641]) { mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(uint(x.ReadyEnum)); }
    catch { Failure(mark, 4); } }
    if (selected[642]) { mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(int(x.PlayerType)); }
    catch { Failure(mark, 5); } }
    if (selected[643]) { mark = body.GetPosition();
    try { body.Write(uint16(6)); body.Write(uint(x.State)); }
    catch { Failure(mark, 6); } }
    if (selected[644]) { mark = body.GetPosition();
    try { body.Write(uint16(7)); body.Write(uint8(x.IsFakeUser ? 1 : 0)); }
    catch { Failure(mark, 7); } }
    if (selected[645]) { mark = body.GetPosition();
    try { body.Write(uint16(8)); body.Write(uint(x.PlaygroundRoundNum)); }
    catch { Failure(mark, 8); } }
    if (selected[646]) { mark = body.GetPosition();
    try { body.Write(uint16(9)); body.Write(uint(x.ChallengeSequenceNumber)); }
    catch { Failure(mark, 9); } }
  }

void Read_CGameCtnMenusManiaPlanet(CGameCtnMenusManiaPlanet@ x, const string &in path, uint depth) {
    if (!selected[217] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(29, path, Limit); return; }
    objects++;
    if (x is null) { Section(29, path, Missing); return; }
    Section(29, path);
    uint64 mark;
    if (selected[647]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(uint(x.HotSeatTime)); }
    catch { Failure(mark, 1); } }
    if (selected[648]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(uint(x.HotSeatTries)); }
    catch { Failure(mark, 2); } }
    if (selected[649]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(int(x.HotSeatGameMode)); }
    catch { Failure(mark, 3); } }
    if (selected[650]) { mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(uint8(x.SplitScreen_2Players ? 1 : 0)); }
    catch { Failure(mark, 4); } }
    if (selected[651]) { mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(uint8(x.SplitScreen_3Players ? 1 : 0)); }
    catch { Failure(mark, 5); } }
    if (selected[652]) { mark = body.GetPosition();
    try { body.Write(uint16(6)); body.Write(uint8(x.SplitScreen_4Players ? 1 : 0)); }
    catch { Failure(mark, 6); } }
    if (selected[653]) { mark = body.GetPosition();
    try { body.Write(uint16(7)); body.Write(uint8(x.SplitScreen_ScoreLeft ? 1 : 0)); }
    catch { Failure(mark, 7); } }
    if (selected[654]) { mark = body.GetPosition();
    try { body.Write(uint16(8)); body.Write(uint8(x.SplitScreen_ScoreMiddle ? 1 : 0)); }
    catch { Failure(mark, 8); } }
    if (selected[655]) { mark = body.GetPosition();
    try { body.Write(uint16(9)); body.Write(uint8(x.SplitScreen_ScoreRight ? 1 : 0)); }
    catch { Failure(mark, 9); } }
    if (selected[656]) { mark = body.GetPosition();
    try { body.Write(uint16(10)); body.Write(uint8(x.SplitScreen_SplitVertical ? 1 : 0)); }
    catch { Failure(mark, 10); } }
    if (selected[657]) { mark = body.GetPosition();
    try { body.Write(uint16(11)); body.Write(uint8(x.SplitScreen_SplitHorizontal ? 1 : 0)); }
    catch { Failure(mark, 11); } }
    if (selected[658]) { mark = body.GetPosition();
    try { body.Write(uint16(12)); body.Write(uint(x.MenuSplitScreenMode_TeamTime)); }
    catch { Failure(mark, 12); } }
    if (selected[659]) { mark = body.GetPosition();
    try { body.Write(uint16(13)); body.Write(uint(x.MenuSplitScreenMode_PartyTime)); }
    catch { Failure(mark, 13); } }
    if (selected[660]) { mark = body.GetPosition();
    try { body.Write(uint16(14)); body.Write(uint(x.MenuSplitScreenMode_CompetitionPoints)); }
    catch { Failure(mark, 14); } }
    if (selected[661]) { mark = body.GetPosition();
    try { body.Write(uint16(15)); body.Write(int(x.ChallengeDifficulty)); }
    catch { Failure(mark, 15); } }
    if (selected[662]) { mark = body.GetPosition();
    try { body.Write(uint16(16)); uint count = x.MenuMultiLocal_SetUsedPlayersCount.Length;
      if (count > MaxItems) { Failure(mark, 16, Limit); }
      else {
        body.Write(count);
        for (uint j = 0; j < count && !Full(); j++) {
          body.Write(uint8(x.MenuMultiLocal_SetUsedPlayersCount[j] ? 1 : 0));
        }
      } }
    catch { Failure(mark, 16); } }
    if (selected[663]) { mark = body.GetPosition();
    try { if (results || (setup && ProbeNameId.Length > 0 && x.Menus !is null && x.Menus.CurrentFrame is approvedFrame && VerifiedFocus(x.Menus))) { body.Write(uint16(17)); Text(x.SelectedName); } else Skip(17, Excluded); }
    catch { Failure(mark, 17); } }
    if (selected[664]) { mark = body.GetPosition();
    try { body.Write(uint16(18)); body.Write(uint(x.MenuChooseChallenge_ChallengesCount)); }
    catch { Failure(mark, 18); } }
    if (selected[665]) { mark = body.GetPosition();
    try { body.Write(uint16(19)); body.Write(uint8(x.MenuChooseChallenge_Flatten ? 1 : 0)); }
    catch { Failure(mark, 19); } }
    if (selected[666]) { mark = body.GetPosition();
    try { body.Write(uint16(20)); body.Write(uint8(x.MenuChooseChallenge_SortByName ? 1 : 0)); }
    catch { Failure(mark, 20); } }
    if (selected[667]) { mark = body.GetPosition();
    try { body.Write(uint16(21)); body.Write(uint8(x.MenuChooseChallenge_SortOrderAsc ? 1 : 0)); }
    catch { Failure(mark, 21); } }
    if (selected[668]) { mark = body.GetPosition();
    try { if (results) { body.Write(uint16(22)); if (!Wide(x.SelectedNickname)) { Failure(mark, 22, Unsupported); } } else Skip(22, Excluded); }
    catch { Failure(mark, 22); } }
    if (selected[220]) { try {
      if ((setup || results)) {
      Read_CGameMenu(x.Menus, path + ".Menus", depth+1);
    }
    } catch { Section(32, path + ".Menus", Unreadable); } }
    if (selected[220]) { try {
      if ((setup || results)) {
      Read_CGameMenu(x.InGameDialogs, path + ".InGameDialogs", depth+1);
    }
    } catch { Section(32, path + ".InGameDialogs", Unreadable); } }
    if (selected[224]) { try {
      if ((setup || results)) {
      Read_CGameManiaAppTitle(x.MenuCustom_CurrentManiaApp, path + ".MenuCustom_CurrentManiaApp", depth+1);
    }
    } catch { Section(36, path + ".MenuCustom_CurrentManiaApp", Unreadable); } }
    if (selected[230]) { try {
      if ((setup || results)) {
      Read_CGameManialinkScriptHandler(x.ManialinkScriptHandlerMenus, path + ".ManialinkScriptHandlerMenus", depth+1);
    }
    } catch { Section(42, path + ".ManialinkScriptHandlerMenus", Unreadable); } }
    if (selected[303]) { try {
      if (!setup) {
      Read_CGameCtnChallenge(x.CurGameChallenge, path + ".CurGameChallenge", depth+1);
    }
    } catch { Section(115, path + ".CurGameChallenge", Unreadable); } }
    if (selected[305]) { try {
      if (!setup) {
      Read_CGameCtnChallengeInfo(x.SelectedChallengeInfo, path + ".SelectedChallengeInfo", depth+1);
    }
    } catch { Section(117, path + ".SelectedChallengeInfo", Unreadable); } }
  }

void Read_CTrackManiaMenus(CTrackManiaMenus@ x, const string &in path, uint depth) {
    if (!selected[219] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(31, path, Limit); return; }
    objects++;
    if (x is null) { Section(31, path, Missing); return; }
    Section(31, path);
    uint64 mark;
    if (selected[669]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(uint(x.LastPage)); }
    catch { Failure(mark, 1); } }
    if (selected[670]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(int(x.Medal)); }
    catch { Failure(mark, 2); } }
    if (selected[671]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(uint(x.CampaignChallengeNumber)); }
    catch { Failure(mark, 3); } }
    if (selected[672]) { mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(uint(x.LastScore)); }
    catch { Failure(mark, 4); } }
    if (selected[673]) { mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(uint(x.LastRecord)); }
    catch { Failure(mark, 5); } }
    if (selected[674]) { mark = body.GetPosition();
    try { body.Write(uint16(6)); body.Write(int(x.NetworkGameMode)); }
    catch { Failure(mark, 6); } }
    if (selected[675]) { mark = body.GetPosition();
    try { body.Write(uint16(7)); if (!Wide(x.NetworkGameModeName)) { Failure(mark, 7, Unsupported); } }
    catch { Failure(mark, 7); } }
    if (selected[676]) { mark = body.GetPosition();
    try { body.Write(uint16(8)); body.Write(uint(x.MedalsCount)); }
    catch { Failure(mark, 8); } }
    if (selected[677]) { mark = body.GetPosition();
    try { body.Write(uint16(9)); body.Write(uint(x.MenuCampaignChallenges_Level)); }
    catch { Failure(mark, 9); } }
    if (selected[678]) { mark = body.GetPosition();
    try { body.Write(uint16(10)); body.Write(uint8(x.DialogChallengeResult_IsPaused ? 1 : 0)); }
    catch { Failure(mark, 10); } }
    if (selected[679]) { mark = body.GetPosition();
    try { body.Write(uint16(11)); body.Write(uint8(x.DialogChallengeResult_IsPlaying ? 1 : 0)); }
    catch { Failure(mark, 11); } }
  }

void Read_CGameMenu(CGameMenu@ x, const string &in path, uint depth) {
    if (!selected[220] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(32, path, Limit); return; }
    objects++;
    if (x is null) { Section(32, path, Missing); return; }
    if (x.CurrentFrame is null || !x.CurrentFrame.IsVisible || (!results && x.CurrentFrame !is approvedFrame)) return;
    Section(32, path);
    uint64 mark;
    if (selected[680]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); Text(x.IdName); }
    catch { Failure(mark, 1); } }
    if (selected[681]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(int(x.MenuOrder)); }
    catch { Failure(mark, 2); } }
    if (selected[682]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(uint8(x.EnableFrameStack ? 1 : 0)); }
    catch { Failure(mark, 3); } }
    if (selected[222]) { try {
      if ((setup || results)) {
      Read_CGameMenuFrame(x.CurrentFrame, path + ".CurrentFrame", depth+1);
    }
    } catch { Section(34, path + ".CurrentFrame", Unreadable); } }
    if (selected[234]) { try {
      if ((setup || results)) {
      {
    auto candidate = cast<CControlEntry>(x.CurrentFocusedControl);
    if (candidate !is null) Read_CControlEntry(candidate, path + ".CurrentFocusedControl", depth+1);
    else Section(46, path + ".CurrentFocusedControl", x.CurrentFocusedControl is null ? Missing : WrongClass);
  }
    }
    } catch { Section(46, path + ".CurrentFocusedControl", Unreadable); } }
  }

void Read_CGameMenuFrame(CGameMenuFrame@ x, const string &in path, uint depth) {
    if (!selected[222] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(34, path, Limit); return; }
    objects++;
    if (x is null) { Section(34, path, Missing); return; }
    Section(34, path);
    uint64 mark;
    if (selected[683]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); Text(x.IdName); }
    catch { Failure(mark, 1); } }
    if (selected[684]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(uint8(x.IsVisible ? 1 : 0)); }
    catch { Failure(mark, 2); } }
    if (selected[685]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(uint8(x.IsFocused ? 1 : 0)); }
    catch { Failure(mark, 3); } }
    if (selected[686]) { mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(uint8(x.IsSelected ? 1 : 0)); }
    catch { Failure(mark, 4); } }
    if (selected[234] || selected[367] || selected[356]) { try {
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
    } catch { Section(46, path + ".Childs", Unreadable); } }
  }

void Queue_CGameManiaAppTitle(CGameManiaAppTitle@ x, const string &in path, uint depth = 0) {
    if (!selected[206]) return;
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
    if (!selected[204] || x is null) return;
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
    if (!selected[224] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(36, path, Limit); return; }
    objects++;
    if (x is null) { Section(36, path, Missing); return; }
    Section(36, path);
    uint64 mark;
    if (selected[687]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(int(x.Now)); }
    catch { Failure(mark, 1); } }
    if (selected[688]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(uint8(x.IsVisible ? 1 : 0)); }
    catch { Failure(mark, 2); } }
    if (selected[689]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(uint8(x.LoadingScreenRequireKeyPressed ? 1 : 0)); }
    catch { Failure(mark, 3); } }
    if (selected[690]) { mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(uint8(x.EnableMenuNavigationInputs ? 1 : 0)); }
    catch { Failure(mark, 4); } }
    Queue_CGameManiaAppTitle(x, path, depth);
    if (selected[226]) { try {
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
    } catch { Section(38, path + ".UILayers", Unreadable); } }
  }

void Read_CGameUILayer(CGameUILayer@ x, const string &in path, uint depth) {
    if (!selected[226] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(38, path, Limit); return; }
    objects++;
    if (x is null) { Section(38, path, Missing); return; }
    if (!x.IsVisible) return;
    Section(38, path);
    uint64 mark;
    if (selected[691]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(uint8(x.IsVisible ? 1 : 0)); }
    catch { Failure(mark, 1); } }
    if (selected[692]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(uint8(x.AnimInProgress ? 1 : 0)); }
    catch { Failure(mark, 2); } }
    if (selected[693]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(int(x.Type)); }
    catch { Failure(mark, 3); } }
    if (selected[694]) { mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(int(x.InAnimation)); }
    catch { Failure(mark, 4); } }
    if (selected[695]) { mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(int(x.OutAnimation)); }
    catch { Failure(mark, 5); } }
    if (selected[696]) { mark = body.GetPosition();
    try { body.Write(uint16(6)); body.Write(int(x.InOutAnimation)); }
    catch { Failure(mark, 6); } }
    if (selected[697]) { mark = body.GetPosition();
    try { body.Write(uint16(7)); Text(x.AttachId); }
    catch { Failure(mark, 7); } }
    if (selected[228]) { try {
      if ((setup || results)) {
      Read_CGameManialinkPage(x.LocalPage, path + ".LocalPage", depth+1);
    }
    } catch { Section(40, path + ".LocalPage", Unreadable); } }
  }

void Read_CGameManialinkPage(CGameManialinkPage@ x, const string &in path, uint depth) {
    if (!selected[228] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(40, path, Limit); return; }
    objects++;
    if (x is null) { Section(40, path, Missing); return; }
    bool pageVisible = false;
    try { auto sourceHandler = x.ScriptHandler;
      pageVisible = sourceHandler is null || sourceHandler.PageIsVisible; }
    catch { pageVisible = false; }
    Section(40, path);
    uint64 mark;
    if (selected[698]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); Text(x.IdName); }
    catch { Failure(mark, 1); } }
    if (selected[699]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(uint8(x.LinksInhibited ? 1 : 0)); }
    catch { Failure(mark, 2); } }
    if (selected[211]) { try {
      if ((setup || results) && pageVisible) {
      Read_CGameManialinkFrame(x.MainFrame, path + ".MainFrame", depth+1);
    }
    } catch { Section(23, path + ".MainFrame", Unreadable); } }
    if (selected[230]) { try {
      Read_CGameManialinkScriptHandler(x.ScriptHandler, path + ".ScriptHandler", depth+1);
    } catch { Section(42, path + ".ScriptHandler", Unreadable); } }
  }

void Queue_CGameManialinkScriptHandler(CGameManialinkScriptHandler@ x, const string &in path, uint depth = 0) {
    if (!selected[204]) return;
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
    if (!selected[230] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(42, path, Limit); return; }
    objects++;
    if (x is null) { Section(42, path, Missing); return; }
    Section(42, path);
    uint64 mark;
    if (selected[700]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(uint8(x.PageIsVisible ? 1 : 0)); }
    catch { Failure(mark, 1); } }
    if (selected[701]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(uint(x.Now)); }
    catch { Failure(mark, 2); } }
    if (selected[702]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(uint(x.Period)); }
    catch { Failure(mark, 3); } }
    if (selected[703]) { mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(uint(x.CurrentTime)); }
    catch { Failure(mark, 4); } }
    if (selected[704]) { mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(uint8(x.EnableMenuNavigationInputs ? 1 : 0)); }
    catch { Failure(mark, 5); } }
    if (selected[705]) { mark = body.GetPosition();
    try { body.Write(uint16(6)); body.Write(uint8(x.IsMenuNavigationForeground ? 1 : 0)); }
    catch { Failure(mark, 6); } }
    if (selected[706]) { mark = body.GetPosition();
    try { body.Write(uint16(7)); body.Write(uint8(x.Dbg_WarnOnDroppedEvents ? 1 : 0)); }
    catch { Failure(mark, 7); } }
    Queue_CGameManialinkScriptHandler(x, path, depth);
    if (selected[228]) { try {
      if ((setup || results) && !path.EndsWith(".ScriptHandler") && x.PageIsVisible) {
      Read_CGameManialinkPage(x.Page, path + ".Page", depth+1);
    }
    } catch { Section(40, path + ".Page", Unreadable); } }
  }

void Read_CGameManialinkEntry(CGameManialinkEntry@ x, const string &in path, uint depth) {
    if (!selected[232] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(44, path, Limit); return; }
    objects++;
    if (x is null) { Section(44, path, Missing); return; }
    if ((!setup && !results) || !VisibleEntry(x)) return;
    Section(44, path);
    uint64 mark;
    if (selected[707]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); Text(x.ControlId); }
    catch { Failure(mark, 1); } }
    if (selected[708]) { mark = body.GetPosition();
    try { if ((ProbeNameId.Length > 0 && x.ControlId == ProbeNameId) || (results && Initials(x.Value))) { body.Write(uint16(2)); if (!Wide(x.Value)) { Failure(mark, 2, Unsupported); } } else Skip(2, Excluded); }
    catch { Failure(mark, 2); } }
    if (selected[709]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(int(x.TextFormat)); }
    catch { Failure(mark, 3); } }
    if (selected[710]) { mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(uint8(x.Visible ? 1 : 0)); }
    catch { Failure(mark, 4); } }
    if (selected[711]) { mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(uint8(x.IsFocused ? 1 : 0)); }
    catch { Failure(mark, 5); } }
    if (selected[712]) { mark = body.GetPosition();
    try { body.Write(uint16(6)); body.Write(int(x.MaxLine)); }
    catch { Failure(mark, 6); } }
    if (selected[234]) { try {
      if ((setup || results)) {
      {
    auto candidate = cast<CControlEntry>(x.Control);
    if (candidate !is null) Read_CControlEntry(candidate, path + ".Control", depth+1);
    else Section(46, path + ".Control", x.Control is null ? Missing : WrongClass);
  }
    }
    } catch { Section(46, path + ".Control", Unreadable); } }
  }

void Read_CControlEntry(CControlEntry@ x, const string &in path, uint depth) {
    if (!selected[234] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(46, path, Limit); return; }
    objects++;
    if (x is null) { Section(46, path, Missing); return; }
    if ((!setup && !results) || x.IsPassword || x.IsNewPassword || !x.IsVisible) return;
    Section(46, path);
    uint64 mark;
    if (selected[713]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); Text(x.IdName); }
    catch { Failure(mark, 1); } }
    if (selected[714]) { mark = body.GetPosition();
    try { if ((ProbeNameId.Length > 0 && x.IdName == ProbeNameId) || (results && Initials(x.String))) { body.Write(uint16(2)); if (!Wide(x.String)) { Failure(mark, 2, Unsupported); } } else Skip(2, Excluded); }
    catch { Failure(mark, 2); } }
    if (selected[715]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(int(x.Type)); }
    catch { Failure(mark, 3); } }
    if (selected[716]) { mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(uint(x.MaxLength)); }
    catch { Failure(mark, 4); } }
    if (selected[717]) { mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(int(x.MaxLine)); }
    catch { Failure(mark, 5); } }
    if (selected[718]) { mark = body.GetPosition();
    try { body.Write(uint16(6)); body.Write(int(x.TextMode)); }
    catch { Failure(mark, 6); } }
    if (selected[719]) { mark = body.GetPosition();
    try { body.Write(uint16(7)); body.Write(uint8(x.IsFocused ? 1 : 0)); }
    catch { Failure(mark, 7); } }
    if (selected[720]) { mark = body.GetPosition();
    try { body.Write(uint16(8)); body.Write(uint8(x.IsReadOnly ? 1 : 0)); }
    catch { Failure(mark, 8); } }
    if (selected[721]) { mark = body.GetPosition();
    try { body.Write(uint16(9)); body.Write(uint8(x.IsVisible ? 1 : 0)); }
    catch { Failure(mark, 9); } }
    if (selected[722]) { mark = body.GetPosition();
    try { body.Write(uint16(10)); body.Write(uint8(x.ValidateOnLostFocus ? 1 : 0)); }
    catch { Failure(mark, 10); } }
  }

void Read_CGameTeamProfile(CGameTeamProfile@ x, const string &in path, uint depth) {
    if (!selected[236] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(48, path, Limit); return; }
    objects++;
    if (x is null) { Section(48, path, Missing); return; }
    Section(48, path);
    uint64 mark;
    if (selected[723]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); if (!Wide(x.Name)) { Failure(mark, 1, Unsupported); } }
    catch { Failure(mark, 1); } }
    if (selected[724]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(float(x.ColorLinearHuePrimary)); }
    catch { Failure(mark, 2); } }
    if (selected[725]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); Vector(x.ColorPrimaryAsColor); }
    catch { Failure(mark, 3); } }
    if (selected[726]) { mark = body.GetPosition();
    try { body.Write(uint16(4)); Vector(x.ColorPrimary); }
    catch { Failure(mark, 4); } }
    if (selected[727]) { mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(float(x.ColorLinearHueSecondary)); }
    catch { Failure(mark, 5); } }
    if (selected[728]) { mark = body.GetPosition();
    try { body.Write(uint16(6)); Vector(x.ColorSecondaryAsColor); }
    catch { Failure(mark, 6); } }
    if (selected[729]) { mark = body.GetPosition();
    try { body.Write(uint16(7)); Vector(x.ColorSecondary); }
    catch { Failure(mark, 7); } }
    if (selected[730]) { mark = body.GetPosition();
    try { body.Write(uint16(8)); if (!Wide(x.ColorText)) { Failure(mark, 8, Unsupported); } }
    catch { Failure(mark, 8); } }
    if (selected[731]) { mark = body.GetPosition();
    try { body.Write(uint16(9)); if (!Wide(x.ColorizedName)) { Failure(mark, 9, Unsupported); } }
    catch { Failure(mark, 9); } }
  }

void Read_CTrackMania(CGameManiaPlanet@ x, const string &in path, uint depth) {
    if (!selected[238] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(50, path, Limit); return; }
    objects++;
    if (x is null) { Section(50, path, Missing); return; }
    Section(50, path);
    uint64 mark;
    if (selected[732]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(uint8(x.Operation_InProgress ? 1 : 0)); }
    catch { Failure(mark, 1); } }
    if (selected[733]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(int(x.VehicleCollectionId)); }
    catch { Failure(mark, 2); } }
    if (selected[734]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(uint8(x.CanModifyWithoutInvalidate ? 1 : 0)); }
    catch { Failure(mark, 3); } }
    if (selected[213] || selected[240] || selected[255] || selected[352] || selected[370]) { try {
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
    } catch { Section(25, path + ".CurrentPlayground", Unreadable); } }
    if (selected[242]) { try {
      if (!setup) {
      {
    auto candidate = cast<CTrackManiaNetwork>(x.Network);
    if (candidate !is null) Read_CTrackManiaNetwork(candidate, path + ".Network", depth+1);
    else Section(54, path + ".Network", x.Network is null ? Missing : WrongClass);
  }
    }
    } catch { Section(54, path + ".Network", Unreadable); } }
    if (selected[244] || selected[254]) { try {
      if (!setup) {
      Read_CGamePlaygroundScript(x.PlaygroundScript, path + ".PlaygroundScript", depth+1);
{
    auto candidate = cast<CTrackManiaRaceRules>(x.PlaygroundScript);
    if (candidate !is null) Read_CTrackManiaRaceRules(candidate, path + ".PlaygroundScript", depth+1);
    else Section(66, path + ".PlaygroundScript", x.PlaygroundScript is null ? Missing : WrongClass);
  }
    }
    } catch { Section(56, path + ".PlaygroundScript", Unreadable); } }
    if (selected[220]) { try {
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
    } catch { Section(32, path + ".ActiveMenus", Unreadable); } }
    if (selected[250]) { try {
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
    } catch { Section(62, path + ".MatchSettings", Unreadable); } }
    if (selected[280]) { try {
      if (!setup) {
      Read_CGameCamera(x.GameCamera, path + ".GameCamera", depth+1);
    }
    } catch { Section(92, path + ".GameCamera", Unreadable); } }
    if (selected[287]) { try {
      if (!setup) {
      Read_CGameOfficialRecord(x.CurrentOfficialRecord, path + ".CurrentOfficialRecord", depth+1);
    }
    } catch { Section(99, path + ".CurrentOfficialRecord", Unreadable); } }
    if (selected[303]) { try {
      if (!setup) {
      Read_CGameCtnChallenge(x.Challenge, path + ".Challenge", depth+1);
    }
    } catch { Section(115, path + ".Challenge", Unreadable); } }
    if (selected[309]) { try {
      if (!setup && mapActive && !setup) {
      Read_CGameCtnCampaign(x.CurrentCampaign, path + ".CurrentCampaign", depth+1);
    }
    } catch { Section(121, path + ".CurrentCampaign", Unreadable); } }
    if (selected[217] || selected[219]) { try {
      Read_CGameCtnMenusManiaPlanet(x.MenuManager, path + ".MenuManager", depth+1);
{
    auto candidate = cast<CTrackManiaMenus>(x.MenuManager);
    if (candidate !is null) Read_CTrackManiaMenus(candidate, path + ".MenuManager", depth+1);
    else Section(31, path + ".MenuManager", x.MenuManager is null ? Missing : WrongClass);
  }
    } catch { Section(29, path + ".MenuManager", Unreadable); } }
  }

void Read_CGamePlayground(CGamePlayground@ x, const string &in path, uint depth) {
    if (!selected[240] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(52, path, Limit); return; }
    objects++;
    if (x is null) { Section(52, path, Missing); return; }
    Section(52, path);
    uint64 mark;
    if (selected[735]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(uint(x.Id.Value)); }
    catch { Failure(mark, 1); } }
    if (selected[736]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); Text(x.IdName); }
    catch { Failure(mark, 2); } }
    if (selected[737]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(uint8(x.GameTerminals_IsBlackOut ? 1 : 0)); }
    catch { Failure(mark, 3); } }
    if (selected[738]) { mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(uint8(x.GameTerminals_BlackOut_Auto2dVr ? 1 : 0)); }
    catch { Failure(mark, 4); } }
    if (selected[189] || selected[350]) { try {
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
    } catch { Section(1, path + ".Players", Unreadable); } }
    if (selected[266]) { try {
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
    } catch { Section(78, path + ".GameTerminals", Unreadable); } }
    if (selected[260]) { try {
      Read_CGameAnalyzer(x.Analyzer, path + ".Analyzer", depth+1);
    } catch { Section(72, path + ".Analyzer", Unreadable); } }
    if (selected[268] || selected[354]) { try {
      {
    auto candidate = cast<CTrackManiaRaceInterface>(x.Interface);
    if (candidate !is null) Read_CTrackManiaRaceInterface(candidate, path + ".Interface", depth+1);
    else Section(80, path + ".Interface", x.Interface is null ? Missing : WrongClass);
  }
Read_CGamePlaygroundInterface(x.Interface, path + ".Interface", depth+1);
    } catch { Section(80, path + ".Interface", Unreadable); } }
    if (selected[275]) { try {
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
    } catch { Section(87, path + ".UIConfigs", Unreadable); } }
    if (selected[300]) { try {
      Read_CGameCtnReplayRecord(x.ReplayRecord, path + ".ReplayRecord", depth+1);
    } catch { Section(112, path + ".ReplayRecord", Unreadable); } }
    if (selected[300]) { try {
      Read_CGameCtnReplayRecord(x.PrevReplayRecord, path + ".PrevReplayRecord", depth+1);
    } catch { Section(112, path + ".PrevReplayRecord", Unreadable); } }
  }

void Read_CTrackManiaNetwork(CTrackManiaNetwork@ x, const string &in path, uint depth) {
    if (!selected[242] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(54, path, Limit); return; }
    objects++;
    if (x is null) { Section(54, path, Missing); return; }
    Section(54, path);
    uint64 mark;
    if (selected[739]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(uint(x.NextChallengeIndex)); }
    catch { Failure(mark, 1); } }
    if (selected[740]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(uint8(x.Spectator ? 1 : 0)); }
    catch { Failure(mark, 2); } }
    if (selected[741]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(uint8(x.IsMultiInternet ? 1 : 0)); }
    catch { Failure(mark, 3); } }
    if (selected[742]) { mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(uint8(x.IsEnabled ? 1 : 0)); }
    catch { Failure(mark, 4); } }
    if (selected[743]) { mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(uint8(x.IsServer ? 1 : 0)); }
    catch { Failure(mark, 5); } }
    if (selected[744]) { mark = body.GetPosition();
    try { body.Write(uint16(6)); body.Write(int(x.LatestGamePing)); }
    catch { Failure(mark, 6); } }
    if (selected[745]) { mark = body.GetPosition();
    try { body.Write(uint16(7)); body.Write(int(x.LatestHumanPing)); }
    catch { Failure(mark, 7); } }
    if (selected[746]) { mark = body.GetPosition();
    try { body.Write(uint16(8)); body.Write(float(x.LatestEpsilon)); }
    catch { Failure(mark, 8); } }
    if (selected[747]) { mark = body.GetPosition();
    try { body.Write(uint16(9)); body.Write(float(x.SmoothedEpsilon)); }
    catch { Failure(mark, 9); } }
    if (selected[748]) { mark = body.GetPosition();
    try { body.Write(uint16(10)); body.Write(float(x.PacketLossRate)); }
    catch { Failure(mark, 10); } }
    if (selected[749]) { mark = body.GetPosition();
    try { body.Write(uint16(11)); body.Write(uint8(x.CurrentRaceIsValid ? 1 : 0)); }
    catch { Failure(mark, 11); } }
    if (selected[750]) { mark = body.GetPosition();
    try { body.Write(uint16(12)); body.Write(uint8(x.ForceEndRound ? 1 : 0)); }
    catch { Failure(mark, 12); } }
    if (selected[751]) { mark = body.GetPosition();
    try { body.Write(uint16(13)); body.Write(uint(x.WaitTimeBeforeTwoValidations)); }
    catch { Failure(mark, 13); } }
    if (selected[752]) { mark = body.GetPosition();
    try { body.Write(uint16(14)); body.Write(uint8(x.InGetReplaysMode ? 1 : 0)); }
    catch { Failure(mark, 14); } }
    if (selected[753]) { mark = body.GetPosition();
    try { body.Write(uint16(15)); body.Write(uint8(x.IsInRefereeMode ? 1 : 0)); }
    catch { Failure(mark, 15); } }
    if (selected[754]) { mark = body.GetPosition();
    try { body.Write(uint16(16)); body.Write(int(x.ValidationMode)); }
    catch { Failure(mark, 16); } }
    if (selected[216]) { try {
      Read_CTrackManiaPlayerInfo(x.PlayerInfo, path + ".PlayerInfo", depth+1);
    } catch { Section(28, path + ".PlayerInfo", Unreadable); } }
    if (selected[248]) { try {
      Read_CGamePlaygroundClientScriptAPI(x.PlaygroundClientScriptAPI, path + ".PlaygroundClientScriptAPI", depth+1);
    } catch { Section(60, path + ".PlaygroundClientScriptAPI", Unreadable); } }
    if (selected[252]) { try {
      {
    auto candidate = cast<CTrackManiaNetworkServerInfo>(x.ServerInfo);
    if (candidate !is null) Read_CTrackManiaNetworkServerInfo(candidate, path + ".ServerInfo", depth+1);
    else Section(64, path + ".ServerInfo", x.ServerInfo is null ? Missing : WrongClass);
  }
    } catch { Section(64, path + ".ServerInfo", Unreadable); } }
    if (selected[254]) { try {
      Read_CTrackManiaRaceRules(x.TmRaceRules, path + ".TmRaceRules", depth+1);
    } catch { Section(66, path + ".TmRaceRules", Unreadable); } }
    if (selected[269]) { try {
      Read_CGameScriptHandlerPlaygroundInterface(x.PlaygroundInterfaceScriptHandler, path + ".PlaygroundInterfaceScriptHandler", depth+1);
    } catch { Section(81, path + ".PlaygroundInterfaceScriptHandler", Unreadable); } }
    if (selected[271]) { try {
      Read_CGameManiaAppPlayground(x.ClientManiaAppPlayground, path + ".ClientManiaAppPlayground", depth+1);
    } catch { Section(83, path + ".ClientManiaAppPlayground", Unreadable); } }
    if (selected[273]) { try {
      Read_CGamePlaygroundUIConfigMgr(x.UIConfigMgr, path + ".UIConfigMgr", depth+1);
    } catch { Section(85, path + ".UIConfigMgr", Unreadable); } }
  }

void Read_CGamePlaygroundScript(CGamePlaygroundScript@ x, const string &in path, uint depth) {
    if (!selected[244] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(56, path, Limit); return; }
    objects++;
    if (x is null) { Section(56, path, Missing); return; }
    Section(56, path);
    uint64 mark;
    if (selected[755]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(uint(x.Id.Value)); }
    catch { Failure(mark, 1); } }
    if (selected[756]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); Text(x.IdName); }
    catch { Failure(mark, 2); } }
    if (selected[757]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); if (!Wide(x.ModeStatusMessage)) { Failure(mark, 3, Unsupported); } }
    catch { Failure(mark, 3); } }
    if (selected[758]) { mark = body.GetPosition();
    try { body.Write(uint16(4)); if (!Wide(x.ServerModeName)) { Failure(mark, 4, Unsupported); } }
    catch { Failure(mark, 4); } }
    if (selected[759]) { mark = body.GetPosition();
    try { body.Write(uint16(5)); if (!Wide(x.MapName)) { Failure(mark, 5, Unsupported); } }
    catch { Failure(mark, 5); } }
    if (selected[760]) { mark = body.GetPosition();
    try { body.Write(uint16(6)); if (!Wide(x.MapPlayerModelName)) { Failure(mark, 6, Unsupported); } }
    catch { Failure(mark, 6); } }
    if (selected[761]) { mark = body.GetPosition();
    try { body.Write(uint16(7)); body.Write(uint(x.Now)); }
    catch { Failure(mark, 7); } }
    if (selected[762]) { mark = body.GetPosition();
    try { body.Write(uint16(8)); body.Write(uint(x.Period)); }
    catch { Failure(mark, 8); } }
    if (selected[763]) { mark = body.GetPosition();
    try { body.Write(uint16(9)); body.Write(uint8(x.MatchEndRequested ? 1 : 0)); }
    catch { Failure(mark, 9); } }
    if (selected[764]) { mark = body.GetPosition();
    try { body.Write(uint16(10)); body.Write(uint8(x.ServerShutdownRequested ? 1 : 0)); }
    catch { Failure(mark, 10); } }
    if (selected[765]) { mark = body.GetPosition();
    try { body.Write(uint16(11)); body.Write(uint8(x.MapLoaded ? 1 : 0)); }
    catch { Failure(mark, 11); } }
    if (selected[766]) { mark = body.GetPosition();
    try { body.Write(uint16(12)); body.Write(uint(x.NextMapIndex)); }
    catch { Failure(mark, 12); } }
    if (selected[767]) { mark = body.GetPosition();
    try { body.Write(uint16(13)); body.Write(uint8(x.Solo_NewRecordSequenceInProgress ? 1 : 0)); }
    catch { Failure(mark, 13); } }
    if (selected[768]) { mark = body.GetPosition();
    try { body.Write(uint16(14)); body.Write(uint(x.Users_EdNbFakeUsers)); }
    catch { Failure(mark, 14); } }
    if (selected[769]) { mark = body.GetPosition();
    try { body.Write(uint16(15)); body.Write(uint8(x.UseMinimap ? 1 : 0)); }
    catch { Failure(mark, 15); } }
    if (selected[770]) { mark = body.GetPosition();
    try { body.Write(uint16(16)); body.Write(uint8(x.Replay_AutoStart ? 1 : 0)); }
    catch { Failure(mark, 16); } }
    if (selected[214]) { try {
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
    } catch { Section(26, path + ".Users", Unreadable); } }
    if (selected[236]) { try {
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
    } catch { Section(48, path + ".Teams", Unreadable); } }
    if (selected[246]) { try {
      if (mapActive && mapOffset == 0) {
      Read_CPlugFileTextScript(x.Script, path + ".Script", depth+1);
    }
    } catch { Section(58, path + ".Script", Unreadable); } }
    if (selected[273]) { try {
      Read_CGamePlaygroundUIConfigMgr(x.UIManager, path + ".UIManager", depth+1);
    } catch { Section(85, path + ".UIManager", Unreadable); } }
    if (selected[303]) { try {
      Read_CGameCtnChallenge(x.Map, path + ".Map", depth+1);
    } catch { Section(115, path + ".Map", Unreadable); } }
    if (selected[305]) { try {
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
    } catch { Section(117, path + ".MapList", Unreadable); } }
  }

void Read_CPlugFileTextScript(CPlugFileTextScript@ x, const string &in path, uint depth) {
    if (!selected[246] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(58, path, Limit); return; }
    objects++;
    if (x is null) { Section(58, path, Missing); return; }
    Section(58, path);
    uint64 mark;
    if (selected[771]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(uint(x.Id.Value)); }
    catch { Failure(mark, 1); } }
    if (selected[772]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); Text(x.IdName); }
    catch { Failure(mark, 2); } }
  }

void Read_CGamePlaygroundClientScriptAPI(CGamePlaygroundClientScriptAPI@ x, const string &in path, uint depth) {
    if (!selected[248] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(60, path, Limit); return; }
    objects++;
    if (x is null) { Section(60, path, Missing); return; }
    Section(60, path);
    uint64 mark;
    if (selected[773]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(int(x.GameTime)); }
    catch { Failure(mark, 1); } }
    if (selected[774]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(uint8(x.IsSpectator ? 1 : 0)); }
    catch { Failure(mark, 2); } }
    if (selected[775]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(uint8(x.IsSpectatorClient ? 1 : 0)); }
    catch { Failure(mark, 3); } }
    if (selected[776]) { mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(uint8(x.UseClans ? 1 : 0)); }
    catch { Failure(mark, 4); } }
    if (selected[777]) { mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(uint8(x.UseForcedClans ? 1 : 0)); }
    catch { Failure(mark, 5); } }
    if (selected[778]) { mark = body.GetPosition();
    try { body.Write(uint16(6)); body.Write(uint8(x.IsLoadingScreen ? 1 : 0)); }
    catch { Failure(mark, 6); } }
    if (selected[779]) { mark = body.GetPosition();
    try { body.Write(uint16(7)); body.Write(uint8(x.DisablePlayingStateTracking ? 1 : 0)); }
    catch { Failure(mark, 7); } }
    if (selected[214]) { try {
      Read_CGamePlayerInfo(x.LocalUser, path + ".LocalUser", depth+1);
    } catch { Section(26, path + ".LocalUser", Unreadable); } }
    if (selected[236]) { try {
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
    } catch { Section(48, path + ".Teams", Unreadable); } }
    if (selected[275]) { try {
      Read_CGamePlaygroundUIConfig(x.UI, path + ".UI", depth+1);
    } catch { Section(87, path + ".UI", Unreadable); } }
    if (selected[303]) { try {
      Read_CGameCtnChallenge(x.Map, path + ".Map", depth+1);
    } catch { Section(115, path + ".Map", Unreadable); } }
  }

void Read_CTrackManiaMatchSettings(CTrackManiaMatchSettings@ x, const string &in path, uint depth) {
    if (!selected[250] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(62, path, Limit); return; }
    objects++;
    if (x is null) { Section(62, path, Missing); return; }
    Section(62, path);
    uint64 mark;
    if (selected[780]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(uint8(x.IsSolo ? 1 : 0)); }
    catch { Failure(mark, 1); } }
    if (selected[781]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(uint8(x.IsHotSeat ? 1 : 0)); }
    catch { Failure(mark, 2); } }
    if (selected[782]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(uint8(x.IsLan ? 1 : 0)); }
    catch { Failure(mark, 3); } }
    if (selected[783]) { mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(uint8(x.IsInternet ? 1 : 0)); }
    catch { Failure(mark, 4); } }
    if (selected[784]) { mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(uint8(x.Selected ? 1 : 0)); }
    catch { Failure(mark, 5); } }
    if (selected[785]) { mark = body.GetPosition();
    try { body.Write(uint16(6)); body.Write(uint(x.SortIndex)); }
    catch { Failure(mark, 6); } }
    if (selected[786]) { mark = body.GetPosition();
    try { body.Write(uint16(7)); body.Write(uint8(x.RandomMapOrder ? 1 : 0)); }
    catch { Failure(mark, 7); } }
    if (selected[787]) { mark = body.GetPosition();
    try { body.Write(uint16(8)); body.Write(uint(x.NbChallenges)); }
    catch { Failure(mark, 8); } }
    if (selected[788]) { mark = body.GetPosition();
    try { body.Write(uint16(9)); body.Write(int(x.Network_GameMode)); }
    catch { Failure(mark, 9); } }
    if (selected[789]) { mark = body.GetPosition();
    try { body.Write(uint16(10)); body.Write(int(x.HotSeat_GameMode)); }
    catch { Failure(mark, 10); } }
    if (selected[790]) { mark = body.GetPosition();
    try { body.Write(uint16(11)); body.Write(uint(x.HotSeat_TimeLimit)); }
    catch { Failure(mark, 11); } }
    if (selected[791]) { mark = body.GetPosition();
    try { body.Write(uint16(12)); body.Write(uint(x.HotSeat_Rounds)); }
    catch { Failure(mark, 12); } }
  }

void Read_CTrackManiaNetworkServerInfo(CTrackManiaNetworkServerInfo@ x, const string &in path, uint depth) {
    if (!selected[252] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(64, path, Limit); return; }
    objects++;
    if (x is null) { Section(64, path, Missing); return; }
    Section(64, path);
    uint64 mark;
    if (selected[792]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(int(x.CurGameMode)); }
    catch { Failure(mark, 1); } }
    if (selected[793]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(int(x.CurGameMode_Script)); }
    catch { Failure(mark, 2); } }
    if (selected[794]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); if (!Wide(x.CurGameModeStr)) { Failure(mark, 3, Unsupported); } }
    catch { Failure(mark, 3); } }
    if (selected[795]) { mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(uint(x.CurRoundPointsLimit)); }
    catch { Failure(mark, 4); } }
    if (selected[796]) { mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(uint(x.CurRoundForcedLaps)); }
    catch { Failure(mark, 5); } }
    if (selected[797]) { mark = body.GetPosition();
    try { body.Write(uint16(6)); body.Write(uint8(x.CurRoundUseNewRules ? 1 : 0)); }
    catch { Failure(mark, 6); } }
    if (selected[798]) { mark = body.GetPosition();
    try { body.Write(uint16(7)); body.Write(uint(x.CurRoundPointsLimitNewRules)); }
    catch { Failure(mark, 7); } }
    if (selected[799]) { mark = body.GetPosition();
    try { body.Write(uint16(8)); body.Write(uint(x.CurTeamPointsLimit)); }
    catch { Failure(mark, 8); } }
    if (selected[800]) { mark = body.GetPosition();
    try { body.Write(uint16(9)); body.Write(uint(x.CurTeamMaxPoints)); }
    catch { Failure(mark, 9); } }
    if (selected[801]) { mark = body.GetPosition();
    try { body.Write(uint16(10)); body.Write(uint8(x.CurTeamUseNewRules ? 1 : 0)); }
    catch { Failure(mark, 10); } }
    if (selected[802]) { mark = body.GetPosition();
    try { body.Write(uint16(11)); body.Write(uint(x.CurTeamPointsLimitNewRules)); }
    catch { Failure(mark, 11); } }
    if (selected[803]) { mark = body.GetPosition();
    try { body.Write(uint16(12)); body.Write(uint(x.CurTimeAttackLimit)); }
    catch { Failure(mark, 12); } }
    if (selected[804]) { mark = body.GetPosition();
    try { body.Write(uint16(13)); body.Write(uint(x.CurTimeAttackSynchStartPeriod)); }
    catch { Failure(mark, 13); } }
    if (selected[805]) { mark = body.GetPosition();
    try { body.Write(uint16(14)); body.Write(uint(x.CurLapsNbLaps)); }
    catch { Failure(mark, 14); } }
    if (selected[806]) { mark = body.GetPosition();
    try { body.Write(uint16(15)); body.Write(uint(x.CurLapsTimeLimit)); }
    catch { Failure(mark, 15); } }
    if (selected[807]) { mark = body.GetPosition();
    try { body.Write(uint16(16)); body.Write(uint(x.CurEswcCupPointsLimit)); }
    catch { Failure(mark, 16); } }
    if (selected[808]) { mark = body.GetPosition();
    try { body.Write(uint16(17)); body.Write(uint(x.CurEswcCupRoundsPerChallenge)); }
    catch { Failure(mark, 17); } }
    if (selected[809]) { mark = body.GetPosition();
    try { body.Write(uint16(18)); body.Write(uint(x.CurEswcCupNbWinners)); }
    catch { Failure(mark, 18); } }
    if (selected[810]) { mark = body.GetPosition();
    try { body.Write(uint16(19)); body.Write(uint(x.CurEswcCupWarmUpDuration)); }
    catch { Failure(mark, 19); } }
    if (selected[811]) { mark = body.GetPosition();
    try { body.Write(uint16(20)); body.Write(uint(x.CurFinishTimeout)); }
    catch { Failure(mark, 20); } }
    if (selected[812]) { mark = body.GetPosition();
    try { body.Write(uint16(21)); body.Write(uint(x.CurAllWarmUpDuration)); }
    catch { Failure(mark, 21); } }
    if (selected[813]) { mark = body.GetPosition();
    try { body.Write(uint16(22)); body.Write(uint8(x.CurDisableRespawn ? 1 : 0)); }
    catch { Failure(mark, 22); } }
    if (selected[814]) { mark = body.GetPosition();
    try { body.Write(uint16(23)); body.Write(uint(x.CurForceMaxOpponents)); }
    catch { Failure(mark, 23); } }
    if (selected[815]) { mark = body.GetPosition();
    try { body.Write(uint16(24)); if (!Wide(x.CurScriptRelName)) { Failure(mark, 24, Unsupported); } }
    catch { Failure(mark, 24); } }
    if (selected[816]) { mark = body.GetPosition();
    try { body.Write(uint16(25)); body.Write(int(x.NextGameMode)); }
    catch { Failure(mark, 25); } }
    if (selected[817]) { mark = body.GetPosition();
    try { body.Write(uint16(26)); body.Write(int(x.NextGameMode_Script)); }
    catch { Failure(mark, 26); } }
    if (selected[818]) { mark = body.GetPosition();
    try { body.Write(uint16(27)); body.Write(uint(x.NextRoundPointsLimit)); }
    catch { Failure(mark, 27); } }
    if (selected[819]) { mark = body.GetPosition();
    try { body.Write(uint16(28)); body.Write(uint(x.NextRoundForcedLaps)); }
    catch { Failure(mark, 28); } }
    if (selected[820]) { mark = body.GetPosition();
    try { body.Write(uint16(29)); body.Write(uint8(x.NextRoundUseNewRules ? 1 : 0)); }
    catch { Failure(mark, 29); } }
    if (selected[821]) { mark = body.GetPosition();
    try { body.Write(uint16(30)); body.Write(uint(x.NextRoundPointsLimitNewRules)); }
    catch { Failure(mark, 30); } }
    if (selected[822]) { mark = body.GetPosition();
    try { body.Write(uint16(31)); body.Write(uint(x.NextTeamPointsLimit)); }
    catch { Failure(mark, 31); } }
    if (selected[823]) { mark = body.GetPosition();
    try { body.Write(uint16(32)); body.Write(uint(x.NextTeamMaxPoints)); }
    catch { Failure(mark, 32); } }
    if (selected[824]) { mark = body.GetPosition();
    try { body.Write(uint16(33)); body.Write(uint8(x.NextTeamUseNewRules ? 1 : 0)); }
    catch { Failure(mark, 33); } }
    if (selected[825]) { mark = body.GetPosition();
    try { body.Write(uint16(34)); body.Write(uint(x.NextTeamPointsLimitNewRules)); }
    catch { Failure(mark, 34); } }
    if (selected[826]) { mark = body.GetPosition();
    try { body.Write(uint16(35)); body.Write(uint(x.NextTimeAttackLimit)); }
    catch { Failure(mark, 35); } }
    if (selected[827]) { mark = body.GetPosition();
    try { body.Write(uint16(36)); body.Write(uint(x.NextTimeAttackSynchStartPeriod)); }
    catch { Failure(mark, 36); } }
    if (selected[828]) { mark = body.GetPosition();
    try { body.Write(uint16(37)); body.Write(uint(x.NextLapsNbLaps)); }
    catch { Failure(mark, 37); } }
    if (selected[829]) { mark = body.GetPosition();
    try { body.Write(uint16(38)); body.Write(uint(x.NextLapsTimeLimit)); }
    catch { Failure(mark, 38); } }
    if (selected[830]) { mark = body.GetPosition();
    try { body.Write(uint16(39)); body.Write(uint(x.NextEswcCupPointsLimit)); }
    catch { Failure(mark, 39); } }
    if (selected[831]) { mark = body.GetPosition();
    try { body.Write(uint16(40)); body.Write(uint(x.NextEswcCupRoundsPerChallenge)); }
    catch { Failure(mark, 40); } }
    if (selected[832]) { mark = body.GetPosition();
    try { body.Write(uint16(41)); body.Write(uint(x.NextEswcCupNbWinners)); }
    catch { Failure(mark, 41); } }
    if (selected[833]) { mark = body.GetPosition();
    try { body.Write(uint16(42)); body.Write(uint(x.NextEswcCupWarmUpDuration)); }
    catch { Failure(mark, 42); } }
    if (selected[834]) { mark = body.GetPosition();
    try { body.Write(uint16(43)); body.Write(uint(x.NextFinishTimeout)); }
    catch { Failure(mark, 43); } }
    if (selected[835]) { mark = body.GetPosition();
    try { body.Write(uint16(44)); body.Write(uint(x.NextAllWarmUpDuration)); }
    catch { Failure(mark, 44); } }
    if (selected[836]) { mark = body.GetPosition();
    try { body.Write(uint16(45)); body.Write(uint8(x.NextDisableRespawn ? 1 : 0)); }
    catch { Failure(mark, 45); } }
    if (selected[837]) { mark = body.GetPosition();
    try { body.Write(uint16(46)); body.Write(uint8(x.NextForceMaxOpponents ? 1 : 0)); }
    catch { Failure(mark, 46); } }
    if (selected[838]) { mark = body.GetPosition();
    try { body.Write(uint16(47)); if (!Wide(x.NextScriptRelName)) { Failure(mark, 47, Unsupported); } }
    catch { Failure(mark, 47); } }
    if (selected[839]) { mark = body.GetPosition();
    try { body.Write(uint16(48)); body.Write(uint(x.PlayerCount)); }
    catch { Failure(mark, 48); } }
    if (selected[840]) { mark = body.GetPosition();
    try { body.Write(uint16(49)); body.Write(uint(x.MaxPlayerCount)); }
    catch { Failure(mark, 49); } }
    if (selected[841]) { mark = body.GetPosition();
    try { body.Write(uint16(50)); body.Write(uint(x.SpectatorCount)); }
    catch { Failure(mark, 50); } }
    if (selected[842]) { mark = body.GetPosition();
    try { body.Write(uint16(51)); body.Write(uint(x.MaxSpectatorCount)); }
    catch { Failure(mark, 51); } }
    if (selected[843]) { mark = body.GetPosition();
    try { body.Write(uint16(52)); if (!Wide(x.ModeName)) { Failure(mark, 52, Unsupported); } }
    catch { Failure(mark, 52); } }
    if (selected[844]) { mark = body.GetPosition();
    try { body.Write(uint16(53)); body.Write(uint(x.NbChallenges)); }
    catch { Failure(mark, 53); } }
    if (selected[845]) { mark = body.GetPosition();
    try { body.Write(uint16(54)); body.Write(uint8(x.IsWarmUp ? 1 : 0)); }
    catch { Failure(mark, 54); } }
    if (selected[846]) { mark = body.GetPosition();
    try { body.Write(uint16(55)); body.Write(uint(x.PlaygroundRoundNum)); }
    catch { Failure(mark, 55); } }
    if (selected[847]) { mark = body.GetPosition();
    try { body.Write(uint16(56)); body.Write(uint(x.PlaygroundRoundNumToPlay)); }
    catch { Failure(mark, 56); } }
    if (selected[848]) { mark = body.GetPosition();
    try { body.Write(uint16(57)); Text(x.GameStateName); }
    catch { Failure(mark, 57); } }
    if (selected[849]) { mark = body.GetPosition();
    try { body.Write(uint16(58)); body.Write(uint8(x.IsOnline ? 1 : 0)); }
    catch { Failure(mark, 58); } }
    if (selected[850]) { mark = body.GetPosition();
    try { body.Write(uint16(59)); body.Write(uint8(x.IsServer ? 1 : 0)); }
    catch { Failure(mark, 59); } }
    if (selected[851]) { mark = body.GetPosition();
    try { body.Write(uint16(60)); body.Write(uint(x.State)); }
    catch { Failure(mark, 60); } }
    if (selected[852]) { mark = body.GetPosition();
    try { body.Write(uint16(61)); body.Write(uint(x.ChallengeSequenceNumber)); }
    catch { Failure(mark, 61); } }
    if (selected[853]) { mark = body.GetPosition();
    try { body.Write(uint16(62)); body.Write(int(x.ValidationMode)); }
    catch { Failure(mark, 62); } }
  }

void Queue_CTrackManiaRaceRules(CTrackManiaRaceRules@ x, const string &in path, uint depth = 0) {
    if (!selected[200]) return;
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
    if (!selected[254] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(66, path, Limit); return; }
    objects++;
    if (x is null) { Section(66, path, Missing); return; }
    Section(66, path);
    uint64 mark;
    if (selected[854]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(uint(x.Clan1Score)); }
    catch { Failure(mark, 1); } }
    if (selected[855]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(uint(x.Clan2Score)); }
    catch { Failure(mark, 2); } }
    if (selected[856]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); uint count = x.ClanScores.Length;
      if (count > MaxItems) { Failure(mark, 3, Limit); }
      else {
        body.Write(count);
        for (uint j = 0; j < count && !Full(); j++) {
          body.Write(int(x.ClanScores[j]));
        }
      } }
    catch { Failure(mark, 3); } }
    if (selected[857]) { mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(uint(x.ClansNbTotal)); }
    catch { Failure(mark, 4); } }
    if (selected[858]) { mark = body.GetPosition();
    try { body.Write(uint16(5)); uint count = x.ClansNbPlayers.Length;
      if (count > MaxItems) { Failure(mark, 5, Limit); }
      else {
        body.Write(count);
        for (uint j = 0; j < count && !Full(); j++) {
          body.Write(uint(x.ClansNbPlayers[j]));
        }
      } }
    catch { Failure(mark, 5); } }
    if (selected[859]) { mark = body.GetPosition();
    try { body.Write(uint16(6)); body.Write(int(x.CutOffTimeLimit)); }
    catch { Failure(mark, 6); } }
    if (selected[860]) { mark = body.GetPosition();
    try { body.Write(uint16(7)); body.Write(int(x.NbLaps)); }
    catch { Failure(mark, 7); } }
    if (selected[861]) { mark = body.GetPosition();
    try { body.Write(uint16(8)); body.Write(uint8(x.IndependantLaps ? 1 : 0)); }
    catch { Failure(mark, 8); } }
    if (selected[862]) { mark = body.GetPosition();
    try { body.Write(uint16(9)); body.Write(uint8(x.UseClans ? 1 : 0)); }
    catch { Failure(mark, 9); } }
    if (selected[863]) { mark = body.GetPosition();
    try { body.Write(uint16(10)); body.Write(uint8(x.UseForcedClans ? 1 : 0)); }
    catch { Failure(mark, 10); } }
    if (selected[864]) { mark = body.GetPosition();
    try { body.Write(uint16(11)); body.Write(int(x.RespawnBehaviour)); }
    catch { Failure(mark, 11); } }
    if (selected[865]) { mark = body.GetPosition();
    try { body.Write(uint16(12)); body.Write(uint8(x.UiRounds ? 1 : 0)); }
    catch { Failure(mark, 12); } }
    if (selected[866]) { mark = body.GetPosition();
    try { body.Write(uint16(13)); body.Write(uint8(x.UiLaps ? 1 : 0)); }
    catch { Failure(mark, 13); } }
    if (selected[867]) { mark = body.GetPosition();
    try { body.Write(uint16(14)); body.Write(uint8(x.UiStuntsMode ? 1 : 0)); }
    catch { Failure(mark, 14); } }
    if (selected[868]) { mark = body.GetPosition();
    try { body.Write(uint16(15)); body.Write(uint8(x.UiDisplayStuntsNames ? 1 : 0)); }
    catch { Failure(mark, 15); } }
    if (selected[869]) { mark = body.GetPosition();
    try { body.Write(uint16(16)); body.Write(uint8(x.UiDisableHelpMessage ? 1 : 0)); }
    catch { Failure(mark, 16); } }
    if (selected[870]) { mark = body.GetPosition();
    try { body.Write(uint16(17)); body.Write(int(x.UiScoresPointsLimit)); }
    catch { Failure(mark, 17); } }
    if (selected[871]) { mark = body.GetPosition();
    try { body.Write(uint16(18)); body.Write(int(x.UiRaceChrono)); }
    catch { Failure(mark, 18); } }
    if (selected[872]) { mark = body.GetPosition();
    try { body.Write(uint16(19)); body.Write(uint8(x.EnableCollisions ? 1 : 0)); }
    catch { Failure(mark, 19); } }
    if (selected[873]) { mark = body.GetPosition();
    try { body.Write(uint16(20)); body.Write(uint8(x.EnableScaleCar ? 1 : 0)); }
    catch { Failure(mark, 20); } }
    if (selected[874]) { mark = body.GetPosition();
    try { body.Write(uint16(21)); body.Write(uint8(x.EnableCheckpointBonus ? 1 : 0)); }
    catch { Failure(mark, 21); } }
    if (selected[875]) { mark = body.GetPosition();
    try { body.Write(uint16(22)); body.Write(uint8(x.EnableUniqueCamera ? 1 : 0)); }
    catch { Failure(mark, 22); } }
    if (selected[876]) { mark = body.GetPosition();
    try { body.Write(uint16(23)); body.Write(uint8(x.EnableBonusEvents ? 1 : 0)); }
    catch { Failure(mark, 23); } }
    if (selected[877]) { mark = body.GetPosition();
    try { body.Write(uint16(24)); body.Write(uint8(x.HideOpponents ? 1 : 0)); }
    catch { Failure(mark, 24); } }
    if (selected[878]) { mark = body.GetPosition();
    try { body.Write(uint16(25)); body.Write(int(x.ForceMaxOpponents)); }
    catch { Failure(mark, 25); } }
    if (selected[879]) { mark = body.GetPosition();
    try { body.Write(uint16(26)); body.Write(uint8(x.MedalGhost_ShowGold ? 1 : 0)); }
    catch { Failure(mark, 26); } }
    if (selected[880]) { mark = body.GetPosition();
    try { body.Write(uint16(27)); body.Write(uint8(x.MedalGhost_ShowSilver ? 1 : 0)); }
    catch { Failure(mark, 27); } }
    if (selected[881]) { mark = body.GetPosition();
    try { body.Write(uint16(28)); body.Write(uint8(x.MedalGhost_ShowBronze ? 1 : 0)); }
    catch { Failure(mark, 28); } }
    if (selected[882]) { mark = body.GetPosition();
    try { body.Write(uint16(29)); body.Write(int(x.PersonalGhost)); }
    catch { Failure(mark, 29); } }
    if (selected[883]) { mark = body.GetPosition();
    try { body.Write(uint16(30)); body.Write(uint8(x.OnlineRecordEnabled ? 1 : 0)); }
    catch { Failure(mark, 30); } }
    if (selected[884]) { mark = body.GetPosition();
    try { body.Write(uint16(31)); Vector(x.MapStartLinePos); }
    catch { Failure(mark, 31); } }
    if (selected[885]) { mark = body.GetPosition();
    try { body.Write(uint16(32)); uint count = x.MapCheckpointPos.Length;
      if (count > MaxItems) { Failure(mark, 32, Limit); }
      else {
        body.Write(count);
        for (uint j = 0; j < count && !Full(); j++) {
          Vector(x.MapCheckpointPos[j]);
        }
      } }
    catch { Failure(mark, 32); } }
    if (selected[886]) { mark = body.GetPosition();
    try { body.Write(uint16(33)); uint count = x.MapFinishLinePos.Length;
      if (count > MaxItems) { Failure(mark, 33, Limit); }
      else {
        body.Write(count);
        for (uint j = 0; j < count && !Full(); j++) {
          Vector(x.MapFinishLinePos[j]);
        }
      } }
    catch { Failure(mark, 33); } }
    if (selected[887]) { mark = body.GetPosition();
    try { body.Write(uint16(34)); body.Write(uint8(x.MapIsLapRace ? 1 : 0)); }
    catch { Failure(mark, 34); } }
    if (selected[888]) { mark = body.GetPosition();
    try { body.Write(uint16(35)); body.Write(uint(x.MapNbLaps)); }
    catch { Failure(mark, 35); } }
    if (selected[194]) { try {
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
    } catch { Section(6, path + ".Players", Unreadable); } }
    Queue_CTrackManiaRaceRules(x, path, depth);
    if (selected[194]) { try {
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
    } catch { Section(6, path + ".AllPlayers", Unreadable); } }
    if (selected[194]) { try {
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
    } catch { Section(6, path + ".PlayersRacing", Unreadable); } }
    if (selected[194]) { try {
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
    } catch { Section(6, path + ".PlayersWaiting", Unreadable); } }
    if (selected[194]) { try {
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
    } catch { Section(6, path + ".ConnectedPlayers", Unreadable); } }
    if (selected[289]) { try {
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
    } catch { Section(101, path + ".Scores", Unreadable); } }
  }

void Read_CTrackManiaRace(CTrackManiaRace@ x, const string &in path, uint depth) {
    if (!selected[255] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(67, path, Limit); return; }
    objects++;
    if (x is null) { Section(67, path, Missing); return; }
    Section(67, path);
    uint64 mark;
    if (selected[889]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(uint(x.LapCount)); }
    catch { Failure(mark, 1); } }
    if (selected[890]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(uint(x.NbRespawns)); }
    catch { Failure(mark, 2); } }
    if (selected[891]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(float(x.Fps)); }
    catch { Failure(mark, 3); } }
    if (selected[892]) { mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(float(x.VehicleFadeDistMinBoxCoef)); }
    catch { Failure(mark, 4); } }
    if (selected[893]) { mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(float(x.VehicleFadeDistMaxBoxCoef)); }
    catch { Failure(mark, 5); } }
    if (selected[894]) { mark = body.GetPosition();
    try { body.Write(uint16(6)); body.Write(uint8(x.IsBestRaceGhostVisible ? 1 : 0)); }
    catch { Failure(mark, 6); } }
    if (selected[895]) { mark = body.GetPosition();
    try { body.Write(uint16(7)); body.Write(uint8(x.ForceDisplayNames ? 1 : 0)); }
    catch { Failure(mark, 7); } }
    if (selected[896]) { mark = body.GetPosition();
    try { body.Write(uint16(8)); body.Write(float(x.ScaleCarValue)); }
    catch { Failure(mark, 8); } }
    if (selected[897]) { mark = body.GetPosition();
    try { body.Write(uint16(9)); body.Write(float(x.CatchUpMin)); }
    catch { Failure(mark, 9); } }
    if (selected[898]) { mark = body.GetPosition();
    try { body.Write(uint16(10)); body.Write(float(x.CatchUpMax)); }
    catch { Failure(mark, 10); } }
    if (selected[899]) { mark = body.GetPosition();
    try { body.Write(uint16(11)); body.Write(float(x.MetersPrediction)); }
    catch { Failure(mark, 11); } }
    if (selected[900]) { mark = body.GetPosition();
    try { body.Write(uint16(12)); body.Write(float(x.AspirationConeH)); }
    catch { Failure(mark, 12); } }
    if (selected[901]) { mark = body.GetPosition();
    try { body.Write(uint16(13)); body.Write(float(x.AspirationConeV)); }
    catch { Failure(mark, 13); } }
    if (selected[902]) { mark = body.GetPosition();
    try { body.Write(uint16(14)); body.Write(float(x.AspirationDistance)); }
    catch { Failure(mark, 14); } }
    if (selected[903]) { mark = body.GetPosition();
    try { body.Write(uint16(15)); body.Write(float(x.AspirationAccelBonus)); }
    catch { Failure(mark, 15); } }
    if (selected[904]) { mark = body.GetPosition();
    try { body.Write(uint16(16)); body.Write(float(x.ScaleSpeedSec)); }
    catch { Failure(mark, 16); } }
    if (selected[905]) { mark = body.GetPosition();
    try { body.Write(uint16(17)); body.Write(uint(x.ScaleDuration)); }
    catch { Failure(mark, 17); } }
    if (selected[906]) { mark = body.GetPosition();
    try { body.Write(uint16(18)); body.Write(uint(x.BonusIsGoldChance)); }
    catch { Failure(mark, 18); } }
    if (selected[907]) { mark = body.GetPosition();
    try { body.Write(uint16(19)); body.Write(uint(x.BonusTurboStock)); }
    catch { Failure(mark, 19); } }
    if (selected[908]) { mark = body.GetPosition();
    try { body.Write(uint16(20)); body.Write(float(x.BonusCarScale)); }
    catch { Failure(mark, 20); } }
    if (selected[909]) { mark = body.GetPosition();
    try { body.Write(uint16(21)); body.Write(float(x.BonusCarScaleAccel)); }
    catch { Failure(mark, 21); } }
    if (selected[910]) { mark = body.GetPosition();
    try { body.Write(uint16(22)); body.Write(uint(x.BonusMiniCarDuration)); }
    catch { Failure(mark, 22); } }
    if (selected[911]) { mark = body.GetPosition();
    try { body.Write(uint16(23)); body.Write(uint(x.BonusBigCarDuration)); }
    catch { Failure(mark, 23); } }
    if (selected[912]) { mark = body.GetPosition();
    try { body.Write(uint16(24)); body.Write(uint(x.BonusEmptyCarsStock)); }
    catch { Failure(mark, 24); } }
    if (selected[913]) { mark = body.GetPosition();
    try { body.Write(uint16(25)); body.Write(float(x.EmptyCarInitVelCoef)); }
    catch { Failure(mark, 25); } }
    if (selected[914]) { mark = body.GetPosition();
    try { body.Write(uint16(26)); body.Write(float(x.EmptyCarMassCoef)); }
    catch { Failure(mark, 26); } }
    if (selected[915]) { mark = body.GetPosition();
    try { body.Write(uint16(27)); body.Write(uint(x.EmptyCarMaxLimit)); }
    catch { Failure(mark, 27); } }
    if (selected[916]) { mark = body.GetPosition();
    try { body.Write(uint16(28)); body.Write(uint(x.SpeedyCarInitVel)); }
    catch { Failure(mark, 28); } }
    if (selected[917]) { mark = body.GetPosition();
    try { body.Write(uint16(29)); body.Write(float(x.FireCarScaleCoef)); }
    catch { Failure(mark, 29); } }
    if (selected[918]) { mark = body.GetPosition();
    try { body.Write(uint16(30)); body.Write(uint(x.BonusEventTimeStartMin)); }
    catch { Failure(mark, 30); } }
    if (selected[919]) { mark = body.GetPosition();
    try { body.Write(uint16(31)); body.Write(uint(x.BonusEventTimeStartMax)); }
    catch { Failure(mark, 31); } }
    if (selected[920]) { mark = body.GetPosition();
    try { body.Write(uint16(32)); body.Write(uint(x.BonusEventTimeCooldownMin)); }
    catch { Failure(mark, 32); } }
    if (selected[921]) { mark = body.GetPosition();
    try { body.Write(uint16(33)); body.Write(uint(x.BonusEventTimeCooldownMax)); }
    catch { Failure(mark, 33); } }
    if (selected[922]) { mark = body.GetPosition();
    try { body.Write(uint16(34)); body.Write(uint(x.BonusEventTimeWarningDuration)); }
    catch { Failure(mark, 34); } }
    if (selected[923]) { mark = body.GetPosition();
    try { body.Write(uint16(35)); body.Write(uint(x.BonusEventIsGoldChance)); }
    catch { Failure(mark, 35); } }
    if (selected[924]) { mark = body.GetPosition();
    try { body.Write(uint16(36)); body.Write(float(x.StuntModePointCoef)); }
    catch { Failure(mark, 36); } }
    if (selected[925]) { mark = body.GetPosition();
    try { body.Write(uint16(37)); body.Write(uint(x.StuntStickHelperTime)); }
    catch { Failure(mark, 37); } }
    if (selected[926]) { mark = body.GetPosition();
    try { body.Write(uint16(38)); body.Write(uint(x.StuntJumpHelperTime)); }
    catch { Failure(mark, 38); } }
    if (selected[927]) { mark = body.GetPosition();
    try { body.Write(uint16(39)); body.Write(uint(x.StuntContactHelperTime)); }
    catch { Failure(mark, 39); } }
    if (selected[928]) { mark = body.GetPosition();
    try { body.Write(uint16(40)); body.Write(float(x.StuntBodyOffsetMax)); }
    catch { Failure(mark, 40); } }
    if (selected[929]) { mark = body.GetPosition();
    try { body.Write(uint16(41)); body.Write(float(x.StuntBodyOffsetPow)); }
    catch { Failure(mark, 41); } }
    if (selected[930]) { mark = body.GetPosition();
    try { body.Write(uint16(42)); body.Write(float(x.CameraHeight)); }
    catch { Failure(mark, 42); } }
    if (selected[931]) { mark = body.GetPosition();
    try { body.Write(uint16(43)); body.Write(float(x.CameraOffset)); }
    catch { Failure(mark, 43); } }
    if (selected[932]) { mark = body.GetPosition();
    try { body.Write(uint16(44)); body.Write(float(x.FovY)); }
    catch { Failure(mark, 44); } }
    if (selected[933]) { mark = body.GetPosition();
    try { body.Write(uint16(45)); body.Write(float(x.SpeedCoef)); }
    catch { Failure(mark, 45); } }
    if (selected[934]) { mark = body.GetPosition();
    try { body.Write(uint16(46)); body.Write(uint(x.AutoAdaptSpeedStrat)); }
    catch { Failure(mark, 46); } }
    if (selected[935]) { mark = body.GetPosition();
    try { body.Write(uint16(47)); body.Write(float(x.OutOfScreenTimeLimitSec)); }
    catch { Failure(mark, 47); } }
    if (selected[936]) { mark = body.GetPosition();
    try { body.Write(uint16(48)); body.Write(uint8(x.DrawPath ? 1 : 0)); }
    catch { Failure(mark, 48); } }
    if (selected[937]) { mark = body.GetPosition();
    try { body.Write(uint16(49)); body.Write(uint(x.SampleTimeStepMs)); }
    catch { Failure(mark, 49); } }
    if (selected[938]) { mark = body.GetPosition();
    try { body.Write(uint16(50)); body.Write(uint(x.SampleCount)); }
    catch { Failure(mark, 50); } }
    if (selected[939]) { mark = body.GetPosition();
    try { body.Write(uint16(51)); body.Write(float(x.MinGhostSpeed)); }
    catch { Failure(mark, 51); } }
    if (selected[940]) { mark = body.GetPosition();
    try { body.Write(uint16(52)); body.Write(float(x.MaxGhostSpeed)); }
    catch { Failure(mark, 52); } }
    if (selected[941]) { mark = body.GetPosition();
    try { body.Write(uint16(53)); body.Write(float(x.ReswpawnSpeedBonusCoef)); }
    catch { Failure(mark, 53); } }
    if (selected[942]) { mark = body.GetPosition();
    try { body.Write(uint16(54)); body.Write(float(x.ComeBackDistanceCoef)); }
    catch { Failure(mark, 54); } }
    if (selected[943]) { mark = body.GetPosition();
    try { body.Write(uint16(55)); body.Write(float(x.MinRespawnSpeed)); }
    catch { Failure(mark, 55); } }
    if (selected[944]) { mark = body.GetPosition();
    try { body.Write(uint16(56)); body.Write(int(x.AllowedRespawnCount)); }
    catch { Failure(mark, 56); } }
    if (selected[945]) { mark = body.GetPosition();
    try { body.Write(uint16(57)); body.Write(uint8(x.AllowSelfRespawn ? 1 : 0)); }
    catch { Failure(mark, 57); } }
    if (selected[946]) { mark = body.GetPosition();
    try { body.Write(uint16(58)); body.Write(uint(x.SpeedHistoryIntervalDurationMs)); }
    catch { Failure(mark, 58); } }
    if (selected[947]) { mark = body.GetPosition();
    try { body.Write(uint16(59)); body.Write(uint(x.HelperPathTimeStep)); }
    catch { Failure(mark, 59); } }
    if (selected[948]) { mark = body.GetPosition();
    try { body.Write(uint16(60)); body.Write(uint(x.LateRespawnTimeDurationMs)); }
    catch { Failure(mark, 60); } }
    if (selected[949]) { mark = body.GetPosition();
    try { body.Write(uint16(61)); body.Write(float(x.LateRespawnPenaltyCoef)); }
    catch { Failure(mark, 61); } }
    if (selected[950]) { mark = body.GetPosition();
    try { body.Write(uint16(62)); body.Write(uint8(x.ClampRespawnSpeed ? 1 : 0)); }
    catch { Failure(mark, 62); } }
    if (selected[196]) { try {
      Read_CGameMobil(x.LocalPlayerMobil, path + ".LocalPlayerMobil", depth+1);
    } catch { Section(8, path + ".LocalPlayerMobil", Unreadable); } }
    if (selected[298]) { try {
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
    } catch { Section(110, path + ".RaceGhosts", Unreadable); } }
  }

void Read_CGameAnalyzer(CGameAnalyzer@ x, const string &in path, uint depth) {
    if (!selected[260] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(72, path, Limit); return; }
    objects++;
    if (x is null) { Section(72, path, Missing); return; }
    Section(72, path);
    uint64 mark;
    if (selected[951]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(int(x.Mode)); }
    catch { Failure(mark, 1); } }
    if (selected[262]) { try {
      Read_CMwStatsValue(x.FrameRate, path + ".FrameRate", depth+1);
    } catch { Section(74, path + ".FrameRate", Unreadable); } }
  }

void Read_CMwStatsValue(CMwStatsValue@ x, const string &in path, uint depth) {
    if (!selected[262] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(74, path, Limit); return; }
    objects++;
    if (x is null) { Section(74, path, Missing); return; }
    Section(74, path);
    uint64 mark;
    if (selected[952]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(uint(x.NbSamples)); }
    catch { Failure(mark, 1); } }
    if (selected[953]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(float(x.Latest)); }
    catch { Failure(mark, 2); } }
    if (selected[954]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(float(x.Mean)); }
    catch { Failure(mark, 3); } }
    if (selected[955]) { mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(float(x.MeanInv)); }
    catch { Failure(mark, 4); } }
    if (selected[956]) { mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(float(x.StdDev)); }
    catch { Failure(mark, 5); } }
    if (selected[957]) { mark = body.GetPosition();
    try { body.Write(uint16(6)); body.Write(float(x.Min)); }
    catch { Failure(mark, 6); } }
    if (selected[958]) { mark = body.GetPosition();
    try { body.Write(uint16(7)); body.Write(float(x.Max)); }
    catch { Failure(mark, 7); } }
    if (selected[959]) { mark = body.GetPosition();
    try { body.Write(uint16(8)); body.Write(float(x.Median)); }
    catch { Failure(mark, 8); } }
    if (selected[960]) { mark = body.GetPosition();
    try { body.Write(uint16(9)); body.Write(float(x.MedianStdDev)); }
    catch { Failure(mark, 9); } }
    if (selected[961]) { mark = body.GetPosition();
    try { body.Write(uint16(10)); body.Write(float(x.DeviatedMean)); }
    catch { Failure(mark, 10); } }
  }

void Read_CGameHud3d(CGameHud3d@ x, const string &in path, uint depth) {
    if (!selected[265] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(77, path, Limit); return; }
    objects++;
    if (x is null) { Section(77, path, Missing); return; }
    Section(77, path);
    uint64 mark;
    if (selected[962]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(uint8(x.Players ? 1 : 0)); }
    catch { Failure(mark, 1); } }
    if (selected[963]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(uint8(x.Markers ? 1 : 0)); }
    catch { Failure(mark, 2); } }
    if (selected[964]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(uint8(x.DisplayAvatar ? 1 : 0)); }
    catch { Failure(mark, 3); } }
    if (selected[965]) { mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(uint8(x.DisplayName ? 1 : 0)); }
    catch { Failure(mark, 4); } }
    if (selected[966]) { mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(uint8(x.DisplayBg ? 1 : 0)); }
    catch { Failure(mark, 5); } }
    if (selected[967]) { mark = body.GetPosition();
    try { body.Write(uint16(6)); body.Write(uint8(x.DisplayEchelon ? 1 : 0)); }
    catch { Failure(mark, 6); } }
    if (selected[968]) { mark = body.GetPosition();
    try { body.Write(uint16(7)); body.Write(uint8(x.DoDistanceFade ? 1 : 0)); }
    catch { Failure(mark, 7); } }
    if (selected[969]) { mark = body.GetPosition();
    try { body.Write(uint16(8)); body.Write(float(x.DisplaySize)); }
    catch { Failure(mark, 8); } }
    if (selected[970]) { mark = body.GetPosition();
    try { body.Write(uint16(9)); Vector(x.PlayerBaseTint); }
    catch { Failure(mark, 9); } }
    if (selected[971]) { mark = body.GetPosition();
    try { body.Write(uint16(10)); body.Write(float(x.PlayerBaseAlpha)); }
    catch { Failure(mark, 10); } }
    if (selected[972]) { mark = body.GetPosition();
    try { body.Write(uint16(11)); Vector(x.MarkerBaseTint); }
    catch { Failure(mark, 11); } }
    if (selected[973]) { mark = body.GetPosition();
    try { body.Write(uint16(12)); body.Write(float(x.MarkerBaseAlpha)); }
    catch { Failure(mark, 12); } }
    if (selected[974]) { mark = body.GetPosition();
    try { body.Write(uint16(13)); body.Write(float(x.WorldCartoucheAltitude)); }
    catch { Failure(mark, 13); } }
    if (selected[975]) { mark = body.GetPosition();
    try { body.Write(uint16(14)); body.Write(float(x.ScreenCartoucheAltitude)); }
    catch { Failure(mark, 14); } }
    if (selected[976]) { mark = body.GetPosition();
    try { body.Write(uint16(15)); body.Write(uint8(x.ForceNameShadow ? 1 : 0)); }
    catch { Failure(mark, 15); } }
    if (selected[977]) { mark = body.GetPosition();
    try { body.Write(uint16(16)); body.Write(float(x.NameClipLengthSizeRatio)); }
    catch { Failure(mark, 16); } }
    if (selected[978]) { mark = body.GetPosition();
    try { body.Write(uint16(17)); body.Write(float(x.NameRatioXY)); }
    catch { Failure(mark, 17); } }
    if (selected[979]) { mark = body.GetPosition();
    try { body.Write(uint16(18)); body.Write(float(x.LineWidthRatio)); }
    catch { Failure(mark, 18); } }
    if (selected[980]) { mark = body.GetPosition();
    try { body.Write(uint16(19)); body.Write(float(x.GaugeYPos)); }
    catch { Failure(mark, 19); } }
    if (selected[981]) { mark = body.GetPosition();
    try { body.Write(uint16(20)); body.Write(float(x.GaugeHeight)); }
    catch { Failure(mark, 20); } }
    if (selected[982]) { mark = body.GetPosition();
    try { body.Write(uint16(21)); body.Write(float(x.GaugeWidth)); }
    catch { Failure(mark, 21); } }
    if (selected[983]) { mark = body.GetPosition();
    try { body.Write(uint16(22)); body.Write(uint(x.VisibilityFadeDuration)); }
    catch { Failure(mark, 22); } }
    if (selected[984]) { mark = body.GetPosition();
    try { body.Write(uint16(23)); body.Write(uint(x.VisibilityTestPeriod)); }
    catch { Failure(mark, 23); } }
  }

void Read_CGameTerminal(CGameTerminal@ x, const string &in path, uint depth) {
    if (!selected[266] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(78, path, Limit); return; }
    objects++;
    if (x is null) { Section(78, path, Missing); return; }
    Section(78, path);
    uint64 mark;
    if (selected[985]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(uint(x.Id.Value)); }
    catch { Failure(mark, 1); } }
    if (selected[986]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(int(x.SpectatorCameraType)); }
    catch { Failure(mark, 2); } }
    if (selected[987]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(int(x.SpectatorCameraTarget)); }
    catch { Failure(mark, 3); } }
    if (selected[189] || selected[350]) { try {
      {
    auto candidate = cast<CTrackManiaPlayer>(x.ControlledPlayer);
    if (candidate !is null) Read_CTrackManiaPlayer(candidate, path + ".ControlledPlayer", depth+1);
    else Section(1, path + ".ControlledPlayer", x.ControlledPlayer is null ? Missing : WrongClass);
  }
Read_CGamePlayer(x.ControlledPlayer, path + ".ControlledPlayer", depth+1);
    } catch { Section(1, path + ".ControlledPlayer", Unreadable); } }
    if (selected[277]) { try {
      Read_CGamePlayerCameraSet(x.CameraSet, path + ".CameraSet", depth+1);
    } catch { Section(89, path + ".CameraSet", Unreadable); } }
    if (selected[283]) { try {
      Read_CGameCtnMediaClipPlayer(x.MediaClipPlayer, path + ".MediaClipPlayer", depth+1);
    } catch { Section(95, path + ".MediaClipPlayer", Unreadable); } }
    if (selected[283]) { try {
      Read_CGameCtnMediaClipPlayer(x.MediaAmbianceClipPlayer, path + ".MediaAmbianceClipPlayer", depth+1);
    } catch { Section(95, path + ".MediaAmbianceClipPlayer", Unreadable); } }
  }

void Read_CTrackManiaRaceInterface(CTrackManiaRaceInterface@ x, const string &in path, uint depth) {
    if (!selected[268] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(80, path, Limit); return; }
    objects++;
    if (x is null) { Section(80, path, Missing); return; }
    Section(80, path);
    uint64 mark;
    if (selected[988]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(uint(x.WarmUpRoundCur)); }
    catch { Failure(mark, 1); } }
    if (selected[989]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(uint(x.WarmUpRoundCount)); }
    catch { Failure(mark, 2); } }
    if (selected[990]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(uint(x.TimeCountDown)); }
    catch { Failure(mark, 3); } }
    if (selected[991]) { mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(uint(x.PlayerGeneralPosition)); }
    catch { Failure(mark, 4); } }
    if (selected[992]) { mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(uint(x.NbPlayers)); }
    catch { Failure(mark, 5); } }
    if (selected[993]) { mark = body.GetPosition();
    try { body.Write(uint16(6)); body.Write(uint(x.CurLapNum0)); }
    catch { Failure(mark, 6); } }
    if (selected[994]) { mark = body.GetPosition();
    try { body.Write(uint16(7)); body.Write(uint(x.CurLapNum1)); }
    catch { Failure(mark, 7); } }
    if (selected[995]) { mark = body.GetPosition();
    try { body.Write(uint16(8)); body.Write(uint(x.CurLapNum2)); }
    catch { Failure(mark, 8); } }
    if (selected[996]) { mark = body.GetPosition();
    try { body.Write(uint16(9)); body.Write(uint(x.CurLapNum3)); }
    catch { Failure(mark, 9); } }
    if (selected[997]) { mark = body.GetPosition();
    try { body.Write(uint16(10)); body.Write(uint(x.RaceChrono0)); }
    catch { Failure(mark, 10); } }
    if (selected[998]) { mark = body.GetPosition();
    try { body.Write(uint16(11)); body.Write(uint(x.RaceChrono1)); }
    catch { Failure(mark, 11); } }
    if (selected[999]) { mark = body.GetPosition();
    try { body.Write(uint16(12)); body.Write(uint(x.RaceChrono2)); }
    catch { Failure(mark, 12); } }
    if (selected[1000]) { mark = body.GetPosition();
    try { body.Write(uint16(13)); body.Write(uint(x.RaceChrono3)); }
    catch { Failure(mark, 13); } }
    if (selected[1001]) { mark = body.GetPosition();
    try { body.Write(uint16(14)); body.Write(uint(x.CarSpeedDisplay0)); }
    catch { Failure(mark, 14); } }
    if (selected[1002]) { mark = body.GetPosition();
    try { body.Write(uint16(15)); body.Write(uint(x.CarSpeedDisplay1)); }
    catch { Failure(mark, 15); } }
    if (selected[1003]) { mark = body.GetPosition();
    try { body.Write(uint16(16)); body.Write(uint(x.CarSpeedDisplay2)); }
    catch { Failure(mark, 16); } }
    if (selected[1004]) { mark = body.GetPosition();
    try { body.Write(uint16(17)); body.Write(uint(x.CarSpeedDisplay3)); }
    catch { Failure(mark, 17); } }
    if (selected[1005]) { mark = body.GetPosition();
    try { body.Write(uint16(18)); body.Write(uint(x.CarDistanceDisplay0)); }
    catch { Failure(mark, 18); } }
    if (selected[1006]) { mark = body.GetPosition();
    try { body.Write(uint16(19)); body.Write(uint(x.CarDistanceDisplay1)); }
    catch { Failure(mark, 19); } }
    if (selected[1007]) { mark = body.GetPosition();
    try { body.Write(uint16(20)); body.Write(uint(x.CarDistanceDisplay2)); }
    catch { Failure(mark, 20); } }
    if (selected[1008]) { mark = body.GetPosition();
    try { body.Write(uint16(21)); body.Write(uint(x.CarDistanceDisplay3)); }
    catch { Failure(mark, 21); } }
    if (selected[1009]) { mark = body.GetPosition();
    try { body.Write(uint16(22)); Text(x.CheckPointInfo_TimeText0); }
    catch { Failure(mark, 22); } }
    if (selected[1010]) { mark = body.GetPosition();
    try { body.Write(uint16(23)); Text(x.CheckPointInfo_OffsetTimeText0); }
    catch { Failure(mark, 23); } }
    if (selected[1011]) { mark = body.GetPosition();
    try { body.Write(uint16(24)); if (!Wide(x.CheckPointInfo_CurrentRacePositionText0)) { Failure(mark, 24, Unsupported); } }
    catch { Failure(mark, 24); } }
    if (selected[1012]) { mark = body.GetPosition();
    try { body.Write(uint16(25)); Text(x.CheckPointInfo_TimeText1); }
    catch { Failure(mark, 25); } }
    if (selected[1013]) { mark = body.GetPosition();
    try { body.Write(uint16(26)); Text(x.CheckPointInfo_OffsetTimeText1); }
    catch { Failure(mark, 26); } }
    if (selected[1014]) { mark = body.GetPosition();
    try { body.Write(uint16(27)); if (!Wide(x.CheckPointInfo_CurrentRacePositionText1)) { Failure(mark, 27, Unsupported); } }
    catch { Failure(mark, 27); } }
    if (selected[1015]) { mark = body.GetPosition();
    try { body.Write(uint16(28)); Text(x.CheckPointInfo_TimeText2); }
    catch { Failure(mark, 28); } }
    if (selected[1016]) { mark = body.GetPosition();
    try { body.Write(uint16(29)); Text(x.CheckPointInfo_OffsetTimeText2); }
    catch { Failure(mark, 29); } }
    if (selected[1017]) { mark = body.GetPosition();
    try { body.Write(uint16(30)); if (!Wide(x.CheckPointInfo_CurrentRacePositionText2)) { Failure(mark, 30, Unsupported); } }
    catch { Failure(mark, 30); } }
    if (selected[1018]) { mark = body.GetPosition();
    try { body.Write(uint16(31)); Text(x.CheckPointInfo_TimeText3); }
    catch { Failure(mark, 31); } }
    if (selected[1019]) { mark = body.GetPosition();
    try { body.Write(uint16(32)); Text(x.CheckPointInfo_OffsetTimeText3); }
    catch { Failure(mark, 32); } }
    if (selected[1020]) { mark = body.GetPosition();
    try { body.Write(uint16(33)); if (!Wide(x.CheckPointInfo_CurrentRacePositionText3)) { Failure(mark, 33, Unsupported); } }
    catch { Failure(mark, 33); } }
    if (selected[189]) { try {
      Read_CTrackManiaPlayer(x.UiPlayer0, path + ".UiPlayer0", depth+1);
    } catch { Section(1, path + ".UiPlayer0", Unreadable); } }
    if (selected[189]) { try {
      Read_CTrackManiaPlayer(x.UiPlayer1, path + ".UiPlayer1", depth+1);
    } catch { Section(1, path + ".UiPlayer1", Unreadable); } }
    if (selected[189]) { try {
      Read_CTrackManiaPlayer(x.UiPlayer2, path + ".UiPlayer2", depth+1);
    } catch { Section(1, path + ".UiPlayer2", Unreadable); } }
    if (selected[189]) { try {
      Read_CTrackManiaPlayer(x.UiPlayer3, path + ".UiPlayer3", depth+1);
    } catch { Section(1, path + ".UiPlayer3", Unreadable); } }
    if (selected[216]) { try {
      Read_CTrackManiaPlayerInfo(x.UiPlayerInfo0, path + ".UiPlayerInfo0", depth+1);
    } catch { Section(28, path + ".UiPlayerInfo0", Unreadable); } }
    if (selected[216]) { try {
      Read_CTrackManiaPlayerInfo(x.UiPlayerInfo1, path + ".UiPlayerInfo1", depth+1);
    } catch { Section(28, path + ".UiPlayerInfo1", Unreadable); } }
    if (selected[216]) { try {
      Read_CTrackManiaPlayerInfo(x.UiPlayerInfo2, path + ".UiPlayerInfo2", depth+1);
    } catch { Section(28, path + ".UiPlayerInfo2", Unreadable); } }
    if (selected[216]) { try {
      Read_CTrackManiaPlayerInfo(x.UiPlayerInfo3, path + ".UiPlayerInfo3", depth+1);
    } catch { Section(28, path + ".UiPlayerInfo3", Unreadable); } }
  }

void Queue_CGameScriptHandlerPlaygroundInterface(CGameScriptHandlerPlaygroundInterface@ x, const string &in path, uint depth = 0) {
    if (!selected[204]) return;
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
    if (!selected[269] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(81, path, Limit); return; }
    objects++;
    if (x is null) { Section(81, path, Missing); return; }
    Section(81, path);
    uint64 mark;
    if (selected[1021]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(int(x.GameTime)); }
    catch { Failure(mark, 1); } }
    if (selected[1022]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(uint8(x.IsSpectator ? 1 : 0)); }
    catch { Failure(mark, 2); } }
    if (selected[1023]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(uint8(x.IsSpectatorClient ? 1 : 0)); }
    catch { Failure(mark, 3); } }
    if (selected[1024]) { mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(uint8(x.UseClans ? 1 : 0)); }
    catch { Failure(mark, 4); } }
    if (selected[1025]) { mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(uint8(x.UseForcedClans ? 1 : 0)); }
    catch { Failure(mark, 5); } }
    if (selected[1026]) { mark = body.GetPosition();
    try { body.Write(uint16(6)); body.Write(uint8(x.IsInGameMenuDisplayed ? 1 : 0)); }
    catch { Failure(mark, 6); } }
    if (selected[1027]) { mark = body.GetPosition();
    try { body.Write(uint16(7)); if (!Wide(x.CurrentServerModeName)) { Failure(mark, 7, Unsupported); } }
    catch { Failure(mark, 7); } }
    if (selected[1028]) { mark = body.GetPosition();
    try { body.Write(uint16(8)); body.Write(uint8(x.IsSpectatorMode ? 1 : 0)); }
    catch { Failure(mark, 8); } }
    if (selected[1029]) { mark = body.GetPosition();
    try { body.Write(uint16(9)); body.Write(uint8(x.PageIsVisible ? 1 : 0)); }
    catch { Failure(mark, 9); } }
    if (selected[1030]) { mark = body.GetPosition();
    try { body.Write(uint16(10)); body.Write(uint(x.Now)); }
    catch { Failure(mark, 10); } }
    if (selected[1031]) { mark = body.GetPosition();
    try { body.Write(uint16(11)); body.Write(uint(x.Period)); }
    catch { Failure(mark, 11); } }
    if (selected[1032]) { mark = body.GetPosition();
    try { body.Write(uint16(12)); body.Write(uint(x.CurrentTime)); }
    catch { Failure(mark, 12); } }
    if (selected[1033]) { mark = body.GetPosition();
    try { body.Write(uint16(13)); body.Write(uint8(x.IsTeamMode ? 1 : 0)); }
    catch { Failure(mark, 13); } }
    if (selected[1034]) { mark = body.GetPosition();
    try { body.Write(uint16(14)); body.Write(uint8(x.IsForcedTeams ? 1 : 0)); }
    catch { Failure(mark, 14); } }
    Queue_CGameScriptHandlerPlaygroundInterface(x, path, depth);
    if (selected[214]) { try {
      Read_CGamePlayerInfo(x.LocalUser, path + ".LocalUser", depth+1);
    } catch { Section(26, path + ".LocalUser", Unreadable); } }
    if (selected[228]) { try {
      if ((setup || results) && !path.EndsWith(".ScriptHandler") && x.PageIsVisible) {
      Read_CGameManialinkPage(x.Page, path + ".Page", depth+1);
    }
    } catch { Section(40, path + ".Page", Unreadable); } }
    if (selected[248]) { try {
      Read_CGamePlaygroundClientScriptAPI(x.Playground, path + ".Playground", depth+1);
    } catch { Section(60, path + ".Playground", Unreadable); } }
    if (selected[275]) { try {
      Read_CGamePlaygroundUIConfig(x.UI, path + ".UI", depth+1);
    } catch { Section(87, path + ".UI", Unreadable); } }
    if (selected[275]) { try {
      Read_CGamePlaygroundUIConfig(x.ClientUI, path + ".ClientUI", depth+1);
    } catch { Section(87, path + ".ClientUI", Unreadable); } }
    if (selected[303]) { try {
      Read_CGameCtnChallenge(x.Map, path + ".Map", depth+1);
    } catch { Section(115, path + ".Map", Unreadable); } }
  }

void Queue_CGameManiaAppPlayground(CGameManiaAppPlayground@ x, const string &in path, uint depth = 0) {
    if (!selected[202]) return;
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
    if (!selected[204] || x is null) return;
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
    if (!selected[271] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(83, path, Limit); return; }
    objects++;
    if (x is null) { Section(83, path, Missing); return; }
    Section(83, path);
    uint64 mark;
    if (selected[1035]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(int(x.Now)); }
    catch { Failure(mark, 1); } }
    if (selected[1036]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(uint8(x.IsVisible ? 1 : 0)); }
    catch { Failure(mark, 2); } }
    if (selected[1037]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(uint8(x.EnableMenuNavigationInputs ? 1 : 0)); }
    catch { Failure(mark, 3); } }
    Queue_CGameManiaAppPlayground(x, path, depth);
    if (selected[214]) { try {
      Read_CGamePlayerInfo(x.LocalUser, path + ".LocalUser", depth+1);
    } catch { Section(26, path + ".LocalUser", Unreadable); } }
    if (selected[226]) { try {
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
    } catch { Section(38, path + ".UILayers", Unreadable); } }
    if (selected[248]) { try {
      Read_CGamePlaygroundClientScriptAPI(x.Playground, path + ".Playground", depth+1);
    } catch { Section(60, path + ".Playground", Unreadable); } }
    if (selected[275]) { try {
      Read_CGamePlaygroundUIConfig(x.UI, path + ".UI", depth+1);
    } catch { Section(87, path + ".UI", Unreadable); } }
    if (selected[275]) { try {
      Read_CGamePlaygroundUIConfig(x.ClientUI, path + ".ClientUI", depth+1);
    } catch { Section(87, path + ".ClientUI", Unreadable); } }
    if (selected[303]) { try {
      Read_CGameCtnChallenge(x.Map, path + ".Map", depth+1);
    } catch { Section(115, path + ".Map", Unreadable); } }
  }

void Read_CGamePlaygroundUIConfigMgr(CGamePlaygroundUIConfigMgr@ x, const string &in path, uint depth) {
    if (!selected[273] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(85, path, Limit); return; }
    objects++;
    if (x is null) { Section(85, path, Missing); return; }
    Section(85, path);
    uint64 mark;
    if (selected[1038]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(uint(x.UISequenceMaxDuration)); }
    catch { Failure(mark, 1); } }
    if (selected[1039]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(uint8(x.HoldLoadingScreen ? 1 : 0)); }
    catch { Failure(mark, 2); } }
    if (selected[275]) { try {
      Read_CGamePlaygroundUIConfig(x.UIAll, path + ".UIAll", depth+1);
    } catch { Section(87, path + ".UIAll", Unreadable); } }
    if (selected[275]) { try {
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
    } catch { Section(87, path + ".UI", Unreadable); } }
    if (selected[275]) { try {
      Read_CGamePlaygroundUIConfig(x.LocalPlayerConfig, path + ".LocalPlayerConfig", depth+1);
    } catch { Section(87, path + ".LocalPlayerConfig", Unreadable); } }
    if (selected[275]) { try {
      Read_CGamePlaygroundUIConfig(x.LocalPlayerConfig1, path + ".LocalPlayerConfig1", depth+1);
    } catch { Section(87, path + ".LocalPlayerConfig1", Unreadable); } }
    if (selected[275]) { try {
      Read_CGamePlaygroundUIConfig(x.LocalPlayerConfig2, path + ".LocalPlayerConfig2", depth+1);
    } catch { Section(87, path + ".LocalPlayerConfig2", Unreadable); } }
    if (selected[275]) { try {
      Read_CGamePlaygroundUIConfig(x.LocalPlayerConfig3, path + ".LocalPlayerConfig3", depth+1);
    } catch { Section(87, path + ".LocalPlayerConfig3", Unreadable); } }
    if (selected[226]) { try {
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
    } catch { Section(38, path + ".UILayers", Unreadable); } }
    if (selected[226]) { try {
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
    } catch { Section(38, path + ".UIReplayLayers", Unreadable); } }
  }

void QueueLayers(CGamePlaygroundUIConfig@ x, const string &in path) {
    if (!selected[204] || x is null) return;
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
    if (!selected[275] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(87, path, Limit); return; }
    objects++;
    if (x is null) { Section(87, path, Missing); return; }
    Section(87, path);
    uint64 mark;
    if (selected[1040]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(int(x.UISequence)); }
    catch { Failure(mark, 1); } }
    if (selected[1041]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(uint8(x.UISequenceIsCompleted ? 1 : 0)); }
    catch { Failure(mark, 2); } }
    if (selected[1042]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(uint(x.UISequence_CustomMTRefTime)); }
    catch { Failure(mark, 3); } }
    if (selected[1043]) { mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(uint8(x.UISequence_CanSkipIntroMT ? 1 : 0)); }
    catch { Failure(mark, 4); } }
    if (selected[1044]) { mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(int(x.CountdownEndTime)); }
    catch { Failure(mark, 5); } }
    if (selected[1045]) { mark = body.GetPosition();
    try { body.Write(uint16(6)); Vector(x.CountdownCoord); }
    catch { Failure(mark, 6); } }
    if (selected[1046]) { mark = body.GetPosition();
    try { body.Write(uint16(7)); body.Write(int(x.UIStatus)); }
    catch { Failure(mark, 7); } }
    if (selected[1047]) { mark = body.GetPosition();
    try { body.Write(uint16(8)); body.Write(int(x.BigMessageSound)); }
    catch { Failure(mark, 8); } }
    if (selected[1048]) { mark = body.GetPosition();
    try { body.Write(uint16(9)); body.Write(uint(x.BigMessageSoundVariant)); }
    catch { Failure(mark, 9); } }
    if (selected[1049]) { mark = body.GetPosition();
    try { body.Write(uint16(10)); body.Write(float(x.GaugeRatio)); }
    catch { Failure(mark, 10); } }
    if (selected[1050]) { mark = body.GetPosition();
    try { body.Write(uint16(11)); body.Write(uint(x.GaugeClan)); }
    catch { Failure(mark, 11); } }
    if (selected[1051]) { mark = body.GetPosition();
    try { body.Write(uint16(12)); body.Write(uint8(x.OverlayHideAll ? 1 : 0)); }
    catch { Failure(mark, 12); } }
    if (selected[1052]) { mark = body.GetPosition();
    try { body.Write(uint16(13)); body.Write(uint8(x.OverlayHideNotices ? 1 : 0)); }
    catch { Failure(mark, 13); } }
    if (selected[1053]) { mark = body.GetPosition();
    try { body.Write(uint16(14)); body.Write(uint8(x.OverlayHideMapInfo ? 1 : 0)); }
    catch { Failure(mark, 14); } }
    if (selected[1054]) { mark = body.GetPosition();
    try { body.Write(uint16(15)); body.Write(uint8(x.OverlayHideOpponentsInfo ? 1 : 0)); }
    catch { Failure(mark, 15); } }
    if (selected[1055]) { mark = body.GetPosition();
    try { body.Write(uint16(16)); body.Write(uint8(x.OverlayHideCheckPointList ? 1 : 0)); }
    catch { Failure(mark, 16); } }
    if (selected[1056]) { mark = body.GetPosition();
    try { body.Write(uint16(17)); body.Write(uint8(x.OverlayHideRoundScores ? 1 : 0)); }
    catch { Failure(mark, 17); } }
    if (selected[1057]) { mark = body.GetPosition();
    try { body.Write(uint16(18)); body.Write(uint8(x.OverlayHideCountdown ? 1 : 0)); }
    catch { Failure(mark, 18); } }
    if (selected[1058]) { mark = body.GetPosition();
    try { body.Write(uint16(19)); body.Write(uint8(x.OverlayHideGauges ? 1 : 0)); }
    catch { Failure(mark, 19); } }
    if (selected[1059]) { mark = body.GetPosition();
    try { body.Write(uint16(20)); body.Write(uint8(x.OverlayHide321Go ? 1 : 0)); }
    catch { Failure(mark, 20); } }
    if (selected[1060]) { mark = body.GetPosition();
    try { body.Write(uint16(21)); body.Write(uint8(x.OverlayHideBackground ? 1 : 0)); }
    catch { Failure(mark, 21); } }
    if (selected[1061]) { mark = body.GetPosition();
    try { body.Write(uint16(22)); body.Write(uint8(x.OverlayHideChrono ? 1 : 0)); }
    catch { Failure(mark, 22); } }
    if (selected[1062]) { mark = body.GetPosition();
    try { body.Write(uint16(23)); body.Write(uint8(x.OverlayHideSpeedAndDist ? 1 : 0)); }
    catch { Failure(mark, 23); } }
    if (selected[1063]) { mark = body.GetPosition();
    try { body.Write(uint16(24)); body.Write(uint8(x.OverlayHidePersonnalBestAndRank ? 1 : 0)); }
    catch { Failure(mark, 24); } }
    if (selected[1064]) { mark = body.GetPosition();
    try { body.Write(uint16(25)); body.Write(uint8(x.OverlayHidePosition ? 1 : 0)); }
    catch { Failure(mark, 25); } }
    if (selected[1065]) { mark = body.GetPosition();
    try { body.Write(uint16(26)); body.Write(uint8(x.OverlayHideCheckPointTime ? 1 : 0)); }
    catch { Failure(mark, 26); } }
    if (selected[1066]) { mark = body.GetPosition();
    try { body.Write(uint16(27)); body.Write(uint8(x.OverlayHideEndMapLadderRecap ? 1 : 0)); }
    catch { Failure(mark, 27); } }
    if (selected[1067]) { mark = body.GetPosition();
    try { body.Write(uint16(28)); body.Write(uint8(x.OverlayHideMultilapInfos ? 1 : 0)); }
    catch { Failure(mark, 28); } }
    if (selected[1068]) { mark = body.GetPosition();
    try { body.Write(uint16(29)); body.Write(uint8(x.OverlayHideSpectatorControllers ? 1 : 0)); }
    catch { Failure(mark, 29); } }
    if (selected[1069]) { mark = body.GetPosition();
    try { body.Write(uint16(30)); body.Write(uint8(x.OverlayHideSpectatorInfos ? 1 : 0)); }
    catch { Failure(mark, 30); } }
    if (selected[1070]) { mark = body.GetPosition();
    try { body.Write(uint16(31)); body.Write(int(x.ScoreTableVisibility)); }
    catch { Failure(mark, 31); } }
    if (selected[1071]) { mark = body.GetPosition();
    try { body.Write(uint16(32)); body.Write(int(x.SmallScoreTableVisibility)); }
    catch { Failure(mark, 32); } }
    if (selected[1072]) { mark = body.GetPosition();
    try { body.Write(uint16(33)); body.Write(uint8(x.ScoreTableOnlyManialink ? 1 : 0)); }
    catch { Failure(mark, 33); } }
    if (selected[1073]) { mark = body.GetPosition();
    try { body.Write(uint16(34)); body.Write(uint8(x.AltMenuNoDefaultScores ? 1 : 0)); }
    catch { Failure(mark, 34); } }
    if (selected[1074]) { mark = body.GetPosition();
    try { body.Write(uint16(35)); body.Write(uint8(x.AltMenuNoCustomScores ? 1 : 0)); }
    catch { Failure(mark, 35); } }
    if (selected[1075]) { mark = body.GetPosition();
    try { body.Write(uint16(36)); body.Write(uint8(x.OverlayScoreSummary ? 1 : 0)); }
    catch { Failure(mark, 36); } }
    if (selected[1076]) { mark = body.GetPosition();
    try { body.Write(uint16(37)); body.Write(uint(x.ScoreSummary_Player1.Value)); }
    catch { Failure(mark, 37); } }
    if (selected[1077]) { mark = body.GetPosition();
    try { body.Write(uint16(38)); body.Write(int(x.ScoreSummary_Points1)); }
    catch { Failure(mark, 38); } }
    if (selected[1078]) { mark = body.GetPosition();
    try { body.Write(uint16(39)); body.Write(int(x.ScoreSummary_RoundPoints1)); }
    catch { Failure(mark, 39); } }
    if (selected[1079]) { mark = body.GetPosition();
    try { body.Write(uint16(40)); body.Write(int(x.ScoreSummary_MatchPoints1)); }
    catch { Failure(mark, 40); } }
    if (selected[1080]) { mark = body.GetPosition();
    try { body.Write(uint16(41)); body.Write(float(x.ScoreSummary_Gauge1)); }
    catch { Failure(mark, 41); } }
    if (selected[1081]) { mark = body.GetPosition();
    try { body.Write(uint16(42)); body.Write(uint(x.ScoreSummary_Player2.Value)); }
    catch { Failure(mark, 42); } }
    if (selected[1082]) { mark = body.GetPosition();
    try { body.Write(uint16(43)); body.Write(int(x.ScoreSummary_Points2)); }
    catch { Failure(mark, 43); } }
    if (selected[1083]) { mark = body.GetPosition();
    try { body.Write(uint16(44)); body.Write(int(x.ScoreSummary_RoundPoints2)); }
    catch { Failure(mark, 44); } }
    if (selected[1084]) { mark = body.GetPosition();
    try { body.Write(uint16(45)); body.Write(int(x.ScoreSummary_MatchPoints2)); }
    catch { Failure(mark, 45); } }
    if (selected[1085]) { mark = body.GetPosition();
    try { body.Write(uint16(46)); body.Write(float(x.ScoreSummary_Gauge2)); }
    catch { Failure(mark, 46); } }
    if (selected[1086]) { mark = body.GetPosition();
    try { body.Write(uint16(47)); body.Write(uint8(x.ScreenIn3dHideScoreSummary ? 1 : 0)); }
    catch { Failure(mark, 47); } }
    if (selected[1087]) { mark = body.GetPosition();
    try { body.Write(uint16(48)); body.Write(uint8(x.ScreenIn3dHideVersus ? 1 : 0)); }
    catch { Failure(mark, 48); } }
    if (selected[1088]) { mark = body.GetPosition();
    try { body.Write(uint16(49)); body.Write(uint8(x.ForceSpectator ? 1 : 0)); }
    catch { Failure(mark, 49); } }
    if (selected[1089]) { mark = body.GetPosition();
    try { body.Write(uint16(50)); body.Write(uint(x.SpectatorForceCameraType)); }
    catch { Failure(mark, 50); } }
    if (selected[1090]) { mark = body.GetPosition();
    try { body.Write(uint16(51)); body.Write(uint(x.SpectatorAutoTarget.Value)); }
    catch { Failure(mark, 51); } }
    if (selected[1091]) { mark = body.GetPosition();
    try { body.Write(uint16(52)); body.Write(uint(x.SpectatorForcedTarget.Value)); }
    catch { Failure(mark, 52); } }
    if (selected[1092]) { mark = body.GetPosition();
    try { body.Write(uint16(53)); body.Write(int(x.SpectatorForcedClan)); }
    catch { Failure(mark, 53); } }
    if (selected[1093]) { mark = body.GetPosition();
    try { body.Write(uint16(54)); body.Write(float(x.SpectatorCamAutoLatitude)); }
    catch { Failure(mark, 54); } }
    if (selected[1094]) { mark = body.GetPosition();
    try { body.Write(uint16(55)); body.Write(float(x.SpectatorCamAutoLongitude)); }
    catch { Failure(mark, 55); } }
    if (selected[1095]) { mark = body.GetPosition();
    try { body.Write(uint16(56)); body.Write(float(x.SpectatorCamAutoRadius)); }
    catch { Failure(mark, 56); } }
    if (selected[1096]) { mark = body.GetPosition();
    try { body.Write(uint16(57)); body.Write(int(x.SpectatorObserverMode)); }
    catch { Failure(mark, 57); } }
    if (selected[226]) { try {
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
    } catch { Section(38, path + ".UILayers", Unreadable); } }
  }

void Read_CGamePlayerCameraSet(CGamePlayerCameraSet@ x, const string &in path, uint depth) {
    if (!selected[277] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(89, path, Limit); return; }
    objects++;
    if (x is null) { Section(89, path, Missing); return; }
    Section(89, path);
    uint64 mark;
    if (selected[1097]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(uint(x.SwitchDuration)); }
    catch { Failure(mark, 1); } }
    if (selected[1098]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(int(x.DefaultCam)); }
    catch { Failure(mark, 2); } }
    if (selected[278]) { try {
      Read_CGameControlCameraMaster(x.CamsMaster, path + ".CamsMaster", depth+1);
    } catch { Section(90, path + ".CamsMaster", Unreadable); } }
  }

void Read_CGameControlCameraMaster(CGameControlCameraMaster@ x, const string &in path, uint depth) {
    if (!selected[278] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(90, path, Limit); return; }
    objects++;
    if (x is null) { Section(90, path, Missing); return; }
    Section(90, path);
    uint64 mark;
    if (selected[1099]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(uint(x.CurrentCam)); }
    catch { Failure(mark, 1); } }
    if (selected[1100]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(uint8(x.IsSwitching ? 1 : 0)); }
    catch { Failure(mark, 2); } }
    if (selected[279]) { try {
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
    } catch { Section(91, path + ".ManagedCams", Unreadable); } }
  }

void Read_CGameControlCamera(CGameControlCamera@ x, const string &in path, uint depth) {
    if (!selected[279] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(91, path, Limit); return; }
    objects++;
    if (x is null) { Section(91, path, Missing); return; }
    Section(91, path);
    uint64 mark;
    if (selected[1101]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(uint8(x.IsActive ? 1 : 0)); }
    catch { Failure(mark, 1); } }
    if (selected[1102]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(uint8(x.IsFirstPerson ? 1 : 0)); }
    catch { Failure(mark, 2); } }
    if (selected[1103]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(uint(x.FollowedGameMobilId)); }
    catch { Failure(mark, 3); } }
    if (selected[1104]) { mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(float(x.Fov)); }
    catch { Failure(mark, 4); } }
    if (selected[1105]) { mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(float(x.NearZ)); }
    catch { Failure(mark, 5); } }
    if (selected[1106]) { mark = body.GetPosition();
    try { body.Write(uint16(6)); body.Write(float(x.FarZ)); }
    catch { Failure(mark, 6); } }
  }

void Read_CGameCamera(CGameCamera@ x, const string &in path, uint depth) {
    if (!selected[280] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(92, path, Limit); return; }
    objects++;
    if (x is null) { Section(92, path, Missing); return; }
    Section(92, path);
    uint64 mark;
    if (selected[1107]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(uint(x.GroupIndex)); }
    catch { Failure(mark, 1); } }
    if (selected[281]) { try {
      Read_CSceneCamera(x.SceneCamera, path + ".SceneCamera", depth+1);
    } catch { Section(93, path + ".SceneCamera", Unreadable); } }
  }

void Read_CSceneCamera(CSceneCamera@ x, const string &in path, uint depth) {
    if (!selected[281] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(93, path, Limit); return; }
    objects++;
    if (x is null) { Section(93, path, Missing); return; }
    Section(93, path);
    uint64 mark;
    if (selected[1108]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(uint8(x.IsActive ? 1 : 0)); }
    catch { Failure(mark, 1); } }
  }

void Read_CGameCtnMediaClipPlayer(CGameCtnMediaClipPlayer@ x, const string &in path, uint depth) {
    if (!selected[283] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(95, path, Limit); return; }
    objects++;
    if (x is null) { Section(95, path, Missing); return; }
    Section(95, path);
    uint64 mark;
    if (selected[1109]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(uint(x.LocalPlayerGameMobilId)); }
    catch { Failure(mark, 1); } }
    if (selected[285]) { try {
      Read_CGameCtnMediaClip(x.Clip, path + ".Clip", depth+1);
    } catch { Section(97, path + ".Clip", Unreadable); } }
  }

void Read_CGameCtnMediaClip(CGameCtnMediaClip@ x, const string &in path, uint depth) {
    if (!selected[285] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(97, path, Limit); return; }
    objects++;
    if (x is null) { Section(97, path, Missing); return; }
    Section(97, path);
    uint64 mark;
    if (selected[1110]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); if (!Wide(x.Name)) { Failure(mark, 1, Unsupported); } }
    catch { Failure(mark, 1); } }
    if (selected[1111]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(uint8(x.StopOnRespawn ? 1 : 0)); }
    catch { Failure(mark, 2); } }
    if (selected[1112]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(uint(x.LocalPlayerGhostId)); }
    catch { Failure(mark, 3); } }
    if (selected[368]) { try {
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
    } catch { Section(180, path + ".Tracks", Unreadable); } }
  }

void Read_CGameOfficialRecord(CGameOfficialRecord@ x, const string &in path, uint depth) {
    if (!selected[287] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(99, path, Limit); return; }
    objects++;
    if (x is null) { Section(99, path, Missing); return; }
    Section(99, path);
    uint64 mark;
    if (selected[1113]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(int(x.State)); }
    catch { Failure(mark, 1); } }
    if (selected[1114]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(uint8(x.IsAllowed ? 1 : 0)); }
    catch { Failure(mark, 2); } }
    if (selected[1115]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(uint8(x.IsRunning ? 1 : 0)); }
    catch { Failure(mark, 3); } }
    if (selected[1116]) { mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(uint8(x.IsBroken ? 1 : 0)); }
    catch { Failure(mark, 4); } }
    if (selected[1117]) { mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(uint8(x.IsCustom ? 1 : 0)); }
    catch { Failure(mark, 5); } }
    if (selected[1118]) { mark = body.GetPosition();
    try { body.Write(uint16(6)); body.Write(uint(x.RecordTime)); }
    catch { Failure(mark, 6); } }
    if (selected[1119]) { mark = body.GetPosition();
    try { body.Write(uint16(7)); body.Write(uint(x.Record)); }
    catch { Failure(mark, 7); } }
    if (selected[1120]) { mark = body.GetPosition();
    try { body.Write(uint16(8)); body.Write(uint(x.OldRecord)); }
    catch { Failure(mark, 8); } }
    if (selected[1121]) { mark = body.GetPosition();
    try { body.Write(uint16(9)); body.Write(uint8(x.MustUploadReplay ? 1 : 0)); }
    catch { Failure(mark, 9); } }
    if (selected[305]) { try {
      Read_CGameCtnChallengeInfo(x.ChallengeInfo, path + ".ChallengeInfo", depth+1);
    } catch { Section(117, path + ".ChallengeInfo", Unreadable); } }
  }

void Read_CTrackManiaScore(CTrackManiaScore@ x, const string &in path, uint depth) {
    if (!selected[288] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(100, path, Limit); return; }
    objects++;
    if (x is null) { Section(100, path, Missing); return; }
    Section(100, path);
    uint64 mark;
    if (selected[1122]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(uint(x.Score)); }
    catch { Failure(mark, 1); } }
    if (selected[1123]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(int(x.LastRaceDeltaPoints)); }
    catch { Failure(mark, 2); } }
    if (selected[1124]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(uint(x.LastRaceTime)); }
    catch { Failure(mark, 3); } }
    if (selected[1125]) { mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(uint(x.BestTime)); }
    catch { Failure(mark, 4); } }
    if (selected[1126]) { mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(uint(x.BestStuntsScore)); }
    catch { Failure(mark, 5); } }
    if (selected[1127]) { mark = body.GetPosition();
    try { body.Write(uint16(6)); body.Write(uint(x.LapsNbCheckpoint)); }
    catch { Failure(mark, 6); } }
    if (selected[1128]) { mark = body.GetPosition();
    try { body.Write(uint16(7)); body.Write(uint(x.RaceInputsDuration)); }
    catch { Failure(mark, 7); } }
    if (selected[1129]) { mark = body.GetPosition();
    try { body.Write(uint16(8)); body.Write(uint(x.RaceSimDataSimulationSeed)); }
    catch { Failure(mark, 8); } }
    if (selected[1130]) { mark = body.GetPosition();
    try { body.Write(uint16(9)); body.Write(uint(x.BestRaceInputsTimeStartInReplay)); }
    catch { Failure(mark, 9); } }
    if (selected[1131]) { mark = body.GetPosition();
    try { body.Write(uint16(10)); Text(x.StrRaceBestTime); }
    catch { Failure(mark, 10); } }
    if (selected[1132]) { mark = body.GetPosition();
    try { body.Write(uint16(11)); Text(x.StrPrevRaceTime); }
    catch { Failure(mark, 11); } }
    if (selected[1133]) { mark = body.GetPosition();
    try { body.Write(uint16(12)); Text(x.StrPrevRaceDeltaPoints); }
    catch { Failure(mark, 12); } }
    if (selected[1134]) { mark = body.GetPosition();
    try { body.Write(uint16(13)); Text(x.StrBestStuntsScore); }
    catch { Failure(mark, 13); } }
    if (selected[1135]) { mark = body.GetPosition();
    try { body.Write(uint16(14)); body.Write(uint(x.TeamNum)); }
    catch { Failure(mark, 14); } }
    if (selected[1136]) { mark = body.GetPosition();
    try { body.Write(uint16(15)); body.Write(int(x.Points)); }
    catch { Failure(mark, 15); } }
    if (selected[1137]) { mark = body.GetPosition();
    try { body.Write(uint16(16)); body.Write(int(x.PrevRaceDeltaPoints)); }
    catch { Failure(mark, 16); } }
    if (selected[291]) { try {
      Read_CTmRaceResultNod(x.BestRace, path + ".BestRace", depth+1);
    } catch { Section(103, path + ".BestRace", Unreadable); } }
    if (selected[291]) { try {
      Read_CTmRaceResultNod(x.BestLap, path + ".BestLap", depth+1);
    } catch { Section(103, path + ".BestLap", Unreadable); } }
    if (selected[291]) { try {
      Read_CTmRaceResultNod(x.PrevRace, path + ".PrevRace", depth+1);
    } catch { Section(103, path + ".PrevRace", Unreadable); } }
    if (selected[291]) { try {
      Read_CTmRaceResultNod(x.TempResult, path + ".TempResult", depth+1);
    } catch { Section(103, path + ".TempResult", Unreadable); } }
  }

void Read_CTmRaceRulesScore(CTmRaceRulesScore@ x, const string &in path, uint depth) {
    if (!selected[289] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(101, path, Limit); return; }
    objects++;
    if (x is null) { Section(101, path, Missing); return; }
    Section(101, path);
    uint64 mark;
    if (selected[1138]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(uint(x.TeamNum)); }
    catch { Failure(mark, 1); } }
    if (selected[1139]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(int(x.Points)); }
    catch { Failure(mark, 2); } }
    if (selected[1140]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(int(x.PrevRaceDeltaPoints)); }
    catch { Failure(mark, 3); } }
    if (selected[291]) { try {
      Read_CTmRaceResultNod(x.BestRace, path + ".BestRace", depth+1);
    } catch { Section(103, path + ".BestRace", Unreadable); } }
    if (selected[291]) { try {
      Read_CTmRaceResultNod(x.BestLap, path + ".BestLap", depth+1);
    } catch { Section(103, path + ".BestLap", Unreadable); } }
    if (selected[291]) { try {
      Read_CTmRaceResultNod(x.PrevRace, path + ".PrevRace", depth+1);
    } catch { Section(103, path + ".PrevRace", Unreadable); } }
    if (selected[291]) { try {
      Read_CTmRaceResultNod(x.TempResult, path + ".TempResult", depth+1);
    } catch { Section(103, path + ".TempResult", Unreadable); } }
  }

void Read_CTmRaceResultNod(CTmRaceResultNod@ x, const string &in path, uint depth) {
    if (!selected[291] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(103, path, Limit); return; }
    objects++;
    if (x is null) { Section(103, path, Missing); return; }
    Section(103, path);
    uint64 mark;
    if (selected[1141]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(int(x.Time)); }
    catch { Failure(mark, 1); } }
    if (selected[1142]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(int(x.StuntsScore)); }
    catch { Failure(mark, 2); } }
    if (selected[1143]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(int(x.NbRespawns)); }
    catch { Failure(mark, 3); } }
    if (selected[1144]) { mark = body.GetPosition();
    try { body.Write(uint16(4)); uint count = x.Checkpoints.Length;
      if (count > MaxItems) { Failure(mark, 4, Limit); }
      else {
        body.Write(count);
        for (uint j = 0; j < count && !Full(); j++) {
          body.Write(int(x.Checkpoints[j]));
        }
      } }
    catch { Failure(mark, 4); } }
  }

void Read_CGamePlaygroundControlScores(CGamePlaygroundControlScores@ x, const string &in path, uint depth) {
    if (!selected[293] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(105, path, Limit); return; }
    objects++;
    if (x is null) { Section(105, path, Missing); return; }
    Section(105, path);
    uint64 mark;
    if (selected[1145]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(uint8(x.Rank ? 1 : 0)); }
    catch { Failure(mark, 1); } }
    if (selected[1146]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(uint8(x.IsLocalPlayer ? 1 : 0)); }
    catch { Failure(mark, 2); } }
    if (selected[1147]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(uint8(x.IsSpectator ? 1 : 0)); }
    catch { Failure(mark, 3); } }
    if (selected[1148]) { mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(uint8(x.Score ? 1 : 0)); }
    catch { Failure(mark, 4); } }
    if (selected[1149]) { mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(uint8(x.ScoreInc ? 1 : 0)); }
    catch { Failure(mark, 5); } }
    if (selected[1150]) { mark = body.GetPosition();
    try { body.Write(uint16(6)); body.Write(uint8(x.LapScore ? 1 : 0)); }
    catch { Failure(mark, 6); } }
    if (selected[1151]) { mark = body.GetPosition();
    try { body.Write(uint16(7)); body.Write(uint8(x.CupModeResult ? 1 : 0)); }
    catch { Failure(mark, 7); } }
    if (selected[1152]) { mark = body.GetPosition();
    try { body.Write(uint16(8)); body.Write(uint8(x.NotPlaying ? 1 : 0)); }
    catch { Failure(mark, 8); } }
    if (selected[1153]) { mark = body.GetPosition();
    try { body.Write(uint16(9)); body.Write(uint(x.Page)); }
    catch { Failure(mark, 9); } }
    if (selected[1154]) { mark = body.GetPosition();
    try { body.Write(uint16(10)); body.Write(uint(x.PageCount)); }
    catch { Failure(mark, 10); } }
    if (selected[1155]) { mark = body.GetPosition();
    try { body.Write(uint16(11)); body.Write(uint(x.ListLineCount)); }
    catch { Failure(mark, 11); } }
    if (selected[1156]) { mark = body.GetPosition();
    try { body.Write(uint16(12)); body.Write(uint(x.ListColumnCount)); }
    catch { Failure(mark, 12); } }
  }

void Read_CTrackManiaControlPlayerInfoCard(CTrackManiaControlPlayerInfoCard@ x, const string &in path, uint depth) {
    if (!selected[295] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(107, path, Limit); return; }
    objects++;
    if (x is null) { Section(107, path, Missing); return; }
    Section(107, path);
    uint64 mark;
    if (selected[1157]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(uint8(x.ReadyToGoNext ? 1 : 0)); }
    catch { Failure(mark, 1); } }
    if (selected[1158]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); if (!Wide(x.StrPlayerName)) { Failure(mark, 2, Unsupported); } }
    catch { Failure(mark, 2); } }
    if (selected[1159]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); Text(x.StrCurrentRaceRank); }
    catch { Failure(mark, 3); } }
    if (selected[1160]) { mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(uint(x.SpectatorMode)); }
    catch { Failure(mark, 4); } }
    if (selected[1161]) { mark = body.GetPosition();
    try { body.Write(uint16(5)); Text(x.StrTotalRoundScore); }
    catch { Failure(mark, 5); } }
    if (selected[1162]) { mark = body.GetPosition();
    try { body.Write(uint16(6)); Text(x.StrLastRaceRoundScore); }
    catch { Failure(mark, 6); } }
    if (selected[1163]) { mark = body.GetPosition();
    try { body.Write(uint16(7)); Text(x.StrBestTimeOrScore); }
    catch { Failure(mark, 7); } }
    if (selected[1164]) { mark = body.GetPosition();
    try { body.Write(uint16(8)); Text(x.StrPlayerRaceBestTimeOrScoreDelay); }
    catch { Failure(mark, 8); } }
    if (selected[1165]) { mark = body.GetPosition();
    try { body.Write(uint16(9)); Text(x.StrPlayerBestRaceTime); }
    catch { Failure(mark, 9); } }
    if (selected[1166]) { mark = body.GetPosition();
    try { body.Write(uint16(10)); Text(x.StrPlayerBestRaceScore); }
    catch { Failure(mark, 10); } }
    if (selected[1167]) { mark = body.GetPosition();
    try { body.Write(uint16(11)); Text(x.StrRaceBestTime); }
    catch { Failure(mark, 11); } }
    if (selected[1168]) { mark = body.GetPosition();
    try { body.Write(uint16(12)); Text(x.StrPrevRaceTimeOrScore); }
    catch { Failure(mark, 12); } }
    if (selected[1169]) { mark = body.GetPosition();
    try { body.Write(uint16(13)); Text(x.StrOffsetFromBestAtCurrentCP_MmSsCc); }
    catch { Failure(mark, 13); } }
    if (selected[1170]) { mark = body.GetPosition();
    try { body.Write(uint16(14)); Text(x.StrRaceBestScore); }
    catch { Failure(mark, 14); } }
    if (selected[1171]) { mark = body.GetPosition();
    try { body.Write(uint16(15)); Text(x.StrScoreOffsetFromBestAtCurrentCP); }
    catch { Failure(mark, 15); } }
    if (selected[1172]) { mark = body.GetPosition();
    try { body.Write(uint16(16)); body.Write(uint8(x.IsStuntsMode ? 1 : 0)); }
    catch { Failure(mark, 16); } }
    if (selected[1173]) { mark = body.GetPosition();
    try { body.Write(uint16(17)); body.Write(uint8(x.IsRoundsMode ? 1 : 0)); }
    catch { Failure(mark, 17); } }
  }

void Read_CTrackManiaControlRaceScoreCard(CTrackManiaControlRaceScoreCard@ x, const string &in path, uint depth) {
    if (!selected[296] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(108, path, Limit); return; }
    objects++;
    if (x is null) { Section(108, path, Missing); return; }
    Section(108, path);
    uint64 mark;
    if (selected[1174]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); if (!Wide(x.StrName)) { Failure(mark, 1, Unsupported); } }
    catch { Failure(mark, 1); } }
    if (selected[1175]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); Text(x.StrRank); }
    catch { Failure(mark, 2); } }
    if (selected[1176]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); Text(x.StrScore); }
    catch { Failure(mark, 3); } }
    if (selected[1177]) { mark = body.GetPosition();
    try { body.Write(uint16(4)); Text(x.StrCheckpoint); }
    catch { Failure(mark, 4); } }
    if (selected[1178]) { mark = body.GetPosition();
    try { body.Write(uint16(5)); Text(x.StrLastRaceTime); }
    catch { Failure(mark, 5); } }
    if (selected[1179]) { mark = body.GetPosition();
    try { body.Write(uint16(6)); Text(x.StrBestTime); }
    catch { Failure(mark, 6); } }
    if (selected[1180]) { mark = body.GetPosition();
    try { body.Write(uint16(7)); Text(x.StrPrevRaceDeltaPoints); }
    catch { Failure(mark, 7); } }
    if (selected[1181]) { mark = body.GetPosition();
    try { body.Write(uint16(8)); Text(x.StrBestStuntsScore); }
    catch { Failure(mark, 8); } }
  }

void Read_CGameCtnGhost(CGameCtnGhost@ x, const string &in path, uint depth) {
    if (!selected[298] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(110, path, Limit); return; }
    objects++;
    if (x is null) { Section(110, path, Missing); return; }
    Section(110, path);
    uint64 mark;
    if (selected[1182]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(uint(x.Duration)); }
    catch { Failure(mark, 1); } }
    if (selected[1183]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(uint(x.Size)); }
    catch { Failure(mark, 2); } }
    if (selected[1184]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(uint(x.ModelIdentName.Value)); }
    catch { Failure(mark, 3); } }
    if (selected[1185]) { mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(int(x.ModelIdentCollection)); }
    catch { Failure(mark, 4); } }
    if (selected[1186]) { mark = body.GetPosition();
    try { body.Write(uint16(5)); Text(x.RecordingContext); }
    catch { Failure(mark, 5); } }
    if (selected[1187]) { mark = body.GetPosition();
    try { body.Write(uint16(6)); Vector(x.LightTrailColor); }
    catch { Failure(mark, 6); } }
    if (selected[1188]) { mark = body.GetPosition();
    try { body.Write(uint16(7)); body.Write(uint(x.RaceTime)); }
    catch { Failure(mark, 7); } }
    if (selected[1189]) { mark = body.GetPosition();
    try { body.Write(uint16(8)); body.Write(uint(x.NbRespawns)); }
    catch { Failure(mark, 8); } }
    if (selected[1190]) { mark = body.GetPosition();
    try { body.Write(uint16(9)); body.Write(uint(x.StuntsScore)); }
    catch { Failure(mark, 9); } }
    if (selected[1191]) { mark = body.GetPosition();
    try { body.Write(uint16(10)); body.Write(uint(x.EventsDuration)); }
    catch { Failure(mark, 10); } }
    if (selected[1192]) { mark = body.GetPosition();
    try { body.Write(uint16(11)); if (!Wide(x.GhostNickname)) { Failure(mark, 11, Unsupported); } }
    catch { Failure(mark, 11); } }
    if (selected[1193]) { mark = body.GetPosition();
    try { body.Write(uint16(12)); body.Write(uint(x.Id.Value)); }
    catch { Failure(mark, 12); } }
  }

void Read_CGameCtnReplayRecord(CGameCtnReplayRecord@ x, const string &in path, uint depth) {
    if (!selected[300] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(112, path, Limit); return; }
    objects++;
    if (x is null) { Section(112, path, Missing); return; }
    Section(112, path);
    uint64 mark;
    if (selected[1194]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(uint(x.Duration)); }
    catch { Failure(mark, 1); } }
    if (selected[285]) { try {
      Read_CGameCtnMediaClip(x.Clip, path + ".Clip", depth+1);
    } catch { Section(97, path + ".Clip", Unreadable); } }
    if (selected[298]) { try {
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
    } catch { Section(110, path + ".Ghosts", Unreadable); } }
    if (selected[303]) { try {
      Read_CGameCtnChallenge(x.Challenge, path + ".Challenge", depth+1);
    } catch { Section(115, path + ".Challenge", Unreadable); } }
  }

void Read_CGameHighScore(CGameHighScore@ x, const string &in path, uint depth) {
    if (!selected[302] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(114, path, Limit); return; }
    objects++;
    if (x is null) { Section(114, path, Missing); return; }
    Section(114, path);
    uint64 mark;
    if (selected[1195]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(uint(x.Time)); }
    catch { Failure(mark, 1); } }
    if (selected[1196]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); if (!Wide(x.Score)) { Failure(mark, 2, Unsupported); } }
    catch { Failure(mark, 2); } }
    if (selected[1197]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(uint(x.Rank)); }
    catch { Failure(mark, 3); } }
    if (selected[1198]) { mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(uint(x.Count)); }
    catch { Failure(mark, 4); } }
    if (selected[1199]) { mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(int(x.Medal)); }
    catch { Failure(mark, 5); } }
    if (selected[1200]) { mark = body.GetPosition();
    try { if (!setup) { body.Write(uint16(6)); if (!Wide(x.Name)) { Failure(mark, 6, Unsupported); } } else Skip(6, Excluded); }
    catch { Failure(mark, 6); } }
    if (selected[1201]) { mark = body.GetPosition();
    try { body.Write(uint16(7)); Text(x.GhostName); }
    catch { Failure(mark, 7); } }
  }

void Read_CGameCtnChallenge(CGameCtnChallenge@ x, const string &in path, uint depth) {
    if (!selected[303] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(115, path, Limit); return; }
    objects++;
    if (x is null) { Section(115, path, Missing); return; }
    Section(115, path);
    uint64 mark;
    if (selected[1202]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(uint(x.Id.Value)); }
    catch { Failure(mark, 1); } }
    if (selected[1203]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); Text(x.IdName); }
    catch { Failure(mark, 2); } }
    if (selected[1204]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); Text(x.EdChallengeId); }
    catch { Failure(mark, 3); } }
    if (selected[1205]) { mark = body.GetPosition();
    try { body.Write(uint16(4)); if (!Wide(x.MapName)) { Failure(mark, 4, Unsupported); } }
    catch { Failure(mark, 4); } }
    if (selected[1206]) { mark = body.GetPosition();
    try { body.Write(uint16(5)); Text(x.CollectionName); }
    catch { Failure(mark, 5); } }
    if (selected[1207]) { mark = body.GetPosition();
    try { body.Write(uint16(6)); Text(x.DecorationName); }
    catch { Failure(mark, 6); } }
    if (selected[1208]) { mark = body.GetPosition();
    try { body.Write(uint16(7)); if (!Wide(x.MapType)) { Failure(mark, 7, Unsupported); } }
    catch { Failure(mark, 7); } }
    if (selected[1209]) { mark = body.GetPosition();
    try { body.Write(uint16(8)); if (!Wide(x.MapStyle)) { Failure(mark, 8, Unsupported); } }
    catch { Failure(mark, 8); } }
    if (selected[1210]) { mark = body.GetPosition();
    try { body.Write(uint16(9)); body.Write(uint(x.TitleId.Value)); }
    catch { Failure(mark, 9); } }
    if (selected[1211]) { mark = body.GetPosition();
    try { body.Write(uint16(10)); body.Write(uint(x.TMObjective_AuthorTime)); }
    catch { Failure(mark, 10); } }
    if (selected[1212]) { mark = body.GetPosition();
    try { body.Write(uint16(11)); body.Write(uint(x.TMObjective_GoldTime)); }
    catch { Failure(mark, 11); } }
    if (selected[1213]) { mark = body.GetPosition();
    try { body.Write(uint16(12)); body.Write(uint(x.TMObjective_SilverTime)); }
    catch { Failure(mark, 12); } }
    if (selected[1214]) { mark = body.GetPosition();
    try { body.Write(uint16(13)); body.Write(uint(x.TMObjective_BronzeTime)); }
    catch { Failure(mark, 13); } }
    if (selected[1215]) { mark = body.GetPosition();
    try { body.Write(uint16(14)); body.Write(uint(x.TMObjective_NbLaps)); }
    catch { Failure(mark, 14); } }
    if (selected[1216]) { mark = body.GetPosition();
    try { body.Write(uint16(15)); body.Write(uint8(x.TMObjective_IsLapRace ? 1 : 0)); }
    catch { Failure(mark, 15); } }
    if (selected[1217]) { mark = body.GetPosition();
    try { body.Write(uint16(16)); if (!Wide(x.ObjectiveTextAuthor)) { Failure(mark, 16, Unsupported); } }
    catch { Failure(mark, 16); } }
    if (selected[1218]) { mark = body.GetPosition();
    try { body.Write(uint16(17)); if (!Wide(x.ObjectiveTextGold)) { Failure(mark, 17, Unsupported); } }
    catch { Failure(mark, 17); } }
    if (selected[1219]) { mark = body.GetPosition();
    try { body.Write(uint16(18)); if (!Wide(x.ObjectiveTextSilver)) { Failure(mark, 18, Unsupported); } }
    catch { Failure(mark, 18); } }
    if (selected[1220]) { mark = body.GetPosition();
    try { body.Write(uint16(19)); if (!Wide(x.ObjectiveTextBronze)) { Failure(mark, 19, Unsupported); } }
    catch { Failure(mark, 19); } }
    if (selected[1221]) { mark = body.GetPosition();
    try { body.Write(uint16(20)); body.Write(uint(x.CopperPrice)); }
    catch { Failure(mark, 20); } }
    if (selected[1222]) { mark = body.GetPosition();
    try { body.Write(uint16(21)); Vector(x.Size); }
    catch { Failure(mark, 21); } }
    if (selected[1223]) { mark = body.GetPosition();
    try { body.Write(uint16(22)); if (!Wide(x.MapTypeOrLegacyMode)) { Failure(mark, 22, Unsupported); } }
    catch { Failure(mark, 22); } }
    if (selected[1224]) { mark = body.GetPosition();
    try { body.Write(uint16(23)); body.Write(uint(x.VehicleName.Value)); }
    catch { Failure(mark, 23); } }
    if (selected[1225]) { mark = body.GetPosition();
    try { body.Write(uint16(24)); body.Write(int(x.VehicleCollection)); }
    catch { Failure(mark, 24); } }
    if (selected[1226]) { mark = body.GetPosition();
    try { body.Write(uint16(25)); body.Write(uint8(x.NeedUnlock ? 1 : 0)); }
    catch { Failure(mark, 25); } }
    if (selected[1227]) { mark = body.GetPosition();
    try { body.Write(uint16(26)); body.Write(int(x.Kind)); }
    catch { Failure(mark, 26); } }
    if (selected[1228]) { mark = body.GetPosition();
    try { body.Write(uint16(27)); body.Write(int(x.Difficulty)); }
    catch { Failure(mark, 27); } }
    if (selected[1229]) { mark = body.GetPosition();
    try { body.Write(uint16(28)); Vector(x.MapCoordTarget); }
    catch { Failure(mark, 28); } }
    if (selected[1230]) { mark = body.GetPosition();
    try { body.Write(uint16(29)); Vector(x.MapCoordOrigin); }
    catch { Failure(mark, 29); } }
    if (selected[1231]) { mark = body.GetPosition();
    try { body.Write(uint16(30)); body.Write(uint(x.VertexCount)); }
    catch { Failure(mark, 30); } }
    if (selected[1232]) { mark = body.GetPosition();
    try { body.Write(uint16(31)); body.Write(uint(x.DecoBaseHeightOffset)); }
    catch { Failure(mark, 31); } }
    if (selected[1233]) { mark = body.GetPosition();
    try { body.Write(uint16(32)); body.Write(uint(x.TargetTime)); }
    catch { Failure(mark, 32); } }
    if (selected[285]) { try {
      Read_CGameCtnMediaClip(x.ClipIntro, path + ".ClipIntro", depth+1);
    } catch { Section(97, path + ".ClipIntro", Unreadable); } }
    if (selected[285]) { try {
      Read_CGameCtnMediaClip(x.ClipAmbiance, path + ".ClipAmbiance", depth+1);
    } catch { Section(97, path + ".ClipAmbiance", Unreadable); } }
    if (selected[305]) { try {
      Read_CGameCtnChallengeInfo(x.MapInfo, path + ".MapInfo", depth+1);
    } catch { Section(117, path + ".MapInfo", Unreadable); } }
    if (selected[307]) { try {
      if (((mapActive && mapOffset == 0) || path == "GetApp().Challenge")) {
      Read_CGameCtnChallengeParameters(x.ChallengeParameters, path + ".ChallengeParameters", depth+1);
    }
    } catch { Section(119, path + ".ChallengeParameters", Unreadable); } }
    if (selected[313]) { try {
      if (mapActive && mapOffset == 0) {
      Read_CGameCtnCollection(x.Collection, path + ".Collection", depth+1);
    }
    } catch { Section(125, path + ".Collection", Unreadable); } }
    if (selected[315]) { try {
      if (mapActive && mapOffset == 0) {
      Read_CGameCtnDecoration(x.Decoration, path + ".Decoration", depth+1);
    }
    } catch { Section(127, path + ".Decoration", Unreadable); } }
    if (selected[358]) { try {
      Read_CGameCtnMediaClipGroup(x.ClipGroupInGame, path + ".ClipGroupInGame", depth+1);
    } catch { Section(170, path + ".ClipGroupInGame", Unreadable); } }
    if (selected[358]) { try {
      Read_CGameCtnMediaClipGroup(x.ClipGroupEndRace, path + ".ClipGroupEndRace", depth+1);
    } catch { Section(170, path + ".ClipGroupEndRace", Unreadable); } }
    if (selected[319]) { try {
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
    } catch { Section(131, path + ".Blocks", Unreadable); } }
    if (selected[319]) { try {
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
    } catch { Section(131, path + ".BakedBlocks", Unreadable); } }
    if (selected[325]) { try {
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
    } catch { Section(137, path + ".AnchoredObjects", Unreadable); } }
    if (selected[331]) { try {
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
    } catch { Section(143, path + ".TrafficElemDescs", Unreadable); } }
    if (selected[332]) { try {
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
    } catch { Section(144, path + ".CarMarksBuffer", Unreadable); } }
  }

void Read_CGameCtnChallengeInfo(CGameCtnChallengeInfo@ x, const string &in path, uint depth) {
    if (!selected[305] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(117, path, Limit); return; }
    objects++;
    if (x is null) { Section(117, path, Missing); return; }
    Section(117, path);
    uint64 mark;
    if (selected[1234]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); Text(x.MapUid); }
    catch { Failure(mark, 1); } }
    if (selected[1235]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); if (!Wide(x.Name)) { Failure(mark, 2, Unsupported); } }
    catch { Failure(mark, 2); } }
    if (selected[1236]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); if (!Wide(x.NameForUi)) { Failure(mark, 3, Unsupported); } }
    catch { Failure(mark, 3); } }
    if (selected[1237]) { mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(uint(x.CopperPrice)); }
    catch { Failure(mark, 4); } }
    if (selected[1238]) { mark = body.GetPosition();
    try { body.Write(uint16(5)); Text(x.CollectionName); }
    catch { Failure(mark, 5); } }
    if (selected[1239]) { mark = body.GetPosition();
    try { body.Write(uint16(6)); if (!Wide(x.MapType)) { Failure(mark, 6, Unsupported); } }
    catch { Failure(mark, 6); } }
    if (selected[1240]) { mark = body.GetPosition();
    try { body.Write(uint16(7)); if (!Wide(x.MapStyle)) { Failure(mark, 7, Unsupported); } }
    catch { Failure(mark, 7); } }
    if (selected[1241]) { mark = body.GetPosition();
    try { body.Write(uint16(8)); body.Write(uint8(x.IsPlayable ? 1 : 0)); }
    catch { Failure(mark, 8); } }
    if (selected[1242]) { mark = body.GetPosition();
    try { body.Write(uint16(9)); body.Write(uint(x.TMObjective_AuthorTime)); }
    catch { Failure(mark, 9); } }
    if (selected[1243]) { mark = body.GetPosition();
    try { body.Write(uint16(10)); body.Write(uint(x.TMObjective_GoldTime)); }
    catch { Failure(mark, 10); } }
    if (selected[1244]) { mark = body.GetPosition();
    try { body.Write(uint16(11)); body.Write(uint(x.TMObjective_SilverTime)); }
    catch { Failure(mark, 11); } }
    if (selected[1245]) { mark = body.GetPosition();
    try { body.Write(uint16(12)); body.Write(uint(x.TMObjective_BronzeTime)); }
    catch { Failure(mark, 12); } }
    if (selected[1246]) { mark = body.GetPosition();
    try { body.Write(uint16(13)); body.Write(uint8(x.TMObjective_IsLapRace ? 1 : 0)); }
    catch { Failure(mark, 13); } }
    if (selected[1247]) { mark = body.GetPosition();
    try { body.Write(uint16(14)); Vector(x.MapCoordOrigin); }
    catch { Failure(mark, 14); } }
    if (selected[1248]) { mark = body.GetPosition();
    try { body.Write(uint16(15)); Vector(x.MapCoordTarget); }
    catch { Failure(mark, 15); } }
    if (selected[1249]) { mark = body.GetPosition();
    try { body.Write(uint16(16)); body.Write(int(x.Kind)); }
    catch { Failure(mark, 16); } }
    if (selected[1250]) { mark = body.GetPosition();
    try { body.Write(uint16(17)); body.Write(uint8(x.LapRace ? 1 : 0)); }
    catch { Failure(mark, 17); } }
    if (selected[1251]) { mark = body.GetPosition();
    try { body.Write(uint16(18)); body.Write(uint8(x.Selected ? 1 : 0)); }
    catch { Failure(mark, 18); } }
    if (selected[1252]) { mark = body.GetPosition();
    try { body.Write(uint16(19)); body.Write(uint8(x.Unlocked ? 1 : 0)); }
    catch { Failure(mark, 19); } }
    if (selected[1253]) { mark = body.GetPosition();
    try { body.Write(uint16(20)); body.Write(uint8(x.CreatedWithEditorSimple ? 1 : 0)); }
    catch { Failure(mark, 20); } }
    if (selected[1254]) { mark = body.GetPosition();
    try { body.Write(uint16(21)); body.Write(int(x.Medal)); }
    catch { Failure(mark, 21); } }
    if (selected[1255]) { mark = body.GetPosition();
    try { body.Write(uint16(22)); body.Write(int(x.OfficialMedal)); }
    catch { Failure(mark, 22); } }
    if (selected[1256]) { mark = body.GetPosition();
    try { body.Write(uint16(23)); body.Write(uint(x.BestTime)); }
    catch { Failure(mark, 23); } }
    if (selected[1257]) { mark = body.GetPosition();
    try { body.Write(uint16(24)); body.Write(uint(x.OfficialBestRecord)); }
    catch { Failure(mark, 24); } }
    if (selected[1258]) { mark = body.GetPosition();
    try { body.Write(uint16(25)); body.Write(uint(x.GoldTime)); }
    catch { Failure(mark, 25); } }
    if (selected[1259]) { mark = body.GetPosition();
    try { body.Write(uint16(26)); body.Write(uint(x.OfficialSkillMedal)); }
    catch { Failure(mark, 26); } }
    if (selected[302]) { try {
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
    } catch { Section(114, path + ".SoloScores", Unreadable); } }
  }

void Read_CGameCtnChallengeParameters(CGameCtnChallengeParameters@ x, const string &in path, uint depth) {
    if (!selected[307] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(119, path, Limit); return; }
    objects++;
    if (x is null) { Section(119, path, Missing); return; }
    Section(119, path);
    uint64 mark;
    if (selected[1260]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(uint(x.AuthorScore)); }
    catch { Failure(mark, 1); } }
    if (selected[1261]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(uint(x.AuthorTime)); }
    catch { Failure(mark, 2); } }
    if (selected[1262]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(uint(x.GoldTime)); }
    catch { Failure(mark, 3); } }
    if (selected[1263]) { mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(uint(x.SilverTime)); }
    catch { Failure(mark, 4); } }
    if (selected[1264]) { mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(uint(x.BronzeTime)); }
    catch { Failure(mark, 5); } }
    if (selected[1265]) { mark = body.GetPosition();
    try { body.Write(uint16(6)); if (!Wide(x.MapType)) { Failure(mark, 6, Unsupported); } }
    catch { Failure(mark, 6); } }
    if (selected[1266]) { mark = body.GetPosition();
    try { body.Write(uint16(7)); if (!Wide(x.MapStyle)) { Failure(mark, 7, Unsupported); } }
    catch { Failure(mark, 7); } }
    if (selected[1267]) { mark = body.GetPosition();
    try { body.Write(uint16(8)); if (!Wide(x.Type)) { Failure(mark, 8, Unsupported); } }
    catch { Failure(mark, 8); } }
    if (selected[1268]) { mark = body.GetPosition();
    try { body.Write(uint16(9)); if (!Wide(x.Style)) { Failure(mark, 9, Unsupported); } }
    catch { Failure(mark, 9); } }
    if (selected[1269]) { mark = body.GetPosition();
    try { body.Write(uint16(10)); body.Write(uint8(x.IsValidatedForScriptModes ? 1 : 0)); }
    catch { Failure(mark, 10); } }
    if (selected[298]) { try {
      Read_CGameCtnGhost(x.RaceValidateGhost, path + ".RaceValidateGhost", depth+1);
    } catch { Section(110, path + ".RaceValidateGhost", Unreadable); } }
  }

void Read_CGameCtnCampaign(CGameCtnCampaign@ x, const string &in path, uint depth) {
    if (!selected[309] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(121, path, Limit); return; }
    objects++;
    if (x is null) { Section(121, path, Missing); return; }
    Section(121, path);
    uint64 mark;
    if (selected[1270]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(uint(x.CollectionId.Value)); }
    catch { Failure(mark, 1); } }
    if (selected[1271]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(uint(x.IconId.Value)); }
    catch { Failure(mark, 2); } }
    if (selected[1272]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); if (!Wide(x.Name)) { Failure(mark, 3, Unsupported); } }
    catch { Failure(mark, 3); } }
    if (selected[1273]) { mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(int(x.Type)); }
    catch { Failure(mark, 4); } }
    if (selected[1274]) { mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(uint(x.Index)); }
    catch { Failure(mark, 5); } }
    if (selected[1275]) { mark = body.GetPosition();
    try { body.Write(uint16(6)); body.Write(int(x.UnlockType)); }
    catch { Failure(mark, 6); } }
    if (selected[1276]) { mark = body.GetPosition();
    try { body.Write(uint16(7)); body.Write(int(x.RequiredPlayersCount)); }
    catch { Failure(mark, 7); } }
    if (selected[1277]) { mark = body.GetPosition();
    try { body.Write(uint16(8)); body.Write(uint8(x.IsInternal ? 1 : 0)); }
    catch { Failure(mark, 8); } }
    if (selected[1278]) { mark = body.GetPosition();
    try { body.Write(uint16(9)); if (!Wide(x.UnlockedByCampaign)) { Failure(mark, 9, Unsupported); } }
    catch { Failure(mark, 9); } }
    if (selected[1279]) { mark = body.GetPosition();
    try { body.Write(uint16(10)); body.Write(uint(x.NbMedals)); }
    catch { Failure(mark, 10); } }
    if (selected[1280]) { mark = body.GetPosition();
    try { body.Write(uint16(11)); body.Write(uint(x.NbBronzeMedals)); }
    catch { Failure(mark, 11); } }
    if (selected[1281]) { mark = body.GetPosition();
    try { body.Write(uint16(12)); body.Write(uint(x.NbSilverMedals)); }
    catch { Failure(mark, 12); } }
    if (selected[1282]) { mark = body.GetPosition();
    try { body.Write(uint16(13)); body.Write(uint(x.NbGoldMedals)); }
    catch { Failure(mark, 13); } }
    if (selected[1283]) { mark = body.GetPosition();
    try { body.Write(uint16(14)); body.Write(uint(x.NbAuthorMedals)); }
    catch { Failure(mark, 14); } }
    if (selected[1284]) { mark = body.GetPosition();
    try { body.Write(uint16(15)); body.Write(int(x.Medal)); }
    catch { Failure(mark, 15); } }
    if (selected[1285]) { mark = body.GetPosition();
    try { body.Write(uint16(16)); if (!Wide(x.ModeScriptName)) { Failure(mark, 16, Unsupported); } }
    catch { Failure(mark, 16); } }
    if (selected[311]) { try {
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
    } catch { Section(123, path + ".ChallengeGroups", Unreadable); } }
  }

void Read_CGameCtnChallengeGroup(CGameCtnChallengeGroup@ x, const string &in path, uint depth) {
    if (!selected[311] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(123, path, Limit); return; }
    objects++;
    if (x is null) { Section(123, path, Missing); return; }
    Section(123, path);
    uint64 mark;
    if (selected[1286]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); if (!Wide(x.Name)) { Failure(mark, 1, Unsupported); } }
    catch { Failure(mark, 1); } }
    if (selected[1287]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(int(x.Medal)); }
    catch { Failure(mark, 2); } }
    if (selected[1288]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(uint8(x.Unlocked ? 1 : 0)); }
    catch { Failure(mark, 3); } }
  }

void Read_CGameCtnCollection(CGameCtnCollection@ x, const string &in path, uint depth) {
    if (!selected[313] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(125, path, Limit); return; }
    objects++;
    if (x is null) { Section(125, path, Missing); return; }
    Section(125, path);
    uint64 mark;
    if (selected[1289]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(int(x.CollectionId)); }
    catch { Failure(mark, 1); } }
    if (selected[1290]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); if (!Wide(x.DisplayName)) { Failure(mark, 2, Unsupported); } }
    catch { Failure(mark, 2); } }
    if (selected[1291]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(float(x.SquareSize)); }
    catch { Failure(mark, 3); } }
    if (selected[1292]) { mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(float(x.SquareHeight)); }
    catch { Failure(mark, 4); } }
    if (selected[1293]) { mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(float(x.BoardSquareHeight)); }
    catch { Failure(mark, 5); } }
    if (selected[1294]) { mark = body.GetPosition();
    try { body.Write(uint16(6)); body.Write(float(x.BoardSquareBorder)); }
    catch { Failure(mark, 6); } }
    if (selected[1295]) { mark = body.GetPosition();
    try { body.Write(uint16(7)); body.Write(float(x.TerrainHeightOffset)); }
    catch { Failure(mark, 7); } }
    if (selected[1296]) { mark = body.GetPosition();
    try { body.Write(uint16(8)); body.Write(uint8(x.IsWaterMultiHeight ? 1 : 0)); }
    catch { Failure(mark, 8); } }
    if (selected[1297]) { mark = body.GetPosition();
    try { body.Write(uint16(9)); body.Write(float(x.CameraMinHeight)); }
    catch { Failure(mark, 9); } }
    if (selected[1298]) { mark = body.GetPosition();
    try { body.Write(uint16(10)); body.Write(uint(x.VehicleName.Value)); }
    catch { Failure(mark, 10); } }
    if (selected[1299]) { mark = body.GetPosition();
    try { body.Write(uint16(11)); body.Write(int(x.VehicleCollection)); }
    catch { Failure(mark, 11); } }
    if (selected[1300]) { mark = body.GetPosition();
    try { body.Write(uint16(12)); body.Write(uint(x.Water0_Id.Value)); }
    catch { Failure(mark, 12); } }
    if (selected[1301]) { mark = body.GetPosition();
    try { body.Write(uint16(13)); body.Write(float(x.Water0_OffsetTop)); }
    catch { Failure(mark, 13); } }
    if (selected[1302]) { mark = body.GetPosition();
    try { body.Write(uint16(14)); body.Write(float(x.Water0_OffsetBottom)); }
    catch { Failure(mark, 14); } }
    if (selected[1303]) { mark = body.GetPosition();
    try { body.Write(uint16(15)); body.Write(uint(x.Water1_Id.Value)); }
    catch { Failure(mark, 15); } }
    if (selected[1304]) { mark = body.GetPosition();
    try { body.Write(uint16(16)); body.Write(float(x.Water1_OffsetTop)); }
    catch { Failure(mark, 16); } }
    if (selected[1305]) { mark = body.GetPosition();
    try { body.Write(uint16(17)); body.Write(float(x.Water1_OffsetBottom)); }
    catch { Failure(mark, 17); } }
    if (selected[1306]) { mark = body.GetPosition();
    try { body.Write(uint16(18)); body.Write(float(x.WaterTop)); }
    catch { Failure(mark, 18); } }
    if (selected[1307]) { mark = body.GetPosition();
    try { body.Write(uint16(19)); Vector(x.MapRectMin); }
    catch { Failure(mark, 19); } }
    if (selected[1308]) { mark = body.GetPosition();
    try { body.Write(uint16(20)); Vector(x.MapRectMax); }
    catch { Failure(mark, 20); } }
  }

void Read_CGameCtnDecoration(CGameCtnDecoration@ x, const string &in path, uint depth) {
    if (!selected[315] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(127, path, Limit); return; }
    objects++;
    if (x is null) { Section(127, path, Missing); return; }
    Section(127, path);
    uint64 mark;
    if (selected[1309]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); Text(x.IdName); }
    catch { Failure(mark, 1); } }
    if (selected[1310]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); if (!Wide(x.Name)) { Failure(mark, 2, Unsupported); } }
    catch { Failure(mark, 2); } }
    if (selected[1311]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(uint8(x.IsWaterOutsidePlayField ? 1 : 0)); }
    catch { Failure(mark, 3); } }
    if (selected[1312]) { mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(uint(x.DecorationZoneFrontierId.Value)); }
    catch { Failure(mark, 4); } }
    if (selected[1313]) { mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(int(x.CollectionId)); }
    catch { Failure(mark, 5); } }
    if (selected[317]) { try {
      if (mapActive && mapOffset == 0) {
      Read_CGameCtnDecorationMood(x.DecoMood, path + ".DecoMood", depth+1);
    }
    } catch { Section(129, path + ".DecoMood", Unreadable); } }
  }

void Read_CGameCtnDecorationMood(CGameCtnDecorationMood@ x, const string &in path, uint depth) {
    if (!selected[317] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(129, path, Limit); return; }
    objects++;
    if (x is null) { Section(129, path, Missing); return; }
    Section(129, path);
    uint64 mark;
    if (selected[1314]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); Text(x.IdName); }
    catch { Failure(mark, 1); } }
    if (selected[1315]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(float(x.Latitude)); }
    catch { Failure(mark, 2); } }
    if (selected[1316]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(float(x.Longitude)); }
    catch { Failure(mark, 3); } }
    if (selected[1317]) { mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(float(x.DeltaGMT)); }
    catch { Failure(mark, 4); } }
    if (selected[1318]) { mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(float(x.SunMoonIntensity)); }
    catch { Failure(mark, 5); } }
    if (selected[1319]) { mark = body.GetPosition();
    try { body.Write(uint16(6)); Text(x.TimeSunRise); }
    catch { Failure(mark, 6); } }
    if (selected[1320]) { mark = body.GetPosition();
    try { body.Write(uint16(7)); Text(x.TimeSunFall); }
    catch { Failure(mark, 7); } }
    if (selected[1321]) { mark = body.GetPosition();
    try { body.Write(uint16(8)); body.Write(uint8(x.EnableStars ? 1 : 0)); }
    catch { Failure(mark, 8); } }
  }

void Read_CGameCtnBlock(CGameCtnBlock@ x, const string &in path, uint depth) {
    if (!selected[319] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(131, path, Limit); return; }
    objects++;
    if (x is null) { Section(131, path, Missing); return; }
    Section(131, path);
    uint64 mark;
    if (selected[1322]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); Text(x.IdName); }
    catch { Failure(mark, 1); } }
    if (selected[1323]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(uint(x.DescId.Value)); }
    catch { Failure(mark, 2); } }
    if (selected[1324]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(int(x.CollectionId)); }
    catch { Failure(mark, 3); } }
    if (selected[1325]) { mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(uint(x.CoordX)); }
    catch { Failure(mark, 4); } }
    if (selected[1326]) { mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(uint(x.CoordY)); }
    catch { Failure(mark, 5); } }
    if (selected[1327]) { mark = body.GetPosition();
    try { body.Write(uint16(6)); body.Write(uint(x.CoordZ)); }
    catch { Failure(mark, 6); } }
    if (selected[1328]) { mark = body.GetPosition();
    try { body.Write(uint16(7)); Vector(x.Coord); }
    catch { Failure(mark, 7); } }
    if (selected[1329]) { mark = body.GetPosition();
    try { body.Write(uint16(8)); body.Write(int(x.Dir)); }
    catch { Failure(mark, 8); } }
    if (selected[1330]) { mark = body.GetPosition();
    try { body.Write(uint16(9)); body.Write(int(x.Direction)); }
    catch { Failure(mark, 9); } }
    if (selected[1331]) { mark = body.GetPosition();
    try { body.Write(uint16(10)); body.Write(uint(x.MobilIndex)); }
    catch { Failure(mark, 10); } }
    if (selected[1332]) { mark = body.GetPosition();
    try { body.Write(uint16(11)); body.Write(uint8(x.CanHaveAnchor ? 1 : 0)); }
    catch { Failure(mark, 11); } }
    if (selected[1333]) { mark = body.GetPosition();
    try { body.Write(uint16(12)); body.Write(uint(x.BlockScriptId)); }
    catch { Failure(mark, 12); } }
    if (selected[321]) { try {
      Read_CGameCtnBlockInfo(x.BlockInfo, path + ".BlockInfo", depth+1);
    } catch { Section(133, path + ".BlockInfo", Unreadable); } }
    if (selected[321]) { try {
      Read_CGameCtnBlockInfo(x.BlockModel, path + ".BlockModel", depth+1);
    } catch { Section(133, path + ".BlockModel", Unreadable); } }
    if (selected[323]) { try {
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
    } catch { Section(135, path + ".BlockUnits", Unreadable); } }
    if (selected[323]) { try {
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
    } catch { Section(135, path + ".BlockUnitsE", Unreadable); } }
    if (selected[329]) { try {
      Read_CGameWaypointSpecialProperty(x.WaypointSpecialProperty, path + ".WaypointSpecialProperty", depth+1);
    } catch { Section(141, path + ".WaypointSpecialProperty", Unreadable); } }
  }

void Read_CGameCtnBlockInfo(CGameCtnBlockInfo@ x, const string &in path, uint depth) {
    if (!selected[321] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(133, path, Limit); return; }
    objects++;
    if (x is null) { Section(133, path, Missing); return; }
    Section(133, path);
    uint64 mark;
    if (selected[1334]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); Text(x.IdName); }
    catch { Failure(mark, 1); } }
    if (selected[1335]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); if (!Wide(x.NameE)) { Failure(mark, 2, Unsupported); } }
    catch { Failure(mark, 2); } }
    if (selected[1336]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(int(x.EdWaypointType)); }
    catch { Failure(mark, 3); } }
    if (selected[1337]) { mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(int(x.BaseType)); }
    catch { Failure(mark, 4); } }
    if (selected[1338]) { mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(int(x.Dir)); }
    catch { Failure(mark, 5); } }
    if (selected[1339]) { mark = body.GetPosition();
    try { body.Write(uint16(6)); body.Write(uint8(x.EdNoRespawn ? 1 : 0)); }
    catch { Failure(mark, 6); } }
    if (selected[1340]) { mark = body.GetPosition();
    try { body.Write(uint16(7)); body.Write(uint8(x.IsRoad ? 1 : 0)); }
    catch { Failure(mark, 7); } }
    if (selected[1341]) { mark = body.GetPosition();
    try { body.Write(uint16(8)); body.Write(uint8(x.IsTerrain ? 1 : 0)); }
    catch { Failure(mark, 8); } }
    if (selected[1342]) { mark = body.GetPosition();
    try { body.Write(uint16(9)); body.Write(uint8(x.IsPodium ? 1 : 0)); }
    catch { Failure(mark, 9); } }
    if (selected[1343]) { mark = body.GetPosition();
    try { body.Write(uint16(10)); body.Write(int(x.WaypointType)); }
    catch { Failure(mark, 10); } }
    if (selected[1344]) { mark = body.GetPosition();
    try { body.Write(uint16(11)); body.Write(int(x.WayPointType)); }
    catch { Failure(mark, 11); } }
    if (selected[1345]) { mark = body.GetPosition();
    try { body.Write(uint16(12)); body.Write(uint8(x.NoRespawn ? 1 : 0)); }
    catch { Failure(mark, 12); } }
    if (selected[1346]) { mark = body.GetPosition();
    try { body.Write(uint16(13)); body.Write(uint8(x.IsPillar ? 1 : 0)); }
    catch { Failure(mark, 13); } }
    if (selected[1347]) { mark = body.GetPosition();
    try { body.Write(uint16(14)); body.Write(uint(x.SymmetricalBlockInfoId.Value)); }
    catch { Failure(mark, 14); } }
    if (selected[1348]) { mark = body.GetPosition();
    try { body.Write(uint16(15)); body.Write(int(x.CollectionId)); }
    catch { Failure(mark, 15); } }
    if (selected[1349]) { mark = body.GetPosition();
    try { body.Write(uint16(16)); body.Write(uint8(x.SpawnUnderground ? 1 : 0)); }
    catch { Failure(mark, 16); } }
    if (selected[329]) { try {
      Read_CGameWaypointSpecialProperty(x.WaypointSpecialProperty, path + ".WaypointSpecialProperty", depth+1);
    } catch { Section(141, path + ".WaypointSpecialProperty", Unreadable); } }
  }

void Read_CGameCtnBlockUnit(CGameCtnBlockUnit@ x, const string &in path, uint depth) {
    if (!selected[323] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(135, path, Limit); return; }
    objects++;
    if (x is null) { Section(135, path, Missing); return; }
    Section(135, path);
    uint64 mark;
    if (selected[1350]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(uint(x.PlacePylons)); }
    catch { Failure(mark, 1); } }
    if (selected[1351]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(uint(x.AcceptPylons)); }
    catch { Failure(mark, 2); } }
    if (selected[1352]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); Vector(x.Offset); }
    catch { Failure(mark, 3); } }
  }

void Read_CGameCtnAnchoredObject(CGameCtnAnchoredObject@ x, const string &in path, uint depth) {
    if (!selected[325] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(137, path, Limit); return; }
    objects++;
    if (x is null) { Section(137, path, Missing); return; }
    Section(137, path);
    uint64 mark;
    if (selected[1353]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); Vector(x.BlockUnitCoord); }
    catch { Failure(mark, 1); } }
    if (selected[1354]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(uint(x.AnchorTreeId.Value)); }
    catch { Failure(mark, 2); } }
    if (selected[1355]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); Vector(x.AbsolutePosition); }
    catch { Failure(mark, 3); } }
    if (selected[1356]) { mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(float(x.Yaw)); }
    catch { Failure(mark, 4); } }
    if (selected[1357]) { mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(float(x.Pitch)); }
    catch { Failure(mark, 5); } }
    if (selected[1358]) { mark = body.GetPosition();
    try { body.Write(uint16(6)); body.Write(float(x.Roll)); }
    catch { Failure(mark, 6); } }
    if (selected[1359]) { mark = body.GetPosition();
    try { body.Write(uint16(7)); body.Write(uint8(x.IsFlying ? 1 : 0)); }
    catch { Failure(mark, 7); } }
    if (selected[1360]) { mark = body.GetPosition();
    try { body.Write(uint16(8)); body.Write(float(x.Scale)); }
    catch { Failure(mark, 8); } }
    if (selected[1361]) { mark = body.GetPosition();
    try { body.Write(uint16(9)); body.Write(uint8(x.IsLocationInitialised ? 1 : 0)); }
    catch { Failure(mark, 9); } }
    if (selected[1362]) { mark = body.GetPosition();
    try { body.Write(uint16(10)); Vector(x.BlockLocation); }
    catch { Failure(mark, 10); } }
    if (selected[1363]) { mark = body.GetPosition();
    try { body.Write(uint16(11)); Vector(x.LocationInBlock); }
    catch { Failure(mark, 11); } }
    if (selected[327]) { try {
      Read_CGameItemModel(x.ItemModel, path + ".ItemModel", depth+1);
    } catch { Section(139, path + ".ItemModel", Unreadable); } }
    if (selected[329]) { try {
      Read_CGameWaypointSpecialProperty(x.WaypointSpecialProperty, path + ".WaypointSpecialProperty", depth+1);
    } catch { Section(141, path + ".WaypointSpecialProperty", Unreadable); } }
  }

void Read_CGameItemModel(CGameItemModel@ x, const string &in path, uint depth) {
    if (!selected[327] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(139, path, Limit); return; }
    objects++;
    if (x is null) { Section(139, path, Missing); return; }
    Section(139, path);
    uint64 mark;
    if (selected[1364]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); Text(x.IdName); }
    catch { Failure(mark, 1); } }
    if (selected[1365]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); if (!Wide(x.NameE)) { Failure(mark, 2, Unsupported); } }
    catch { Failure(mark, 2); } }
    if (selected[1366]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(int(x.ItemTypeE)); }
    catch { Failure(mark, 3); } }
    if (selected[1367]) { mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(int(x.CollectionId)); }
    catch { Failure(mark, 4); } }
    if (selected[1368]) { mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(uint8(x.HasPath ? 1 : 0)); }
    catch { Failure(mark, 5); } }
    if (selected[1369]) { mark = body.GetPosition();
    try { body.Write(uint16(6)); body.Write(uint8(x.CanFly ? 1 : 0)); }
    catch { Failure(mark, 6); } }
    if (selected[1370]) { mark = body.GetPosition();
    try { body.Write(uint16(7)); body.Write(int(x.DefaultCam)); }
    catch { Failure(mark, 7); } }
    if (selected[1371]) { mark = body.GetPosition();
    try { body.Write(uint16(8)); body.Write(int(x.WaypointType)); }
    catch { Failure(mark, 8); } }
    if (selected[1372]) { mark = body.GetPosition();
    try { body.Write(uint16(9)); Vector(x.GroundPoint); }
    catch { Failure(mark, 9); } }
    if (selected[1373]) { mark = body.GetPosition();
    try { body.Write(uint16(10)); body.Write(int(x.ItemType)); }
    catch { Failure(mark, 10); } }
    if (selected[1374]) { mark = body.GetPosition();
    try { body.Write(uint16(11)); body.Write(uint(x.Occupation)); }
    catch { Failure(mark, 11); } }
  }

void Read_CGameWaypointSpecialProperty(CGameWaypointSpecialProperty@ x, const string &in path, uint depth) {
    if (!selected[329] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(141, path, Limit); return; }
    objects++;
    if (x is null) { Section(141, path, Missing); return; }
    Section(141, path);
    uint64 mark;
    if (selected[1375]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); Text(x.Tag); }
    catch { Failure(mark, 1); } }
    if (selected[1376]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(uint(x.Order)); }
    catch { Failure(mark, 2); } }
  }

void Read_CGameCtnChallengeTrafficElemDesc(CGameCtnChallengeTrafficElemDesc@ x, const string &in path, uint depth) {
    if (!selected[331] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(143, path, Limit); return; }
    objects++;
    if (x is null) { Section(143, path, Missing); return; }
    Section(143, path);
    uint64 mark;
    if (selected[1377]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(uint(x.ElemId.Value)); }
    catch { Failure(mark, 1); } }
    if (selected[1378]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(uint(x.PathId.Value)); }
    catch { Failure(mark, 2); } }
    if (selected[1379]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); Text(x.Name); }
    catch { Failure(mark, 3); } }
    if (selected[1380]) { mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(uint(x.Faction)); }
    catch { Failure(mark, 4); } }
    if (selected[1381]) { mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(uint(x.TimeOffset)); }
    catch { Failure(mark, 5); } }
    if (selected[1382]) { mark = body.GetPosition();
    try { body.Write(uint16(6)); body.Write(uint(x.TrafficObjectId.Value)); }
    catch { Failure(mark, 6); } }
    if (selected[1383]) { mark = body.GetPosition();
    try { body.Write(uint16(7)); body.Write(uint(x.TrafficObjectCollection.Value)); }
    catch { Failure(mark, 7); } }
  }

void Read_CSceneVehicleCarMarksSamples(CSceneVehicleCarMarksSamples@ x, const string &in path, uint depth) {
    if (!selected[332] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(144, path, Limit); return; }
    objects++;
    if (x is null) { Section(144, path, Missing); return; }
    Section(144, path);
    uint64 mark;
    if (selected[1384]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(uint(x.ByteSize)); }
    catch { Failure(mark, 1); } }
    if (selected[1385]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(uint8(x.Disabled ? 1 : 0)); }
    catch { Failure(mark, 2); } }
    if (selected[1386]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); uint count = x.Stops.Length;
      if (count > MaxItems) { Failure(mark, 3, Limit); }
      else {
        body.Write(count);
        for (uint j = 0; j < count && !Full(); j++) {
          body.Write(uint(x.Stops[j]));
        }
      } }
    catch { Failure(mark, 3); } }
  }

void Read_CGamePlayer(CGamePlayer@ x, const string &in path, uint depth) {
    if (!selected[350] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(162, path, Limit); return; }
    objects++;
    if (x is null) { Section(162, path, Missing); return; }
    if (selected[214]) { try {
      Read_CGamePlayerInfo(x.User, path + ".User", depth+1);
    } catch { Section(26, path + ".User", Unreadable); } }
  }

void Read_CGameCtnPlayground(CGameCtnPlayground@ x, const string &in path, uint depth) {
    if (!selected[352] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(164, path, Limit); return; }
    objects++;
    if (x is null) { Section(164, path, Missing); return; }
    if (selected[298]) { try {
      Read_CGameCtnGhost(x.PlayerRecordedGhost, path + ".PlayerRecordedGhost", depth+1);
    } catch { Section(110, path + ".PlayerRecordedGhost", Unreadable); } }
    if (selected[298]) { try {
      Read_CGameCtnGhost(x.PlayerBestGhost, path + ".PlayerBestGhost", depth+1);
    } catch { Section(110, path + ".PlayerBestGhost", Unreadable); } }
  }

void Read_CGamePlaygroundInterface(CGamePlaygroundInterface@ x, const string &in path, uint depth) {
    if (!selected[354] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(166, path, Limit); return; }
    objects++;
    if (x is null) { Section(166, path, Missing); return; }
    if (selected[230]) { try {
      Read_CGameManialinkScriptHandler(x.ManialinkScriptHandlerBasic, path + ".ManialinkScriptHandlerBasic", depth+1);
    } catch { Section(42, path + ".ManialinkScriptHandlerBasic", Unreadable); } }
    if (selected[265]) { try {
      Read_CGameHud3d(x.Hud3d, path + ".Hud3d", depth+1);
    } catch { Section(77, path + ".Hud3d", Unreadable); } }
    if (selected[269]) { try {
      Read_CGameScriptHandlerPlaygroundInterface(x.ManialinkScriptHandler, path + ".ManialinkScriptHandler", depth+1);
    } catch { Section(81, path + ".ManialinkScriptHandler", Unreadable); } }
    if (selected[303]) { try {
      Read_CGameCtnChallenge(x.Challenge, path + ".Challenge", depth+1);
    } catch { Section(115, path + ".Challenge", Unreadable); } }
    if (selected[360]) { try {
      Read_CGamePodium(x.Podium, path + ".Podium", depth+1);
    } catch { Section(172, path + ".Podium", Unreadable); } }
    if (selected[356]) { try {
      if (results) {
      {
    auto candidate = cast<CControlContainer>(x.ManialinkPage);
    if (candidate !is null) Read_CControlContainer(candidate, path + ".ManialinkPage", depth+1);
    else Section(168, path + ".ManialinkPage", x.ManialinkPage is null ? Missing : WrongClass);
  }
    }
    } catch { Section(168, path + ".ManialinkPage", Unreadable); } }
    if (selected[356]) { try {
      Read_CControlContainer(x.InterfaceRoot, path + ".InterfaceRoot", depth+1);
    } catch { Section(168, path + ".InterfaceRoot", Unreadable); } }
  }

void Read_CControlContainer(CControlContainer@ x, const string &in path, uint depth) {
    if (!selected[356] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(168, path, Limit); return; }
    objects++;
    if (x is null) { Section(168, path, Missing); return; }
    if (!x.IsVisible) return;
    if (selected[293] || selected[295] || selected[296] || selected[356] || selected[234] || selected[367]) { try {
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
    } catch { Section(105, path + ".Childs", Unreadable); } }
  }

void Read_CGameCtnMediaClipGroup(CGameCtnMediaClipGroup@ x, const string &in path, uint depth) {
    if (!selected[358] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(170, path, Limit); return; }
    objects++;
    if (x is null) { Section(170, path, Missing); return; }
    if (selected[285]) { try {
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
    } catch { Section(97, path + ".Clips", Unreadable); } }
  }

void Read_CGamePodium(CGamePodium@ x, const string &in path, uint depth) {
    if (!selected[360] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(172, path, Limit); return; }
    objects++;
    if (x is null) { Section(172, path, Missing); return; }
    if (selected[281]) { try {
      Read_CSceneCamera(x.PodiumCamera, path + ".PodiumCamera", depth+1);
    } catch { Section(93, path + ".PodiumCamera", Unreadable); } }
  }

void Read_CGameManialinkLabel(CGameManialinkLabel@ x, const string &in path, uint depth) {
    if (!selected[366] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(178, path, Limit); return; }
    objects++;
    if (x is null) { Section(178, path, Missing); return; }
    if (!results || !x.Visible || !Initials(x.Value, true)) return;
    Section(178, path);
    uint64 mark;
    if (selected[1387]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); Text(x.ControlId); }
    catch { Failure(mark, 1); } }
    if (selected[1388]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(uint8(x.Visible ? 1 : 0)); }
    catch { Failure(mark, 2); } }
    if (selected[1389]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); if (!Wide(x.Value)) { Failure(mark, 3, Unsupported); } }
    catch { Failure(mark, 3); } }
    if (selected[1390]) { mark = body.GetPosition();
    try { body.Write(uint16(4)); Vector(x.AbsolutePosition_V3); }
    catch { Failure(mark, 4); } }
  }

void Read_CControlLabel(CControlLabel@ x, const string &in path, uint depth) {
    if (!selected[367] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(179, path, Limit); return; }
    objects++;
    if (x is null) { Section(179, path, Missing); return; }
    if (!results || !x.IsVisible || !Initials(x.Label, true)) return;
    Section(179, path);
    uint64 mark;
    if (selected[1391]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); Text(x.IdName); }
    catch { Failure(mark, 1); } }
    if (selected[1392]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(uint8(x.IsVisible ? 1 : 0)); }
    catch { Failure(mark, 2); } }
    if (selected[1393]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); if (!Wide(x.Label)) { Failure(mark, 3, Unsupported); } }
    catch { Failure(mark, 3); } }
  }

void Read_CGameCtnMediaTrack(CGameCtnMediaTrack@ x, const string &in path, uint depth) {
    if (!selected[368] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(180, path, Limit); return; }
    objects++;
    if (x is null) { Section(180, path, Missing); return; }
    if (selected[369]) { try {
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
    } catch { Section(181, path + ".Blocks", Unreadable); } }
  }

void Read_CGameCtnMediaBlockGhost(CGameCtnMediaBlockGhost@ x, const string &in path, uint depth) {
    if (!selected[369] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(181, path, Limit); return; }
    objects++;
    if (x is null) { Section(181, path, Missing); return; }
    Section(181, path);
    uint64 mark;
    if (selected[1394]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(float(x.Start)); }
    catch { Failure(mark, 1); } }
    if (selected[1395]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(float(x.End)); }
    catch { Failure(mark, 2); } }
    if (selected[1396]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(float(x.StartOffset)); }
    catch { Failure(mark, 3); } }
    if (selected[1397]) { mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(uint8(x.IsActive ? 1 : 0)); }
    catch { Failure(mark, 4); } }
    if (selected[1398]) { mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(uint8(x.IsInstalled ? 1 : 0)); }
    catch { Failure(mark, 5); } }
    if (selected[298]) { try {
      Read_CGameCtnGhost(x.GhostModel, path + ".GhostModel", depth+1);
    } catch { Section(110, path + ".GhostModel", Unreadable); } }
  }

void Read_CTrackManiaRace1PGhosts(CTrackManiaRace1PGhosts@ x, const string &in path, uint depth) {
    if (!selected[370] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(182, path, Limit); return; }
    objects++;
    if (x is null) { Section(182, path, Missing); return; }
    if (selected[298]) { try {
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
    } catch { Section(110, path + ".MedalGhosts", Unreadable); } }
    if (selected[371]) { try {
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
    } catch { Section(183, path + ".ChallengeGhostInfos", Unreadable); } }
  }

void Read_CGameCtnGhostInfo(CGameCtnGhostInfo@ x, const string &in path, uint depth) {
    if (!selected[371] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(183, path, Limit); return; }
    objects++;
    if (x is null) { Section(183, path, Missing); return; }
    Section(183, path);
    uint64 mark;
    if (selected[1399]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(uint(x.Time)); }
    catch { Failure(mark, 1); } }
    if (selected[1400]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(uint(x.StuntsScore)); }
    catch { Failure(mark, 2); } }
    if (selected[1401]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); if (!Wide(x.Nickname)) { Failure(mark, 3, Unsupported); } }
    catch { Failure(mark, 3); } }
  }

}
#endif
