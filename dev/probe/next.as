// Generated from the API inventory. Run node dev/build.mjs --update-readers to regenerate.
#if TMNEXT
namespace RaceProbe {
  const uint8 Game = 2;
  const uint16 RaceEventClass = 13;
  const uint16 MenuClass = 30;
  const uint16 PageEventClass = 17;
  const uint16 TitleClass = 37;
  const uint16 ConfigClass = 88;
  const uint16 NetworkClass = 55;
  const uint16 ClientAppClass = 84;
  const uint16 InterfaceClass = 167;
  const uint SelectionWords = 47;
  const uint Schema = 0xf053d2a;

void WriteDictionary() {

  if (selected[386]) EnumCode(2, 10, 0, int(CSmScriptPlayer::ESpawnStatus::NotSpawned));

  if (selected[386]) EnumCode(2, 10, 1, int(CSmScriptPlayer::ESpawnStatus::Spawning));

  if (selected[386]) EnumCode(2, 10, 2, int(CSmScriptPlayer::ESpawnStatus::Spawned));

  if (selected[614]) EnumCode(13, 1, 0, int(CSmArenaRulesEvent::EType::Unknown));

  if (selected[614]) EnumCode(13, 1, 1, int(CSmArenaRulesEvent::EType::OnShoot));

  if (selected[614]) EnumCode(13, 1, 2, int(CSmArenaRulesEvent::EType::OnHit));

  if (selected[614]) EnumCode(13, 1, 3, int(CSmArenaRulesEvent::EType::OnNearMiss));

  if (selected[614]) EnumCode(13, 1, 4, int(CSmArenaRulesEvent::EType::OnArmorEmpty));

  if (selected[614]) EnumCode(13, 1, 5, int(CSmArenaRulesEvent::EType::OnCapture));

  if (selected[614]) EnumCode(13, 1, 6, int(CSmArenaRulesEvent::EType::OnShotDeny));

  if (selected[614]) EnumCode(13, 1, 7, int(CSmArenaRulesEvent::EType::OnFallDamage));

  if (selected[614]) EnumCode(13, 1, 8, int(CSmArenaRulesEvent::EType::OnCommand));

  if (selected[614]) EnumCode(13, 1, 9, int(CSmArenaRulesEvent::EType::OnPlayerAdded));

  if (selected[614]) EnumCode(13, 1, 10, int(CSmArenaRulesEvent::EType::OnPlayerRemoved));

  if (selected[614]) EnumCode(13, 1, 11, int(CSmArenaRulesEvent::EType::OnPlayerRequestRespawn));

  if (selected[614]) EnumCode(13, 1, 12, int(CSmArenaRulesEvent::EType::OnActionCustomEvent));

  if (selected[614]) EnumCode(13, 1, 13, int(CSmArenaRulesEvent::EType::OnActionEvent));

  if (selected[614]) EnumCode(13, 1, 14, int(CSmArenaRulesEvent::EType::OnPlayerTouchesObject));

  if (selected[614]) EnumCode(13, 1, 15, int(CSmArenaRulesEvent::EType::OnPlayerThrowsObject));

  if (selected[614]) EnumCode(13, 1, 16, int(CSmArenaRulesEvent::EType::OnPlayerTriggersSector));

  if (selected[614]) EnumCode(13, 1, 17, int(CSmArenaRulesEvent::EType::OnPlayerTriggersWaypoint));

  if (selected[614]) EnumCode(13, 1, 18, int(CSmArenaRulesEvent::EType::OnPlayerRequestActionChange));

  if (selected[614]) EnumCode(13, 1, 19, int(CSmArenaRulesEvent::EType::OnVehicleArmorEmpty));

  if (selected[614]) EnumCode(13, 1, 20, int(CSmArenaRulesEvent::EType::OnVehicleCollision));

  if (selected[614]) EnumCode(13, 1, 21, int(CSmArenaRulesEvent::EType::OnVehicleVsVehicleCollision));

  if (selected[614]) EnumCode(13, 1, 22, int(CSmArenaRulesEvent::EType::OnPlayerRequestItemInteraction));

  if (selected[614]) EnumCode(13, 1, 23, int(CSmArenaRulesEvent::EType::OnStuntFigure));

  if (selected[661]) EnumCode(15, 1, 0, int(CGameManiaAppScriptEvent::EType::LayerCustomEvent));

  if (selected[661]) EnumCode(15, 1, 1, int(CGameManiaAppScriptEvent::EType::KeyPress));

  if (selected[661]) EnumCode(15, 1, 2, int(CGameManiaAppScriptEvent::EType::ExternalCustomEvent));

  if (selected[661]) EnumCode(15, 1, 3, int(CGameManiaAppScriptEvent::EType::MenuNavigation));

  if (selected[666]) EnumCode(15, 6, 0, int(CGameManiaAppPlaygroundScriptEvent::EType::LayerCustomEvent));

  if (selected[666]) EnumCode(15, 6, 1, int(CGameManiaAppPlaygroundScriptEvent::EType::KeyPress));

  if (selected[666]) EnumCode(15, 6, 3, int(CGameManiaAppPlaygroundScriptEvent::EType::MenuNavigation));

  if (selected[666]) EnumCode(15, 6, 4, int(CGameManiaAppPlaygroundScriptEvent::EType::PlaygroundScriptEvent));

  if (selected[666]) EnumCode(15, 6, 5, int(CGameManiaAppPlaygroundScriptEvent::EType::GhostAdded));

  if (selected[666]) EnumCode(15, 6, 6, int(CGameManiaAppPlaygroundScriptEvent::EType::RecordUpdated));

  if (selected[666]) EnumCode(15, 6, 7, int(CGameManiaAppPlaygroundScriptEvent::EType::RecordsUpdated));

  if (selected[666]) EnumCode(15, 6, 8, int(CGameManiaAppPlaygroundScriptEvent::EType::OnPlayerTriggerSpecial));

  if (selected[666]) EnumCode(15, 6, 9, int(CGameManiaAppPlaygroundScriptEvent::EType::OnPlayerTriggerWaypoint));

  if (selected[667]) EnumCode(15, 7, 0, int(CGameManiaAppPlaygroundScriptEvent::EGameplaySpecialType::None));

  if (selected[667]) EnumCode(15, 7, 1, int(CGameManiaAppPlaygroundScriptEvent::EGameplaySpecialType::Turbo));

  if (selected[667]) EnumCode(15, 7, 2, int(CGameManiaAppPlaygroundScriptEvent::EGameplaySpecialType::Turbo2));

  if (selected[667]) EnumCode(15, 7, 3, int(CGameManiaAppPlaygroundScriptEvent::EGameplaySpecialType::TurboRoulette));

  if (selected[667]) EnumCode(15, 7, 4, int(CGameManiaAppPlaygroundScriptEvent::EGameplaySpecialType::FreeWheeling));

  if (selected[667]) EnumCode(15, 7, 5, int(CGameManiaAppPlaygroundScriptEvent::EGameplaySpecialType::NoGrip));

  if (selected[667]) EnumCode(15, 7, 6, int(CGameManiaAppPlaygroundScriptEvent::EGameplaySpecialType::NoSteering));

  if (selected[667]) EnumCode(15, 7, 7, int(CGameManiaAppPlaygroundScriptEvent::EGameplaySpecialType::ForceAcceleration));

  if (selected[667]) EnumCode(15, 7, 8, int(CGameManiaAppPlaygroundScriptEvent::EGameplaySpecialType::Reset));

  if (selected[667]) EnumCode(15, 7, 9, int(CGameManiaAppPlaygroundScriptEvent::EGameplaySpecialType::SlowMotion));

  if (selected[667]) EnumCode(15, 7, 10, int(CGameManiaAppPlaygroundScriptEvent::EGameplaySpecialType::Bumper));

  if (selected[667]) EnumCode(15, 7, 11, int(CGameManiaAppPlaygroundScriptEvent::EGameplaySpecialType::Bumper2));

  if (selected[667]) EnumCode(15, 7, 12, int(CGameManiaAppPlaygroundScriptEvent::EGameplaySpecialType::ReactorBoost_Legacy));

  if (selected[667]) EnumCode(15, 7, 13, int(CGameManiaAppPlaygroundScriptEvent::EGameplaySpecialType::Fragile));

  if (selected[667]) EnumCode(15, 7, 14, int(CGameManiaAppPlaygroundScriptEvent::EGameplaySpecialType::ReactorBoost2_Legacy));

  if (selected[667]) EnumCode(15, 7, 15, int(CGameManiaAppPlaygroundScriptEvent::EGameplaySpecialType::Bouncy));

  if (selected[667]) EnumCode(15, 7, 16, int(CGameManiaAppPlaygroundScriptEvent::EGameplaySpecialType::NoBrakes));

  if (selected[667]) EnumCode(15, 7, 17, int(CGameManiaAppPlaygroundScriptEvent::EGameplaySpecialType::Cruise));

  if (selected[667]) EnumCode(15, 7, 18, int(CGameManiaAppPlaygroundScriptEvent::EGameplaySpecialType::ReactorBoost_Oriented));

  if (selected[667]) EnumCode(15, 7, 19, int(CGameManiaAppPlaygroundScriptEvent::EGameplaySpecialType::ReactorBoost2_Oriented));

  if (selected[667]) EnumCode(15, 7, 20, int(CGameManiaAppPlaygroundScriptEvent::EGameplaySpecialType::VehicleTransform_Reset));

  if (selected[667]) EnumCode(15, 7, 21, int(CGameManiaAppPlaygroundScriptEvent::EGameplaySpecialType::VehicleTransform_CarSnow));

  if (selected[667]) EnumCode(15, 7, 22, int(CGameManiaAppPlaygroundScriptEvent::EGameplaySpecialType::VehicleTransform_CarRally));

  if (selected[667]) EnumCode(15, 7, 23, int(CGameManiaAppPlaygroundScriptEvent::EGameplaySpecialType::VehicleTransform_CarDesert));

  if (selected[667]) EnumCode(15, 7, 24, int(CGameManiaAppPlaygroundScriptEvent::EGameplaySpecialType::XXX_Null));

  if (selected[686]) EnumCode(17, 1, 0, int(CGameManialinkScriptEvent::EType::KeyPress));

  if (selected[686]) EnumCode(17, 1, 1, int(CGameManialinkScriptEvent::EType::MouseClick));

  if (selected[686]) EnumCode(17, 1, 2, int(CGameManialinkScriptEvent::EType::MouseRightClick));

  if (selected[686]) EnumCode(17, 1, 3, int(CGameManialinkScriptEvent::EType::MouseOver));

  if (selected[686]) EnumCode(17, 1, 4, int(CGameManialinkScriptEvent::EType::MouseOut));

  if (selected[686]) EnumCode(17, 1, 5, int(CGameManialinkScriptEvent::EType::EntrySubmit));

  if (selected[686]) EnumCode(17, 1, 6, int(CGameManialinkScriptEvent::EType::MenuNavigation));

  if (selected[686]) EnumCode(17, 1, 7, int(CGameManialinkScriptEvent::EType::PluginCustomEvent));

  if (selected[695]) EnumCode(19, 1, 0, int(CGameManiaAppScriptEvent::EType::LayerCustomEvent));

  if (selected[695]) EnumCode(19, 1, 1, int(CGameManiaAppScriptEvent::EType::KeyPress));

  if (selected[695]) EnumCode(19, 1, 2, int(CGameManiaAppScriptEvent::EType::ExternalCustomEvent));

  if (selected[695]) EnumCode(19, 1, 3, int(CGameManiaAppScriptEvent::EType::MenuNavigation));

  if (selected[701]) EnumCode(20, 1, 0, int(CGamePlaygroundUIConfigEvent::EType::Unknown));

  if (selected[701]) EnumCode(20, 1, 1, int(CGamePlaygroundUIConfigEvent::EType::OnModuleCustomEvent));

  if (selected[701]) EnumCode(20, 1, 2, int(CGamePlaygroundUIConfigEvent::EType::OnModuleShowRequest));

  if (selected[701]) EnumCode(20, 1, 3, int(CGamePlaygroundUIConfigEvent::EType::OnModuleHideRequest));

  if (selected[701]) EnumCode(20, 1, 4, int(CGamePlaygroundUIConfigEvent::EType::OnModuleStorePurchase));

  if (selected[701]) EnumCode(20, 1, 5, int(CGamePlaygroundUIConfigEvent::EType::OnModuleInventoryDrop));

  if (selected[701]) EnumCode(20, 1, 6, int(CGamePlaygroundUIConfigEvent::EType::OnModuleInventoryEquip));

  if (selected[701]) EnumCode(20, 1, 7, int(CGamePlaygroundUIConfigEvent::EType::OnLayerCustomEvent));

  if (selected[710]) EnumCode(21, 1, 0, int(CGameServerPluginEvent::EType::Unknown));

  if (selected[710]) EnumCode(21, 1, 1, int(CGameServerPluginEvent::EType::ClientConnected));

  if (selected[710]) EnumCode(21, 1, 2, int(CGameServerPluginEvent::EType::ClientDisconnected));

  if (selected[710]) EnumCode(21, 1, 3, int(CGameServerPluginEvent::EType::MapLoaded));

  if (selected[710]) EnumCode(21, 1, 4, int(CGameServerPluginEvent::EType::BeginMatch));

  if (selected[710]) EnumCode(21, 1, 5, int(CGameServerPluginEvent::EType::BeginRound));

  if (selected[710]) EnumCode(21, 1, 6, int(CGameServerPluginEvent::EType::EndRound));

  if (selected[710]) EnumCode(21, 1, 7, int(CGameServerPluginEvent::EType::EndMatch));

  if (selected[710]) EnumCode(21, 1, 8, int(CGameServerPluginEvent::EType::MapUnloadRequested));

  if (selected[710]) EnumCode(21, 1, 9, int(CGameServerPluginEvent::EType::MapUnloaded));

  if (selected[710]) EnumCode(21, 1, 10, int(CGameServerPluginEvent::EType::ChatCommand));

  if (selected[710]) EnumCode(21, 1, 11, int(CGameServerPluginEvent::EType::ChatMessage));

  if (selected[710]) EnumCode(21, 1, 12, int(CGameServerPluginEvent::EType::ModeCallback));

  if (selected[1079]) EnumCode(79, 4, 0, int(SGamePlaygroundUIConfig::EUISequence::None));

  if (selected[1079]) EnumCode(79, 4, 1, int(SGamePlaygroundUIConfig::EUISequence::Playing));

  if (selected[1079]) EnumCode(79, 4, 2, int(SGamePlaygroundUIConfig::EUISequence::Intro));

  if (selected[1079]) EnumCode(79, 4, 3, int(SGamePlaygroundUIConfig::EUISequence::Outro));

  if (selected[1079]) EnumCode(79, 4, 4, int(SGamePlaygroundUIConfig::EUISequence::Podium));

  if (selected[1079]) EnumCode(79, 4, 5, int(SGamePlaygroundUIConfig::EUISequence::CustomMTClip));

  if (selected[1079]) EnumCode(79, 4, 6, int(SGamePlaygroundUIConfig::EUISequence::EndRound));

  if (selected[1079]) EnumCode(79, 4, 7, int(SGamePlaygroundUIConfig::EUISequence::PlayersPresentation));

  if (selected[1079]) EnumCode(79, 4, 8, int(SGamePlaygroundUIConfig::EUISequence::UIInteraction));

  if (selected[1079]) EnumCode(79, 4, 9, int(SGamePlaygroundUIConfig::EUISequence::RollingBackgroundIntro));

  if (selected[1079]) EnumCode(79, 4, 10, int(SGamePlaygroundUIConfig::EUISequence::CustomMTClip_WithUIInteraction));

  if (selected[1079]) EnumCode(79, 4, 11, int(SGamePlaygroundUIConfig::EUISequence::Finish));

  if (selected[1104]) EnumCode(88, 1, 0, int(CGamePlaygroundUIConfig::EUISequence::None));

  if (selected[1104]) EnumCode(88, 1, 1, int(CGamePlaygroundUIConfig::EUISequence::Playing));

  if (selected[1104]) EnumCode(88, 1, 2, int(CGamePlaygroundUIConfig::EUISequence::Intro));

  if (selected[1104]) EnumCode(88, 1, 3, int(CGamePlaygroundUIConfig::EUISequence::Outro));

  if (selected[1104]) EnumCode(88, 1, 4, int(CGamePlaygroundUIConfig::EUISequence::Podium));

  if (selected[1104]) EnumCode(88, 1, 5, int(CGamePlaygroundUIConfig::EUISequence::CustomMTClip));

  if (selected[1104]) EnumCode(88, 1, 6, int(CGamePlaygroundUIConfig::EUISequence::EndRound));

  if (selected[1104]) EnumCode(88, 1, 7, int(CGamePlaygroundUIConfig::EUISequence::PlayersPresentation));

  if (selected[1104]) EnumCode(88, 1, 8, int(CGamePlaygroundUIConfig::EUISequence::UIInteraction));

  if (selected[1104]) EnumCode(88, 1, 9, int(CGamePlaygroundUIConfig::EUISequence::RollingBackgroundIntro));

  if (selected[1104]) EnumCode(88, 1, 10, int(CGamePlaygroundUIConfig::EUISequence::CustomMTClip_WithUIInteraction));

  if (selected[1104]) EnumCode(88, 1, 11, int(CGamePlaygroundUIConfig::EUISequence::Finish));

}

void Read_CSmScriptPlayer(CSmScriptPlayer@ x, const string &in path, uint depth) {
    if (!selected[190] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(2, path, Limit); return; }
    objects++;
    if (x is null) { Section(2, path, Missing); return; }
    Section(2, path);
    uint64 mark;
    if (selected[377]) { mark = body.GetPosition();
    try { if (x.IsEntityStateAvailable) { body.Write(uint16(1)); Vector(x.Position); } else Skip(1, Excluded); }
    catch { Failure(mark, 1); } }
    if (selected[378]) { mark = body.GetPosition();
    try { if (x.IsEntityStateAvailable) { body.Write(uint16(2)); Vector(x.Velocity); } else Skip(2, Excluded); }
    catch { Failure(mark, 2); } }
    if (selected[379]) { mark = body.GetPosition();
    try { if (x.IsEntityStateAvailable) { body.Write(uint16(3)); body.Write(float(x.Speed)); } else Skip(3, Excluded); }
    catch { Failure(mark, 3); } }
    if (selected[380]) { mark = body.GetPosition();
    try { if (x.IsEntityStateAvailable) { body.Write(uint16(4)); body.Write(uint(x.DisplaySpeed)); } else Skip(4, Excluded); }
    catch { Failure(mark, 4); } }
    if (selected[381]) { mark = body.GetPosition();
    try { if (x.IsEntityStateAvailable) { body.Write(uint16(5)); body.Write(float(x.InputSteer)); } else Skip(5, Excluded); }
    catch { Failure(mark, 5); } }
    if (selected[382]) { mark = body.GetPosition();
    try { if (x.IsEntityStateAvailable) { body.Write(uint16(6)); body.Write(float(x.InputGasPedal)); } else Skip(6, Excluded); }
    catch { Failure(mark, 6); } }
    if (selected[383]) { mark = body.GetPosition();
    try { if (x.IsEntityStateAvailable) { body.Write(uint16(7)); body.Write(uint8(x.InputIsBraking ? 1 : 0)); } else Skip(7, Excluded); }
    catch { Failure(mark, 7); } }
    if (selected[384]) { mark = body.GetPosition();
    try { if (x.IsEntityStateAvailable) { body.Write(uint16(8)); body.Write(uint(x.WheelsContactCount)); } else Skip(8, Excluded); }
    catch { Failure(mark, 8); } }
    if (selected[385]) { mark = body.GetPosition();
    try { if (x.IsEntityStateAvailable) { body.Write(uint16(9)); body.Write(uint(x.WheelsSkiddingCount)); } else Skip(9, Excluded); }
    catch { Failure(mark, 9); } }
    if (selected[386]) { mark = body.GetPosition();
    try { body.Write(uint16(10)); body.Write(int(x.SpawnStatus)); }
    catch { Failure(mark, 10); } }
    if (selected[387]) { mark = body.GetPosition();
    try { body.Write(uint16(11)); body.Write(int(x.StartTime)); }
    catch { Failure(mark, 11); } }
    if (selected[388]) { mark = body.GetPosition();
    try { body.Write(uint16(12)); body.Write(int(x.EndTime)); }
    catch { Failure(mark, 12); } }
    if (selected[389]) { mark = body.GetPosition();
    try { body.Write(uint16(13)); uint count = x.RaceWaypointTimes.Length;
      if (count > MaxItems) { Failure(mark, 13, Limit); }
      else {
        body.Write(count);
        for (uint j = 0; j < count && !Full(); j++) {
          body.Write(uint(x.RaceWaypointTimes[j]));
        }
      } }
    catch { Failure(mark, 13); } }
    if (selected[390]) { mark = body.GetPosition();
    try { body.Write(uint16(14)); uint count = x.LapWaypointTimes.Length;
      if (count > MaxItems) { Failure(mark, 14, Limit); }
      else {
        body.Write(count);
        for (uint j = 0; j < count && !Full(); j++) {
          body.Write(uint(x.LapWaypointTimes[j]));
        }
      } }
    catch { Failure(mark, 14); } }
    if (selected[391]) { mark = body.GetPosition();
    try { body.Write(uint16(15)); uint count = x.CurrentLapWaypointTimes.Length;
      if (count > MaxItems) { Failure(mark, 15, Limit); }
      else {
        body.Write(count);
        for (uint j = 0; j < count && !Full(); j++) {
          body.Write(uint(x.CurrentLapWaypointTimes[j]));
        }
      } }
    catch { Failure(mark, 15); } }
    if (selected[392]) { mark = body.GetPosition();
    try { body.Write(uint16(16)); uint count = x.PreviousLapWaypointTimes.Length;
      if (count > MaxItems) { Failure(mark, 16, Limit); }
      else {
        body.Write(count);
        for (uint j = 0; j < count && !Full(); j++) {
          body.Write(uint(x.PreviousLapWaypointTimes[j]));
        }
      } }
    catch { Failure(mark, 16); } }
    if (selected[393]) { mark = body.GetPosition();
    try { body.Write(uint16(17)); body.Write(uint(x.CurrentLapNumber)); }
    catch { Failure(mark, 17); } }
    if (selected[394]) { mark = body.GetPosition();
    try { body.Write(uint16(18)); body.Write(int(x.CurrentRaceTime)); }
    catch { Failure(mark, 18); } }
    if (selected[395]) { mark = body.GetPosition();
    try { body.Write(uint16(19)); body.Write(int(x.CurrentLapTime)); }
    catch { Failure(mark, 19); } }
    if (selected[396]) { mark = body.GetPosition();
    try { body.Write(uint16(20)); body.Write(int(x.LapStartTime)); }
    catch { Failure(mark, 20); } }
    if (selected[397]) { mark = body.GetPosition();
    try { body.Write(uint16(21)); body.Write(uint(x.CurrentRaceRespawns)); }
    catch { Failure(mark, 21); } }
    if (selected[398]) { mark = body.GetPosition();
    try { body.Write(uint16(22)); body.Write(uint(x.CurrentLapRespawns)); }
    catch { Failure(mark, 22); } }
    if (selected[399]) { mark = body.GetPosition();
    try { body.Write(uint16(23)); body.Write(int(x.Post)); }
    catch { Failure(mark, 23); } }
    if (selected[400]) { mark = body.GetPosition();
    try { body.Write(uint16(24)); body.Write(uint(x.ActionWheelSelectedSlotIndex)); }
    catch { Failure(mark, 24); } }
    if (selected[401]) { mark = body.GetPosition();
    try { body.Write(uint16(25)); body.Write(uint(x.Armor)); }
    catch { Failure(mark, 25); } }
    if (selected[402]) { mark = body.GetPosition();
    try { body.Write(uint16(26)); body.Write(uint(x.ArmorMax)); }
    catch { Failure(mark, 26); } }
    if (selected[403]) { mark = body.GetPosition();
    try { body.Write(uint16(27)); body.Write(uint(x.ArmorGain)); }
    catch { Failure(mark, 27); } }
    if (selected[404]) { mark = body.GetPosition();
    try { body.Write(uint16(28)); body.Write(uint(x.ArmorReplenishGain)); }
    catch { Failure(mark, 28); } }
    if (selected[405]) { mark = body.GetPosition();
    try { body.Write(uint16(29)); body.Write(float(x.ArmorPower)); }
    catch { Failure(mark, 29); } }
    if (selected[406]) { mark = body.GetPosition();
    try { body.Write(uint16(30)); body.Write(uint(x.Stamina)); }
    catch { Failure(mark, 30); } }
    if (selected[407]) { mark = body.GetPosition();
    try { body.Write(uint16(31)); body.Write(uint(x.StaminaMaxValue)); }
    catch { Failure(mark, 31); } }
    if (selected[408]) { mark = body.GetPosition();
    try { body.Write(uint16(32)); body.Write(float(x.StaminaMax)); }
    catch { Failure(mark, 32); } }
    if (selected[409]) { mark = body.GetPosition();
    try { body.Write(uint16(33)); body.Write(float(x.StaminaGain)); }
    catch { Failure(mark, 33); } }
    if (selected[410]) { mark = body.GetPosition();
    try { body.Write(uint16(34)); body.Write(float(x.StaminaPower)); }
    catch { Failure(mark, 34); } }
    if (selected[411]) { mark = body.GetPosition();
    try { body.Write(uint16(35)); body.Write(float(x.Energy)); }
    catch { Failure(mark, 35); } }
    if (selected[412]) { mark = body.GetPosition();
    try { body.Write(uint16(36)); body.Write(float(x.SpeedPower)); }
    catch { Failure(mark, 36); } }
    if (selected[413]) { mark = body.GetPosition();
    try { body.Write(uint16(37)); body.Write(float(x.JumpPower)); }
    catch { Failure(mark, 37); } }
    if (selected[414]) { mark = body.GetPosition();
    try { body.Write(uint16(38)); body.Write(uint8(x.AllowWallJump ? 1 : 0)); }
    catch { Failure(mark, 38); } }
    if (selected[415]) { mark = body.GetPosition();
    try { body.Write(uint16(39)); body.Write(uint8(x.AllowProgressiveJump ? 1 : 0)); }
    catch { Failure(mark, 39); } }
    if (selected[416]) { mark = body.GetPosition();
    try { body.Write(uint16(40)); body.Write(uint(x.ForceModelId.Value)); }
    catch { Failure(mark, 40); } }
    if (selected[417]) { mark = body.GetPosition();
    try { body.Write(uint16(41)); body.Write(uint8(x.IsHighlighted ? 1 : 0)); }
    catch { Failure(mark, 41); } }
    if (selected[418]) { mark = body.GetPosition();
    try { body.Write(uint16(42)); body.Write(float(x.EnergyLevel)); }
    catch { Failure(mark, 42); } }
    if (selected[419]) { mark = body.GetPosition();
    try { body.Write(uint16(43)); Vector(x.ForceColor); }
    catch { Failure(mark, 43); } }
    if (selected[420]) { mark = body.GetPosition();
    try { body.Write(uint16(44)); Text(x.Dossard); }
    catch { Failure(mark, 44); } }
    if (selected[421]) { mark = body.GetPosition();
    try { body.Write(uint16(45)); Text(x.Dossard_Number); }
    catch { Failure(mark, 45); } }
    if (selected[422]) { mark = body.GetPosition();
    try { body.Write(uint16(46)); Text(x.Dossard_Trigram); }
    catch { Failure(mark, 46); } }
    if (selected[423]) { mark = body.GetPosition();
    try { body.Write(uint16(47)); Vector(x.Dossard_Color); }
    catch { Failure(mark, 47); } }
    if (selected[424]) { mark = body.GetPosition();
    try { body.Write(uint16(48)); body.Write(float(x.GetLinearHue)); }
    catch { Failure(mark, 48); } }
    if (selected[425]) { mark = body.GetPosition();
    try { body.Write(uint16(49)); body.Write(float(x.ForceLinearHue)); }
    catch { Failure(mark, 49); } }
    if (selected[426]) { mark = body.GetPosition();
    try { body.Write(uint16(50)); body.Write(uint8(x.ForceLightTrail ? 1 : 0)); }
    catch { Failure(mark, 50); } }
    if (selected[427]) { mark = body.GetPosition();
    try { body.Write(uint16(51)); body.Write(uint8(x.HasShield ? 1 : 0)); }
    catch { Failure(mark, 51); } }
    if (selected[428]) { mark = body.GetPosition();
    try { body.Write(uint16(52)); body.Write(uint8(x.IsInVehicle ? 1 : 0)); }
    catch { Failure(mark, 52); } }
    if (selected[429]) { mark = body.GetPosition();
    try { body.Write(uint16(53)); body.Write(uint8(x.IsStuck ? 1 : 0)); }
    catch { Failure(mark, 53); } }
    if (selected[430]) { mark = body.GetPosition();
    try { body.Write(uint16(54)); body.Write(float(x.ThrowSpeed)); }
    catch { Failure(mark, 54); } }
    if (selected[431]) { mark = body.GetPosition();
    try { body.Write(uint16(55)); body.Write(int(x.CurrentClan)); }
    catch { Failure(mark, 55); } }
    if (selected[432]) { mark = body.GetPosition();
    try { body.Write(uint16(56)); body.Write(uint(x.IdleDuration)); }
    catch { Failure(mark, 56); } }
    if (selected[433]) { mark = body.GetPosition();
    try { body.Write(uint16(57)); body.Write(uint8(x.IsEntityStateAvailable ? 1 : 0)); }
    catch { Failure(mark, 57); } }
    if (selected[434]) { mark = body.GetPosition();
    try { if (x.IsEntityStateAvailable) { body.Write(uint16(58)); body.Write(float(x.AimYaw)); } else Skip(58, Excluded); }
    catch { Failure(mark, 58); } }
    if (selected[435]) { mark = body.GetPosition();
    try { if (x.IsEntityStateAvailable) { body.Write(uint16(59)); body.Write(float(x.AimPitch)); } else Skip(59, Excluded); }
    catch { Failure(mark, 59); } }
    if (selected[436]) { mark = body.GetPosition();
    try { if (x.IsEntityStateAvailable) { body.Write(uint16(60)); body.Write(float(x.AimRoll)); } else Skip(60, Excluded); }
    catch { Failure(mark, 60); } }
    if (selected[437]) { mark = body.GetPosition();
    try { if (x.IsEntityStateAvailable) { body.Write(uint16(61)); Vector(x.AimDirection); } else Skip(61, Excluded); }
    catch { Failure(mark, 61); } }
    if (selected[438]) { mark = body.GetPosition();
    try { if (x.IsEntityStateAvailable) { body.Write(uint16(62)); Vector(x.UpDirection); } else Skip(62, Excluded); }
    catch { Failure(mark, 62); } }
    if (selected[439]) { mark = body.GetPosition();
    try { if (x.IsEntityStateAvailable) { body.Write(uint16(63)); Vector(x.LeftDirection); } else Skip(63, Excluded); }
    catch { Failure(mark, 63); } }
    if (selected[440]) { mark = body.GetPosition();
    try { if (x.IsEntityStateAvailable) { body.Write(uint16(64)); body.Write(uint8(x.IsUnderground ? 1 : 0)); } else Skip(64, Excluded); }
    catch { Failure(mark, 64); } }
    if (selected[441]) { mark = body.GetPosition();
    try { if (x.IsEntityStateAvailable) { body.Write(uint16(65)); body.Write(uint8(x.IsTouchingGround ? 1 : 0)); } else Skip(65, Excluded); }
    catch { Failure(mark, 65); } }
    if (selected[442]) { mark = body.GetPosition();
    try { if (x.IsEntityStateAvailable) { body.Write(uint16(66)); body.Write(uint8(x.IsInAir ? 1 : 0)); } else Skip(66, Excluded); }
    catch { Failure(mark, 66); } }
    if (selected[443]) { mark = body.GetPosition();
    try { if (x.IsEntityStateAvailable) { body.Write(uint16(67)); body.Write(uint8(x.IsInWater ? 1 : 0)); } else Skip(67, Excluded); }
    catch { Failure(mark, 67); } }
    if (selected[444]) { mark = body.GetPosition();
    try { if (x.IsEntityStateAvailable) { body.Write(uint16(68)); body.Write(uint8(x.IsInOffZone ? 1 : 0)); } else Skip(68, Excluded); }
    catch { Failure(mark, 68); } }
    if (selected[445]) { mark = body.GetPosition();
    try { if (x.IsEntityStateAvailable) { body.Write(uint16(69)); body.Write(uint8(x.IsOnTech ? 1 : 0)); } else Skip(69, Excluded); }
    catch { Failure(mark, 69); } }
    if (selected[446]) { mark = body.GetPosition();
    try { if (x.IsEntityStateAvailable) { body.Write(uint16(70)); body.Write(uint8(x.IsOnTechGround ? 1 : 0)); } else Skip(70, Excluded); }
    catch { Failure(mark, 70); } }
    if (selected[447]) { mark = body.GetPosition();
    try { if (x.IsEntityStateAvailable) { body.Write(uint16(71)); body.Write(uint8(x.IsOnTechLaser ? 1 : 0)); } else Skip(71, Excluded); }
    catch { Failure(mark, 71); } }
    if (selected[448]) { mark = body.GetPosition();
    try { if (x.IsEntityStateAvailable) { body.Write(uint16(72)); body.Write(uint8(x.IsOnTechArrow ? 1 : 0)); } else Skip(72, Excluded); }
    catch { Failure(mark, 72); } }
    if (selected[449]) { mark = body.GetPosition();
    try { if (x.IsEntityStateAvailable) { body.Write(uint16(73)); body.Write(uint8(x.IsOnTechNucleus ? 1 : 0)); } else Skip(73, Excluded); }
    catch { Failure(mark, 73); } }
    if (selected[450]) { mark = body.GetPosition();
    try { if (x.IsEntityStateAvailable) { body.Write(uint16(74)); body.Write(uint8(x.IsOnTechArmor ? 1 : 0)); } else Skip(74, Excluded); }
    catch { Failure(mark, 74); } }
    if (selected[451]) { mark = body.GetPosition();
    try { if (x.IsEntityStateAvailable) { body.Write(uint16(75)); body.Write(uint8(x.IsOnTechSafeZone ? 1 : 0)); } else Skip(75, Excluded); }
    catch { Failure(mark, 75); } }
    if (selected[452]) { mark = body.GetPosition();
    try { if (x.IsEntityStateAvailable) { body.Write(uint16(76)); body.Write(uint8(x.IsOnTechTeleport ? 1 : 0)); } else Skip(76, Excluded); }
    catch { Failure(mark, 76); } }
    if (selected[453]) { mark = body.GetPosition();
    try { if (x.IsEntityStateAvailable) { body.Write(uint16(77)); body.Write(uint8(x.IsOnTechNoWeapon ? 1 : 0)); } else Skip(77, Excluded); }
    catch { Failure(mark, 77); } }
    if (selected[454]) { mark = body.GetPosition();
    try { if (x.IsEntityStateAvailable) { body.Write(uint16(78)); body.Write(uint8(x.IsPowerJumpActivable ? 1 : 0)); } else Skip(78, Excluded); }
    catch { Failure(mark, 78); } }
    if (selected[455]) { mark = body.GetPosition();
    try { if (x.IsEntityStateAvailable) { body.Write(uint16(79)); body.Write(uint8(x.IsTeleportActivable ? 1 : 0)); } else Skip(79, Excluded); }
    catch { Failure(mark, 79); } }
    if (selected[456]) { mark = body.GetPosition();
    try { if (x.IsEntityStateAvailable) { body.Write(uint16(80)); body.Write(uint8(x.IsAttractorActivable ? 1 : 0)); } else Skip(80, Excluded); }
    catch { Failure(mark, 80); } }
    if (selected[457]) { mark = body.GetPosition();
    try { if (x.IsEntityStateAvailable) { body.Write(uint16(81)); body.Write(uint(x.NbActiveAttractors)); } else Skip(81, Excluded); }
    catch { Failure(mark, 81); } }
    if (selected[458]) { mark = body.GetPosition();
    try { if (x.IsEntityStateAvailable) { body.Write(uint16(82)); body.Write(uint8(x.IsRunning ? 1 : 0)); } else Skip(82, Excluded); }
    catch { Failure(mark, 82); } }
    if (selected[459]) { mark = body.GetPosition();
    try { if (x.IsEntityStateAvailable) { body.Write(uint16(83)); body.Write(uint8(x.IsCapturing ? 1 : 0)); } else Skip(83, Excluded); }
    catch { Failure(mark, 83); } }
    if (selected[460]) { mark = body.GetPosition();
    try { if (x.IsEntityStateAvailable) { body.Write(uint16(84)); body.Write(uint8(x.IsFakePlayer ? 1 : 0)); } else Skip(84, Excluded); }
    catch { Failure(mark, 84); } }
    if (selected[461]) { mark = body.GetPosition();
    try { if (x.IsEntityStateAvailable) { body.Write(uint16(85)); body.Write(uint8(x.IsBot ? 1 : 0)); } else Skip(85, Excluded); }
    catch { Failure(mark, 85); } }
    if (selected[462]) { mark = body.GetPosition();
    try { if (x.IsEntityStateAvailable) { body.Write(uint16(86)); body.Write(uint8(x.UseDelayedVisuals ? 1 : 0)); } else Skip(86, Excluded); }
    catch { Failure(mark, 86); } }
    if (selected[463]) { mark = body.GetPosition();
    try { if (x.IsEntityStateAvailable) { body.Write(uint16(87)); body.Write(uint8(x.UseCrudeExtrapolation ? 1 : 0)); } else Skip(87, Excluded); }
    catch { Failure(mark, 87); } }
    if (selected[464]) { mark = body.GetPosition();
    try { if (x.IsEntityStateAvailable) { body.Write(uint16(88)); body.Write(uint8(x.TrustClientSimu ? 1 : 0)); } else Skip(88, Excluded); }
    catch { Failure(mark, 88); } }
    if (selected[465]) { mark = body.GetPosition();
    try { if (x.IsEntityStateAvailable) { body.Write(uint16(89)); body.Write(float(x.AccelCoef)); } else Skip(89, Excluded); }
    catch { Failure(mark, 89); } }
    if (selected[466]) { mark = body.GetPosition();
    try { if (x.IsEntityStateAvailable) { body.Write(uint16(90)); body.Write(float(x.ControlCoef)); } else Skip(90, Excluded); }
    catch { Failure(mark, 90); } }
    if (selected[467]) { mark = body.GetPosition();
    try { if (x.IsEntityStateAvailable) { body.Write(uint16(91)); body.Write(float(x.GravityCoef)); } else Skip(91, Excluded); }
    catch { Failure(mark, 91); } }
    if (selected[468]) { mark = body.GetPosition();
    try { if (x.IsEntityStateAvailable) { body.Write(uint16(92)); body.Write(float(x.AdherenceCoef)); } else Skip(92, Excluded); }
    catch { Failure(mark, 92); } }
    if (selected[469]) { mark = body.GetPosition();
    try { if (x.IsEntityStateAvailable) { body.Write(uint16(93)); body.Write(float(x.Upwardness)); } else Skip(93, Excluded); }
    catch { Failure(mark, 93); } }
    if (selected[470]) { mark = body.GetPosition();
    try { if (x.IsEntityStateAvailable) { body.Write(uint16(94)); body.Write(float(x.Distance)); } else Skip(94, Excluded); }
    catch { Failure(mark, 94); } }
    if (selected[471]) { mark = body.GetPosition();
    try { if (x.IsEntityStateAvailable) { body.Write(uint16(95)); body.Write(float(x.EngineRpm)); } else Skip(95, Excluded); }
    catch { Failure(mark, 95); } }
    if (selected[472]) { mark = body.GetPosition();
    try { if (x.IsEntityStateAvailable) { body.Write(uint16(96)); body.Write(int(x.EngineCurGear)); } else Skip(96, Excluded); }
    catch { Failure(mark, 96); } }
    if (selected[473]) { mark = body.GetPosition();
    try { if (x.IsEntityStateAvailable) { body.Write(uint16(97)); body.Write(float(x.EngineTurboRatio)); } else Skip(97, Excluded); }
    catch { Failure(mark, 97); } }
    if (selected[474]) { mark = body.GetPosition();
    try { if (x.IsEntityStateAvailable) { body.Write(uint16(98)); body.Write(uint(x.FlyingDuration)); } else Skip(98, Excluded); }
    catch { Failure(mark, 98); } }
    if (selected[475]) { mark = body.GetPosition();
    try { if (x.IsEntityStateAvailable) { body.Write(uint16(99)); body.Write(uint(x.SkiddingDuration)); } else Skip(99, Excluded); }
    catch { Failure(mark, 99); } }
    if (selected[476]) { mark = body.GetPosition();
    try { if (x.IsEntityStateAvailable) { body.Write(uint16(100)); body.Write(float(x.SkiddingDistance)); } else Skip(100, Excluded); }
    catch { Failure(mark, 100); } }
    if (selected[477]) { mark = body.GetPosition();
    try { if (x.IsEntityStateAvailable) { body.Write(uint16(101)); body.Write(float(x.FlyingDistance)); } else Skip(101, Excluded); }
    catch { Failure(mark, 101); } }
    if (selected[478]) { mark = body.GetPosition();
    try { if (x.IsEntityStateAvailable) { body.Write(uint16(102)); body.Write(uint(x.HandicapNoGasDuration)); } else Skip(102, Excluded); }
    catch { Failure(mark, 102); } }
    if (selected[479]) { mark = body.GetPosition();
    try { if (x.IsEntityStateAvailable) { body.Write(uint16(103)); body.Write(uint(x.HandicapForceGasDuration)); } else Skip(103, Excluded); }
    catch { Failure(mark, 103); } }
    if (selected[480]) { mark = body.GetPosition();
    try { if (x.IsEntityStateAvailable) { body.Write(uint16(104)); body.Write(uint(x.HandicapNoBrakesDuration)); } else Skip(104, Excluded); }
    catch { Failure(mark, 104); } }
    if (selected[481]) { mark = body.GetPosition();
    try { if (x.IsEntityStateAvailable) { body.Write(uint16(105)); body.Write(uint(x.HandicapNoSteeringDuration)); } else Skip(105, Excluded); }
    catch { Failure(mark, 105); } }
    if (selected[482]) { mark = body.GetPosition();
    try { if (x.IsEntityStateAvailable) { body.Write(uint16(106)); body.Write(uint(x.HandicapNoGripDuration)); } else Skip(106, Excluded); }
    catch { Failure(mark, 106); } }
    if (selected[483]) { mark = body.GetPosition();
    try { body.Write(uint16(107)); if (!Wide(x.Name)) { Failure(mark, 107, Unsupported); } }
    catch { Failure(mark, 107); } }
    if (selected[484]) { mark = body.GetPosition();
    try { body.Write(uint16(108)); body.Write(int(x.RequestedClan)); }
    catch { Failure(mark, 108); } }
    if (selected[485]) { mark = body.GetPosition();
    try { body.Write(uint16(109)); body.Write(uint8(x.RequestsSpectate ? 1 : 0)); }
    catch { Failure(mark, 109); } }
    if (selected[486]) { mark = body.GetPosition();
    try { body.Write(uint16(110)); body.Write(int(x.LandmarkOrderSelector_Race)); }
    catch { Failure(mark, 110); } }
    if (selected[487]) { mark = body.GetPosition();
    try { body.Write(uint16(111)); body.Write(uint(x.MarkerId.Value)); }
    catch { Failure(mark, 111); } }
    if (selected[488]) { mark = body.GetPosition();
    try { body.Write(uint16(112)); body.Write(uint(x.Id.Value)); }
    catch { Failure(mark, 112); } }
    if (selected[195]) { try {
      Read_CGameScriptVehicle(x.Vehicle, path + ".Vehicle", depth+1);
    } catch { Section(7, path + ".Vehicle", Unreadable); } }
    if (selected[198]) { try {
      Read_NSceneVehiclePhy_SStuntStatus(x.Stunt, path + ".Stunt", depth+1);
    } catch { Section(10, path + ".Stunt", Unreadable); } }
    if (selected[215]) { try {
      Read_CGamePlayerInfo(x.User, path + ".User", depth+1);
    } catch { Section(27, path + ".User", Unreadable); } }
    if (selected[290]) { try {
      Read_CSmArenaScore(x.Score, path + ".Score", depth+1);
    } catch { Section(102, path + ".Score", Unreadable); } }
    if (selected[334]) { try {
      Read_CSmScriptMapLandmark(x.CapturedLandmark, path + ".CapturedLandmark", depth+1);
    } catch { Section(146, path + ".CapturedLandmark", Unreadable); } }
  }

void Read_CSceneVehicleVisState(CSceneVehicleVisState@ x, const string &in path, uint depth) {
    if (!selected[191] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(3, path, Limit); return; }
    objects++;
    if (x is null) { Section(3, path, Missing); return; }
    Section(3, path);
    uint64 mark;
    if (selected[489]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); Vector(x.Position); }
    catch { Failure(mark, 1); } }
    if (selected[490]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); Vector(x.WorldVel); }
    catch { Failure(mark, 2); } }
    if (selected[491]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(float(x.FrontSpeed)); }
    catch { Failure(mark, 3); } }
    if (selected[492]) { mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(float(x.InputSteer)); }
    catch { Failure(mark, 4); } }
    if (selected[493]) { mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(uint8(x.InputIsBraking ? 1 : 0)); }
    catch { Failure(mark, 5); } }
    if (selected[494]) { mark = body.GetPosition();
    try { body.Write(uint16(6)); body.Write(float(x.InputGasPedal)); }
    catch { Failure(mark, 6); } }
    if (selected[495]) { mark = body.GetPosition();
    try { body.Write(uint16(7)); body.Write(float(x.InputBrakePedal)); }
    catch { Failure(mark, 7); } }
    if (selected[496]) { mark = body.GetPosition();
    try { body.Write(uint16(8)); body.Write(float(x.InputVertical)); }
    catch { Failure(mark, 8); } }
    if (selected[497]) { mark = body.GetPosition();
    try { body.Write(uint16(9)); body.Write(int(x.ReactorBoostLvl)); }
    catch { Failure(mark, 9); } }
    if (selected[498]) { mark = body.GetPosition();
    try { body.Write(uint16(10)); body.Write(int(x.ReactorBoostType)); }
    catch { Failure(mark, 10); } }
    if (selected[499]) { mark = body.GetPosition();
    try { body.Write(uint16(11)); Vector(x.ReactorAirControl); }
    catch { Failure(mark, 11); } }
    if (selected[500]) { mark = body.GetPosition();
    try { body.Write(uint16(12)); body.Write(uint8(x.ReactorInputsX ? 1 : 0)); }
    catch { Failure(mark, 12); } }
    if (selected[501]) { mark = body.GetPosition();
    try { body.Write(uint16(13)); Vector(x.WorldCarUp); }
    catch { Failure(mark, 13); } }
    if (selected[502]) { mark = body.GetPosition();
    try { body.Write(uint16(14)); body.Write(uint8(x.IsGroundContact ? 1 : 0)); }
    catch { Failure(mark, 14); } }
    if (selected[503]) { mark = body.GetPosition();
    try { body.Write(uint16(15)); body.Write(uint8(x.IsReactorGroundMode ? 1 : 0)); }
    catch { Failure(mark, 15); } }
    if (selected[504]) { mark = body.GetPosition();
    try { body.Write(uint16(16)); body.Write(uint8(x.IsWheelsBurning ? 1 : 0)); }
    catch { Failure(mark, 16); } }
    if (selected[505]) { mark = body.GetPosition();
    try { body.Write(uint16(17)); body.Write(float(x.GroundDist)); }
    catch { Failure(mark, 17); } }
    if (selected[506]) { mark = body.GetPosition();
    try { body.Write(uint16(18)); body.Write(int(x.FLGroundContactMaterial)); }
    catch { Failure(mark, 18); } }
    if (selected[507]) { mark = body.GetPosition();
    try { body.Write(uint16(19)); body.Write(float(x.FLSteerAngle)); }
    catch { Failure(mark, 19); } }
    if (selected[508]) { mark = body.GetPosition();
    try { body.Write(uint16(20)); body.Write(float(x.FLWheelRot)); }
    catch { Failure(mark, 20); } }
    if (selected[509]) { mark = body.GetPosition();
    try { body.Write(uint16(21)); body.Write(float(x.FLWheelRotSpeed)); }
    catch { Failure(mark, 21); } }
    if (selected[510]) { mark = body.GetPosition();
    try { body.Write(uint16(22)); body.Write(float(x.FLDamperLen)); }
    catch { Failure(mark, 22); } }
    if (selected[511]) { mark = body.GetPosition();
    try { body.Write(uint16(23)); body.Write(float(x.FLSlipCoef)); }
    catch { Failure(mark, 23); } }
    if (selected[512]) { mark = body.GetPosition();
    try { body.Write(uint16(24)); body.Write(float(x.FLIcing01)); }
    catch { Failure(mark, 24); } }
    if (selected[513]) { mark = body.GetPosition();
    try { body.Write(uint16(25)); body.Write(float(x.FLTireWear01)); }
    catch { Failure(mark, 25); } }
    if (selected[514]) { mark = body.GetPosition();
    try { body.Write(uint16(26)); body.Write(float(x.FLBreakNormedCoef)); }
    catch { Failure(mark, 26); } }
    if (selected[515]) { mark = body.GetPosition();
    try { body.Write(uint16(27)); body.Write(int(x.FRGroundContactMaterial)); }
    catch { Failure(mark, 27); } }
    if (selected[516]) { mark = body.GetPosition();
    try { body.Write(uint16(28)); body.Write(float(x.FRSteerAngle)); }
    catch { Failure(mark, 28); } }
    if (selected[517]) { mark = body.GetPosition();
    try { body.Write(uint16(29)); body.Write(float(x.FRWheelRot)); }
    catch { Failure(mark, 29); } }
    if (selected[518]) { mark = body.GetPosition();
    try { body.Write(uint16(30)); body.Write(float(x.FRWheelRotSpeed)); }
    catch { Failure(mark, 30); } }
    if (selected[519]) { mark = body.GetPosition();
    try { body.Write(uint16(31)); body.Write(float(x.FRDamperLen)); }
    catch { Failure(mark, 31); } }
    if (selected[520]) { mark = body.GetPosition();
    try { body.Write(uint16(32)); body.Write(float(x.FRSlipCoef)); }
    catch { Failure(mark, 32); } }
    if (selected[521]) { mark = body.GetPosition();
    try { body.Write(uint16(33)); body.Write(float(x.FRIcing01)); }
    catch { Failure(mark, 33); } }
    if (selected[522]) { mark = body.GetPosition();
    try { body.Write(uint16(34)); body.Write(float(x.FRTireWear01)); }
    catch { Failure(mark, 34); } }
    if (selected[523]) { mark = body.GetPosition();
    try { body.Write(uint16(35)); body.Write(float(x.FRBreakNormedCoef)); }
    catch { Failure(mark, 35); } }
    if (selected[524]) { mark = body.GetPosition();
    try { body.Write(uint16(36)); body.Write(int(x.RRGroundContactMaterial)); }
    catch { Failure(mark, 36); } }
    if (selected[525]) { mark = body.GetPosition();
    try { body.Write(uint16(37)); body.Write(float(x.RRSteerAngle)); }
    catch { Failure(mark, 37); } }
    if (selected[526]) { mark = body.GetPosition();
    try { body.Write(uint16(38)); body.Write(float(x.RRWheelRot)); }
    catch { Failure(mark, 38); } }
    if (selected[527]) { mark = body.GetPosition();
    try { body.Write(uint16(39)); body.Write(float(x.RRWheelRotSpeed)); }
    catch { Failure(mark, 39); } }
    if (selected[528]) { mark = body.GetPosition();
    try { body.Write(uint16(40)); body.Write(float(x.RRDamperLen)); }
    catch { Failure(mark, 40); } }
    if (selected[529]) { mark = body.GetPosition();
    try { body.Write(uint16(41)); body.Write(float(x.RRSlipCoef)); }
    catch { Failure(mark, 41); } }
    if (selected[530]) { mark = body.GetPosition();
    try { body.Write(uint16(42)); body.Write(float(x.RRIcing01)); }
    catch { Failure(mark, 42); } }
    if (selected[531]) { mark = body.GetPosition();
    try { body.Write(uint16(43)); body.Write(float(x.RRTireWear01)); }
    catch { Failure(mark, 43); } }
    if (selected[532]) { mark = body.GetPosition();
    try { body.Write(uint16(44)); body.Write(float(x.RRBreakNormedCoef)); }
    catch { Failure(mark, 44); } }
    if (selected[533]) { mark = body.GetPosition();
    try { body.Write(uint16(45)); body.Write(int(x.RLGroundContactMaterial)); }
    catch { Failure(mark, 45); } }
    if (selected[534]) { mark = body.GetPosition();
    try { body.Write(uint16(46)); body.Write(float(x.RLSteerAngle)); }
    catch { Failure(mark, 46); } }
    if (selected[535]) { mark = body.GetPosition();
    try { body.Write(uint16(47)); body.Write(float(x.RLWheelRot)); }
    catch { Failure(mark, 47); } }
    if (selected[536]) { mark = body.GetPosition();
    try { body.Write(uint16(48)); body.Write(float(x.RLWheelRotSpeed)); }
    catch { Failure(mark, 48); } }
    if (selected[537]) { mark = body.GetPosition();
    try { body.Write(uint16(49)); body.Write(float(x.RLDamperLen)); }
    catch { Failure(mark, 49); } }
    if (selected[538]) { mark = body.GetPosition();
    try { body.Write(uint16(50)); body.Write(float(x.RLSlipCoef)); }
    catch { Failure(mark, 50); } }
    if (selected[539]) { mark = body.GetPosition();
    try { body.Write(uint16(51)); body.Write(float(x.RLIcing01)); }
    catch { Failure(mark, 51); } }
    if (selected[540]) { mark = body.GetPosition();
    try { body.Write(uint16(52)); body.Write(float(x.RLTireWear01)); }
    catch { Failure(mark, 52); } }
    if (selected[541]) { mark = body.GetPosition();
    try { body.Write(uint16(53)); body.Write(float(x.RLBreakNormedCoef)); }
    catch { Failure(mark, 53); } }
    if (selected[542]) { mark = body.GetPosition();
    try { body.Write(uint16(54)); body.Write(uint(x.CurGear)); }
    catch { Failure(mark, 54); } }
    if (selected[543]) { mark = body.GetPosition();
    try { body.Write(uint16(55)); body.Write(uint8(x.EngineOn ? 1 : 0)); }
    catch { Failure(mark, 55); } }
    if (selected[544]) { mark = body.GetPosition();
    try { body.Write(uint16(56)); body.Write(uint8(x.IsTurbo ? 1 : 0)); }
    catch { Failure(mark, 56); } }
    if (selected[545]) { mark = body.GetPosition();
    try { body.Write(uint16(57)); body.Write(float(x.TurboTime)); }
    catch { Failure(mark, 57); } }
    if (selected[546]) { mark = body.GetPosition();
    try { body.Write(uint16(58)); body.Write(uint(x.RaceStartTime)); }
    catch { Failure(mark, 58); } }
    if (selected[547]) { mark = body.GetPosition();
    try { body.Write(uint16(59)); Vector(x.Left); }
    catch { Failure(mark, 59); } }
    if (selected[548]) { mark = body.GetPosition();
    try { body.Write(uint16(60)); Vector(x.Up); }
    catch { Failure(mark, 60); } }
    if (selected[549]) { mark = body.GetPosition();
    try { body.Write(uint16(61)); Vector(x.Dir); }
    catch { Failure(mark, 61); } }
    if (selected[550]) { mark = body.GetPosition();
    try { body.Write(uint16(62)); body.Write(float(x.BulletTimeNormed)); }
    catch { Failure(mark, 62); } }
    if (selected[551]) { mark = body.GetPosition();
    try { body.Write(uint16(63)); body.Write(float(x.SimulationTimeCoef)); }
    catch { Failure(mark, 63); } }
    if (selected[552]) { mark = body.GetPosition();
    try { body.Write(uint16(64)); body.Write(float(x.AirBrakeNormed)); }
    catch { Failure(mark, 64); } }
    if (selected[553]) { mark = body.GetPosition();
    try { body.Write(uint16(65)); body.Write(float(x.SpoilerOpenNormed)); }
    catch { Failure(mark, 65); } }
    if (selected[554]) { mark = body.GetPosition();
    try { body.Write(uint16(66)); body.Write(float(x.WingsOpenNormed)); }
    catch { Failure(mark, 66); } }
    if (selected[555]) { mark = body.GetPosition();
    try { body.Write(uint16(67)); body.Write(uint8(x.IsTopContact ? 1 : 0)); }
    catch { Failure(mark, 67); } }
    if (selected[556]) { mark = body.GetPosition();
    try { body.Write(uint16(68)); body.Write(float(x.WetnessValue01)); }
    catch { Failure(mark, 68); } }
    if (selected[557]) { mark = body.GetPosition();
    try { body.Write(uint16(69)); body.Write(float(x.WaterImmersionCoef)); }
    catch { Failure(mark, 69); } }
    if (selected[558]) { mark = body.GetPosition();
    try { body.Write(uint16(70)); body.Write(float(x.WaterOverDistNormed)); }
    catch { Failure(mark, 70); } }
    if (selected[559]) { mark = body.GetPosition();
    try { body.Write(uint16(71)); Vector(x.WaterOverSurfacePos); }
    catch { Failure(mark, 71); } }
    if (selected[560]) { mark = body.GetPosition();
    try { body.Write(uint16(72)); body.Write(uint8(x.DiscontinuityCount)); }
    catch { Failure(mark, 72); } }
  }

void Read_CSceneVehicleVis(CSceneVehicleVis@ x, const string &in path, uint depth) {
    if (!selected[192] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(4, path, Limit); return; }
    objects++;
    if (x is null) { Section(4, path, Missing); return; }
    Section(4, path);
    uint64 mark;
    if (selected[561]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(float(x.Turbo)); }
    catch { Failure(mark, 1); } }
    if (selected[191]) { try {
      Read_CSceneVehicleVisState(x.AsyncState, path + ".AsyncState", depth+1);
    } catch { Section(3, path + ".AsyncState", Unreadable); } }
  }

void Read_CSmPlayer(CSmPlayer@ x, const string &in path, uint depth) {
    if (!selected[193] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(5, path, Limit); return; }
    objects++;
    if (x is null) { Section(5, path, Missing); return; }
    Section(5, path);
    uint64 mark;
    if (selected[562]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(uint8(x.UseDelayedVisuals ? 1 : 0)); }
    catch { Failure(mark, 1); } }
    if (selected[563]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(uint8(x.TrustClientSimu ? 1 : 0)); }
    catch { Failure(mark, 2); } }
    if (selected[564]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(uint(x.EdClan)); }
    catch { Failure(mark, 3); } }
    if (selected[565]) { mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(uint8(x.SkippedInputs ? 1 : 0)); }
    catch { Failure(mark, 4); } }
    if (selected[566]) { mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(float(x.LinearHue)); }
    catch { Failure(mark, 5); } }
    if (selected[567]) { mark = body.GetPosition();
    try { body.Write(uint16(6)); Vector(x.LinearHueSrgb); }
    catch { Failure(mark, 6); } }
    if (selected[568]) { mark = body.GetPosition();
    try { body.Write(uint16(7)); body.Write(int(x.SpawnIndex)); }
    catch { Failure(mark, 7); } }
    if (selected[569]) { Skip(8, Unsupported); }
    if (selected[570]) { mark = body.GetPosition();
    try { body.Write(uint16(9)); body.Write(int(x.StartTime)); }
    catch { Failure(mark, 9); } }
    if (selected[571]) { mark = body.GetPosition();
    try { body.Write(uint16(10)); body.Write(int(x.EndTime)); }
    catch { Failure(mark, 10); } }
    if (selected[572]) { mark = body.GetPosition();
    try { body.Write(uint16(11)); body.Write(uint(x.SpawnableObjectModelIndex)); }
    catch { Failure(mark, 11); } }
    if (selected[573]) { mark = body.GetPosition();
    try { body.Write(uint16(12)); body.Write(uint8(x.TrustClientSimu_Client_IsTrustedState ? 1 : 0)); }
    catch { Failure(mark, 12); } }
    if (selected[574]) { mark = body.GetPosition();
    try { body.Write(uint16(13)); body.Write(uint(x.TrustClientSimu_ServerOverrideCount)); }
    catch { Failure(mark, 13); } }
    if (selected[575]) { mark = body.GetPosition();
    try { body.Write(uint16(14)); body.Write(uint(x.CurrentLaunchedRespawnLandmarkIndex)); }
    catch { Failure(mark, 14); } }
    if (selected[576]) { mark = body.GetPosition();
    try { body.Write(uint16(15)); body.Write(uint(x.CurrentStoppedRespawnLandmarkIndex)); }
    catch { Failure(mark, 15); } }
    if (selected[577]) { mark = body.GetPosition();
    try { body.Write(uint16(16)); body.Write(uint8(x.Flags)); }
    catch { Failure(mark, 16); } }
    if (selected[578]) { mark = body.GetPosition();
    try { body.Write(uint16(17)); body.Write(uint(x.Id.Value)); }
    catch { Failure(mark, 17); } }
    if (selected[192]) { try {
      auto app = GetApp();
      if (app.GameScene !is null)
        Read_CSceneVehicleVis(VehicleState::GetVis(app.GameScene, x), path + ".VehicleState::GetVis()", depth+1);
      else Section(4, path + ".VehicleState::GetVis()", Missing);
    } catch { Section(4, path + ".VehicleState::GetVis()", Unreadable); } }
    if (selected[190]) { try {
      {
    auto candidate = cast<CSmScriptPlayer>(x.ScriptAPI);
    if (candidate !is null) Read_CSmScriptPlayer(candidate, path + ".ScriptAPI", depth+1);
    else Section(2, path + ".ScriptAPI", x.ScriptAPI is null ? Missing : WrongClass);
  }
    } catch { Section(2, path + ".ScriptAPI", Unreadable); } }
    if (selected[290]) { try {
      Read_CSmArenaScore(x.Score, path + ".Score", depth+1);
    } catch { Section(102, path + ".Score", Unreadable); } }
  }

void Read_CGameScriptVehicle(CGameScriptVehicle@ x, const string &in path, uint depth) {
    if (!selected[195] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(7, path, Limit); return; }
    objects++;
    if (x is null) { Section(7, path, Missing); return; }
    Section(7, path);
    uint64 mark;
    if (selected[579]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(uint(x.Armor)); }
    catch { Failure(mark, 1); } }
    if (selected[580]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(uint(x.ArmorMax)); }
    catch { Failure(mark, 2); } }
    if (selected[581]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); Vector(x.Position); }
    catch { Failure(mark, 3); } }
    if (selected[582]) { mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(float(x.Pitch)); }
    catch { Failure(mark, 4); } }
    if (selected[583]) { mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(float(x.Roll)); }
    catch { Failure(mark, 5); } }
    if (selected[584]) { mark = body.GetPosition();
    try { body.Write(uint16(6)); Vector(x.Left); }
    catch { Failure(mark, 6); } }
    if (selected[585]) { mark = body.GetPosition();
    try { body.Write(uint16(7)); Vector(x.Up); }
    catch { Failure(mark, 7); } }
    if (selected[586]) { mark = body.GetPosition();
    try { body.Write(uint16(8)); Vector(x.Dir); }
    catch { Failure(mark, 8); } }
    if (selected[587]) { mark = body.GetPosition();
    try { body.Write(uint16(9)); Vector(x.Velocity); }
    catch { Failure(mark, 9); } }
    if (selected[588]) { mark = body.GetPosition();
    try { body.Write(uint16(10)); body.Write(uint(x.Clan)); }
    catch { Failure(mark, 10); } }
    if (selected[589]) { mark = body.GetPosition();
    try { body.Write(uint16(11)); body.Write(float(x.AccelCoef)); }
    catch { Failure(mark, 11); } }
    if (selected[590]) { mark = body.GetPosition();
    try { body.Write(uint16(12)); body.Write(float(x.AccelInput)); }
    catch { Failure(mark, 12); } }
    if (selected[591]) { mark = body.GetPosition();
    try { body.Write(uint16(13)); body.Write(uint(x.MarkerId.Value)); }
    catch { Failure(mark, 13); } }
    if (selected[592]) { mark = body.GetPosition();
    try { body.Write(uint16(14)); body.Write(uint(x.Id.Value)); }
    catch { Failure(mark, 14); } }
  }

void Read_NSceneVehiclePhy_SStuntStatus(NSceneVehiclePhy_SStuntStatus@ x, const string &in path, uint depth) {
    if (!selected[198] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(10, path, Limit); return; }
    objects++;
    if (x is null) { Section(10, path, Missing); return; }
    Section(10, path);
    uint64 mark;
    if (selected[593]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(uint(x.LatestFigureTime)); }
    catch { Failure(mark, 1); } }
    if (selected[594]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(uint8(x.IsInFigure ? 1 : 0)); }
    catch { Failure(mark, 2); } }
    if (selected[595]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(uint8(x.IsNoAirControl ? 1 : 0)); }
    catch { Failure(mark, 3); } }
    if (selected[596]) { mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(uint8(x.IsEpicAirControl ? 1 : 0)); }
    catch { Failure(mark, 4); } }
    if (selected[597]) { mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(uint8(x.IsMasterAirControl ? 1 : 0)); }
    catch { Failure(mark, 5); } }
    if (selected[598]) { mark = body.GetPosition();
    try { body.Write(uint16(6)); body.Write(uint8(x.ChainCounter)); }
    catch { Failure(mark, 6); } }
    if (selected[599]) { mark = body.GetPosition();
    try { body.Write(uint16(7)); body.Write(uint16(x.ChainDelay)); }
    catch { Failure(mark, 7); } }
    if (selected[600]) { mark = body.GetPosition();
    try { body.Write(uint16(8)); body.Write(uint(x.TimeLeftForStuntCombo)); }
    catch { Failure(mark, 8); } }
    if (selected[601]) { mark = body.GetPosition();
    try { body.Write(uint16(9)); body.Write(uint(x.TimeElapsedSinceLastStunt)); }
    catch { Failure(mark, 9); } }
    if (selected[199]) { try {
      ReadLatestFigure(x.LatestFigure, path + ".LatestFigure", depth+1);
    } catch { Section(11, path + ".LatestFigure", Unreadable); } }
  }

void Read_NSceneVehiclePhy_SStuntFigure(NSceneVehiclePhy_SStuntFigure@ x, const string &in path, uint depth) {
    if (!selected[199] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(11, path, Limit); return; }
    objects++;
    if (x is null) { Section(11, path, Missing); return; }
    Section(11, path);
    uint64 mark;
    if (selected[602]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(int(x.Name)); }
    catch { Failure(mark, 1); } }
    if (selected[603]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(uint8(x.Combo)); }
    catch { Failure(mark, 2); } }
    if (selected[604]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(uint16(x.Angle)); }
    catch { Failure(mark, 3); } }
    if (selected[605]) { mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(uint16(x.Points)); }
    catch { Failure(mark, 4); } }
    if (selected[606]) { mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(float(x.Factor)); }
    catch { Failure(mark, 5); } }
    if (selected[607]) { mark = body.GetPosition();
    try { body.Write(uint16(6)); body.Write(uint8(x.StraightLanding ? 1 : 0)); }
    catch { Failure(mark, 6); } }
    if (selected[608]) { mark = body.GetPosition();
    try { body.Write(uint16(7)); body.Write(uint8(x.ReverseLanding ? 1 : 0)); }
    catch { Failure(mark, 7); } }
    if (selected[609]) { mark = body.GetPosition();
    try { body.Write(uint16(8)); body.Write(uint8(x.PerfectLanding ? 1 : 0)); }
    catch { Failure(mark, 8); } }
    if (selected[610]) { mark = body.GetPosition();
    try { body.Write(uint16(9)); body.Write(uint8(x.MasterJump ? 1 : 0)); }
    catch { Failure(mark, 9); } }
    if (selected[611]) { mark = body.GetPosition();
    try { body.Write(uint16(10)); body.Write(uint8(x.MasterLanding ? 1 : 0)); }
    catch { Failure(mark, 10); } }
    if (selected[612]) { mark = body.GetPosition();
    try { body.Write(uint16(11)); body.Write(uint8(x.EpicLanding ? 1 : 0)); }
    catch { Failure(mark, 11); } }
    if (selected[613]) { mark = body.GetPosition();
    try { body.Write(uint16(12)); body.Write(uint8(x.Wreck ? 1 : 0)); }
    catch { Failure(mark, 12); } }
  }

void ReadLatestFigure(const NSceneVehiclePhy_SStuntFigure &in x, const string &in path, uint depth) {
    if (!selected[199] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(11, path, Limit); return; }
    objects++;
    Section(11, path);
    uint64 mark;
    if (selected[602]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(int(x.Name)); }
    catch { Failure(mark, 1); } }
    if (selected[603]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(uint8(x.Combo)); }
    catch { Failure(mark, 2); } }
    if (selected[604]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(uint16(x.Angle)); }
    catch { Failure(mark, 3); } }
    if (selected[605]) { mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(uint16(x.Points)); }
    catch { Failure(mark, 4); } }
    if (selected[606]) { mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(float(x.Factor)); }
    catch { Failure(mark, 5); } }
    if (selected[607]) { mark = body.GetPosition();
    try { body.Write(uint16(6)); body.Write(uint8(x.StraightLanding ? 1 : 0)); }
    catch { Failure(mark, 6); } }
    if (selected[608]) { mark = body.GetPosition();
    try { body.Write(uint16(7)); body.Write(uint8(x.ReverseLanding ? 1 : 0)); }
    catch { Failure(mark, 7); } }
    if (selected[609]) { mark = body.GetPosition();
    try { body.Write(uint16(8)); body.Write(uint8(x.PerfectLanding ? 1 : 0)); }
    catch { Failure(mark, 8); } }
    if (selected[610]) { mark = body.GetPosition();
    try { body.Write(uint16(9)); body.Write(uint8(x.MasterJump ? 1 : 0)); }
    catch { Failure(mark, 9); } }
    if (selected[611]) { mark = body.GetPosition();
    try { body.Write(uint16(10)); body.Write(uint8(x.MasterLanding ? 1 : 0)); }
    catch { Failure(mark, 10); } }
    if (selected[612]) { mark = body.GetPosition();
    try { body.Write(uint16(11)); body.Write(uint8(x.EpicLanding ? 1 : 0)); }
    catch { Failure(mark, 11); } }
    if (selected[613]) { mark = body.GetPosition();
    try { body.Write(uint16(12)); body.Write(uint8(x.Wreck ? 1 : 0)); }
    catch { Failure(mark, 12); } }
  }

void Read_CSmArenaRulesEvent(CSmArenaRulesEvent@ x, const string &in path, uint depth) {
    if (!selected[201] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(13, path, Limit); return; }
    objects++;
    if (x is null) { Section(13, path, Missing); return; }
    Section(13, path);
    uint64 mark;
    if (selected[614]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(int(x.Type)); }
    catch { Failure(mark, 1); } }
    if (selected[615]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(int(x.Damage)); }
    catch { Failure(mark, 2); } }
    if (selected[616]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(uint(x.VictimShield)); }
    catch { Failure(mark, 3); } }
    if (selected[617]) { mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(int(x.ShooterPoints)); }
    catch { Failure(mark, 4); } }
    if (selected[618]) { mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(uint(x.ShooterClan)); }
    catch { Failure(mark, 5); } }
    if (selected[619]) { mark = body.GetPosition();
    try { body.Write(uint16(6)); body.Write(float(x.Height)); }
    catch { Failure(mark, 6); } }
    if (selected[620]) { mark = body.GetPosition();
    try { body.Write(uint16(7)); body.Write(uint(x.UserData)); }
    catch { Failure(mark, 7); } }
    if (selected[621]) { mark = body.GetPosition();
    try { body.Write(uint16(8)); Vector(x.ItemPosition); }
    catch { Failure(mark, 8); } }
    if (selected[622]) { mark = body.GetPosition();
    try { body.Write(uint16(9)); body.Write(float(x.MissDist)); }
    catch { Failure(mark, 9); } }
    if (selected[623]) { mark = body.GetPosition();
    try { body.Write(uint16(10)); body.Write(uint(x.WeaponNum)); }
    catch { Failure(mark, 10); } }
    if (selected[624]) { mark = body.GetPosition();
    try { body.Write(uint16(11)); body.Write(uint8(x.ShooterUsedAction ? 1 : 0)); }
    catch { Failure(mark, 11); } }
    if (selected[625]) { mark = body.GetPosition();
    try { body.Write(uint16(12)); body.Write(uint(x.ShooterWeaponNum)); }
    catch { Failure(mark, 12); } }
    if (selected[626]) { mark = body.GetPosition();
    try { body.Write(uint16(13)); body.Write(int(x.ShooterActionSlot)); }
    catch { Failure(mark, 13); } }
    if (selected[627]) { mark = body.GetPosition();
    try { body.Write(uint16(14)); body.Write(uint8(x.VictimUsedAction ? 1 : 0)); }
    catch { Failure(mark, 14); } }
    if (selected[628]) { mark = body.GetPosition();
    try { body.Write(uint16(15)); body.Write(uint(x.VictimWeaponNum)); }
    catch { Failure(mark, 15); } }
    if (selected[629]) { mark = body.GetPosition();
    try { body.Write(uint16(16)); body.Write(int(x.VictimActionSlot)); }
    catch { Failure(mark, 16); } }
    if (selected[630]) { mark = body.GetPosition();
    try { body.Write(uint16(17)); body.Write(int(x.ActionSlot)); }
    catch { Failure(mark, 17); } }
    if (selected[631]) { mark = body.GetPosition();
    try { body.Write(uint16(18)); body.Write(int(x.ActionInput)); }
    catch { Failure(mark, 18); } }
    if (selected[632]) { mark = body.GetPosition();
    try { body.Write(uint16(19)); body.Write(uint(x.WaypointTime)); }
    catch { Failure(mark, 19); } }
    if (selected[633]) { mark = body.GetPosition();
    try { body.Write(uint16(20)); body.Write(uint(x.WaypointLapTime)); }
    catch { Failure(mark, 20); } }
    if (selected[634]) { mark = body.GetPosition();
    try { body.Write(uint16(21)); body.Write(uint8(x.IsFinish ? 1 : 0)); }
    catch { Failure(mark, 21); } }
    if (selected[635]) { mark = body.GetPosition();
    try { body.Write(uint16(22)); body.Write(uint8(x.IsNewLap ? 1 : 0)); }
    catch { Failure(mark, 22); } }
    if (selected[636]) { mark = body.GetPosition();
    try { body.Write(uint16(23)); body.Write(uint8(x.PlayerWasSpawned ? 1 : 0)); }
    catch { Failure(mark, 23); } }
    if (selected[637]) { mark = body.GetPosition();
    try { body.Write(uint16(24)); body.Write(uint8(x.PlayerWasDisconnected ? 1 : 0)); }
    catch { Failure(mark, 24); } }
    if (selected[638]) { mark = body.GetPosition();
    try { body.Write(uint16(25)); body.Write(uint8(x.PlayerWasInLadderMatch ? 1 : 0)); }
    catch { Failure(mark, 25); } }
    if (selected[639]) { mark = body.GetPosition();
    try { body.Write(uint16(26)); Vector(x.PlayerLastPosition); }
    catch { Failure(mark, 26); } }
    if (selected[640]) { mark = body.GetPosition();
    try { body.Write(uint16(27)); Vector(x.PlayerLastAimDirection); }
    catch { Failure(mark, 27); } }
    if (selected[641]) { mark = body.GetPosition();
    try { body.Write(uint16(28)); body.Write(uint8(x.GiveUp ? 1 : 0)); }
    catch { Failure(mark, 28); } }
    if (selected[642]) { mark = body.GetPosition();
    try { body.Write(uint16(29)); body.Write(uint8(x.RegressRespawn ? 1 : 0)); }
    catch { Failure(mark, 29); } }
    if (selected[643]) { mark = body.GetPosition();
    try { body.Write(uint16(30)); body.Write(int(x.ActionChange)); }
    catch { Failure(mark, 30); } }
    if (selected[644]) { mark = body.GetPosition();
    try { body.Write(uint16(31)); body.Write(uint8(x.HasBeenPassed ? 1 : 0)); }
    catch { Failure(mark, 31); } }
    if (selected[645]) { mark = body.GetPosition();
    try { body.Write(uint16(32)); body.Write(uint8(x.HasBeenDiscarded ? 1 : 0)); }
    catch { Failure(mark, 32); } }
    if (selected[646]) { mark = body.GetPosition();
    try { body.Write(uint16(33)); body.Write(uint8(x.HasBeenProcessed ? 1 : 0)); }
    catch { Failure(mark, 33); } }
    if (selected[647]) { mark = body.GetPosition();
    try { if (x.Type == CSmArenaRulesEvent::EType::OnCommand && Reviewed("CSmArenaRulesEvent.CommandName", x.CommandName)) { body.Write(uint16(34)); Text(x.CommandName); } else Skip(34, Excluded); }
    catch { Failure(mark, 34); } }
    if (selected[648]) { mark = body.GetPosition();
    try { if (x.Type == CSmArenaRulesEvent::EType::OnCommand && Reviewed("CSmArenaRulesEvent.CommandName", x.CommandName)) { body.Write(uint16(35)); body.Write(uint8(x.CommandValueBoolean ? 1 : 0)); } else Skip(35, Excluded); }
    catch { Failure(mark, 35); } }
    if (selected[649]) { mark = body.GetPosition();
    try { if (x.Type == CSmArenaRulesEvent::EType::OnCommand && Reviewed("CSmArenaRulesEvent.CommandName", x.CommandName)) { body.Write(uint16(36)); body.Write(int(x.CommandValueInteger)); } else Skip(36, Excluded); }
    catch { Failure(mark, 36); } }
    if (selected[650]) { mark = body.GetPosition();
    try { if (x.Type == CSmArenaRulesEvent::EType::OnCommand && Reviewed("CSmArenaRulesEvent.CommandName", x.CommandName)) { body.Write(uint16(37)); body.Write(float(x.CommandValueReal)); } else Skip(37, Excluded); }
    catch { Failure(mark, 37); } }
    if (selected[651]) { mark = body.GetPosition();
    try { if (x.Type == CSmArenaRulesEvent::EType::OnCommand && Reviewed("CSmArenaRulesEvent.CommandName", x.CommandName)) { body.Write(uint16(38)); if (!Wide(x.CommandValueText)) { Failure(mark, 38, Unsupported); } } else Skip(38, Excluded); }
    catch { Failure(mark, 38); } }
    if (selected[652]) { mark = body.GetPosition();
    try { if (x.Type == CSmArenaRulesEvent::EType::OnCommand && Reviewed("CSmArenaRulesEvent.CommandName", x.CommandName)) { body.Write(uint16(39)); Vector(x.CommandValueVec2); } else Skip(39, Excluded); }
    catch { Failure(mark, 39); } }
    if (selected[653]) { mark = body.GetPosition();
    try { if (x.Type == CSmArenaRulesEvent::EType::OnCommand && Reviewed("CSmArenaRulesEvent.CommandName", x.CommandName)) { body.Write(uint16(40)); Vector(x.CommandValueVec3); } else Skip(40, Excluded); }
    catch { Failure(mark, 40); } }
    if (selected[654]) { mark = body.GetPosition();
    try { if (x.Type == CSmArenaRulesEvent::EType::OnCommand && Reviewed("CSmArenaRulesEvent.CommandName", x.CommandName)) { body.Write(uint16(41)); Vector(x.CommandValueInt2); } else Skip(41, Excluded); }
    catch { Failure(mark, 41); } }
    if (selected[655]) { mark = body.GetPosition();
    try { if (x.Type == CSmArenaRulesEvent::EType::OnCommand && Reviewed("CSmArenaRulesEvent.CommandName", x.CommandName)) { body.Write(uint16(42)); Vector(x.CommandValueInt3); } else Skip(42, Excluded); }
    catch { Failure(mark, 42); } }
    if (selected[656]) { mark = body.GetPosition();
    try { if (Reviewed("CSmArenaRulesEvent.ActionId", x.ActionId)) { body.Write(uint16(43)); if (!Wide(x.ActionId)) { Failure(mark, 43, Unsupported); } } else Skip(43, Excluded); }
    catch { Failure(mark, 43); } }
    if (selected[657]) { mark = body.GetPosition();
    try { if (Reviewed("CSmArenaRulesEvent.ShooterActionId", x.ShooterActionId)) { body.Write(uint16(44)); if (!Wide(x.ShooterActionId)) { Failure(mark, 44, Unsupported); } } else Skip(44, Excluded); }
    catch { Failure(mark, 44); } }
    if (selected[658]) { mark = body.GetPosition();
    try { if (Reviewed("CSmArenaRulesEvent.VictimActionId", x.VictimActionId)) { body.Write(uint16(45)); if (!Wide(x.VictimActionId)) { Failure(mark, 45, Unsupported); } } else Skip(45, Excluded); }
    catch { Failure(mark, 45); } }
    if (selected[659]) { mark = body.GetPosition();
    try { if (Reviewed("CSmArenaRulesEvent.ActionId", x.ActionId)) { body.Write(uint16(46)); if (!Wide(x.Param1)) { Failure(mark, 46, Unsupported); } } else Skip(46, Excluded); }
    catch { Failure(mark, 46); } }
    if (selected[660]) { mark = body.GetPosition();
    try { if (Reviewed("CSmArenaRulesEvent.ActionId", x.ActionId)) { body.Write(uint16(47)); uint count = x.Param2.Length;
      if (count > MaxItems) { Failure(mark, 47, Limit); }
      else {
        body.Write(count);
        for (uint j = 0; j < count && !Full(); j++) {
          if (!Wide(x.Param2[j])) { Failure(mark, 47, Unsupported); break; }
        }
      } } else Skip(47, Excluded); }
    catch { Failure(mark, 47); } }
    if (selected[190]) { try {
      Read_CSmScriptPlayer(x.Player, path + ".Player", depth+1);
    } catch { Section(2, path + ".Player", Unreadable); } }
    if (selected[199]) { try {
      Read_NSceneVehiclePhy_SStuntFigure(x.StuntFigure, path + ".StuntFigure", depth+1);
    } catch { Section(11, path + ".StuntFigure", Unreadable); } }
    if (selected[210]) { try {
      Read_CGameScriptEntity(x.VictimEntity, path + ".VictimEntity", depth+1);
    } catch { Section(22, path + ".VictimEntity", Unreadable); } }
    if (selected[210]) { try {
      Read_CGameScriptEntity(x.ShooterEntity, path + ".ShooterEntity", depth+1);
    } catch { Section(22, path + ".ShooterEntity", Unreadable); } }
    if (selected[215]) { try {
      Read_CGamePlayerInfo(x.User, path + ".User", depth+1);
    } catch { Section(27, path + ".User", Unreadable); } }
    if (selected[334]) { try {
      Read_CSmScriptMapLandmark(x.Landmark, path + ".Landmark", depth+1);
    } catch { Section(146, path + ".Landmark", Unreadable); } }
    if (selected[343]) { try {
      Read_CSmObject(x.Object, path + ".Object", depth+1);
    } catch { Section(155, path + ".Object", Unreadable); } }
  }

void Read_CGameManiaAppPlaygroundScriptEvent(CGameManiaAppPlaygroundScriptEvent@ x, const string &in path, uint depth) {
    if (!selected[203] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(15, path, Limit); return; }
    objects++;
    if (x is null) { Section(15, path, Missing); return; }
    if (x.Type == CGameManiaAppScriptEvent::EType::KeyPress || x.Type == CGameManiaAppScriptEvent::EType::ExternalCustomEvent || x.PlaygroundType == CGameManiaAppPlaygroundScriptEvent::EType::KeyPress) return;
    Section(15, path);
    uint64 mark;
    if (selected[661]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(int(x.Type)); }
    catch { Failure(mark, 1); } }
    if (selected[662]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); if (!Wide(x.PlaygroundScriptEventType)) { Failure(mark, 2, Unsupported); } }
    catch { Failure(mark, 2); } }
    if (selected[663]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); if (!Wide(x.CustomEventType)) { Failure(mark, 3, Unsupported); } }
    catch { Failure(mark, 3); } }
    if (selected[664]) { mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(int(x.MenuNavAction)); }
    catch { Failure(mark, 4); } }
    if (selected[665]) { mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(uint8(x.IsActionAutoRepeat ? 1 : 0)); }
    catch { Failure(mark, 5); } }
    if (selected[666]) { mark = body.GetPosition();
    try { body.Write(uint16(6)); body.Write(int(x.PlaygroundType)); }
    catch { Failure(mark, 6); } }
    if (selected[667]) { mark = body.GetPosition();
    try { body.Write(uint16(7)); body.Write(int(x.GameplaySpecialType)); }
    catch { Failure(mark, 7); } }
    if (selected[668]) { mark = body.GetPosition();
    try { body.Write(uint16(8)); body.Write(int(x.GameplayTurboRoulette)); }
    catch { Failure(mark, 8); } }
    if (selected[669]) { mark = body.GetPosition();
    try { body.Write(uint16(9)); body.Write(uint8(x.IsBoostUpElseDown ? 1 : 0)); }
    catch { Failure(mark, 9); } }
    if (selected[670]) { mark = body.GetPosition();
    try { body.Write(uint16(10)); body.Write(uint(x.WaypointLandmarkIndex)); }
    catch { Failure(mark, 10); } }
    if (selected[671]) { mark = body.GetPosition();
    try { body.Write(uint16(11)); body.Write(uint(x.RaceWaypointTime)); }
    catch { Failure(mark, 11); } }
    if (selected[672]) { mark = body.GetPosition();
    try { body.Write(uint16(12)); body.Write(int(x.DiffWithBestRace)); }
    catch { Failure(mark, 12); } }
    if (selected[673]) { mark = body.GetPosition();
    try { body.Write(uint16(13)); body.Write(uint8(x.DiffWithBestRace_IsValid ? 1 : 0)); }
    catch { Failure(mark, 13); } }
    if (selected[674]) { mark = body.GetPosition();
    try { body.Write(uint16(14)); body.Write(uint(x.LapWaypointTime)); }
    catch { Failure(mark, 14); } }
    if (selected[675]) { mark = body.GetPosition();
    try { body.Write(uint16(15)); body.Write(int(x.DiffWithBestLap)); }
    catch { Failure(mark, 15); } }
    if (selected[676]) { mark = body.GetPosition();
    try { body.Write(uint16(16)); body.Write(uint8(x.DiffWithBestLap_IsValid ? 1 : 0)); }
    catch { Failure(mark, 16); } }
    if (selected[677]) { mark = body.GetPosition();
    try { body.Write(uint16(17)); body.Write(uint8(x.IsFinish ? 1 : 0)); }
    catch { Failure(mark, 17); } }
    if (selected[678]) { mark = body.GetPosition();
    try { body.Write(uint16(18)); body.Write(uint8(x.IsNewLap ? 1 : 0)); }
    catch { Failure(mark, 18); } }
    if (selected[679]) { mark = body.GetPosition();
    try { body.Write(uint16(19)); body.Write(uint(x.RaceWaypointCount)); }
    catch { Failure(mark, 19); } }
    if (selected[680]) { mark = body.GetPosition();
    try { body.Write(uint16(20)); body.Write(uint(x.LapWaypointCount)); }
    catch { Failure(mark, 20); } }
    if (selected[681]) { mark = body.GetPosition();
    try { body.Write(uint16(21)); body.Write(uint(x.RaceWaypointIndex)); }
    catch { Failure(mark, 21); } }
    if (selected[682]) { mark = body.GetPosition();
    try { body.Write(uint16(22)); body.Write(uint(x.LapWaypointIndex)); }
    catch { Failure(mark, 22); } }
    if (selected[683]) { mark = body.GetPosition();
    try { body.Write(uint16(23)); body.Write(uint8(x.HasBeenProcessed ? 1 : 0)); }
    catch { Failure(mark, 23); } }
    if (selected[684]) { mark = body.GetPosition();
    try { if (Reviewed("CGameManiaAppPlaygroundScriptEvent.PlaygroundScriptEventType", x.PlaygroundScriptEventType)) { body.Write(uint16(24)); uint count = x.PlaygroundScriptEventData.Length;
      if (count > MaxItems) { Failure(mark, 24, Limit); }
      else {
        body.Write(count);
        for (uint j = 0; j < count && !Full(); j++) {
          if (!Wide(x.PlaygroundScriptEventData[j])) { Failure(mark, 24, Unsupported); break; }
        }
      } } else Skip(24, Excluded); }
    catch { Failure(mark, 24); } }
    if (selected[685]) { mark = body.GetPosition();
    try { if (Reviewed("CGameManiaAppPlaygroundScriptEvent.CustomEventType", x.CustomEventType)) { body.Write(uint16(25)); uint count = x.CustomEventData.Length;
      if (count > MaxItems) { Failure(mark, 25, Limit); }
      else {
        body.Write(count);
        for (uint j = 0; j < count && !Full(); j++) {
          if (!Wide(x.CustomEventData[j])) { Failure(mark, 25, Unsupported); break; }
        }
      } } else Skip(25, Excluded); }
    catch { Failure(mark, 25); } }
    if (selected[297]) { try {
      Read_CGameGhostScript(x.Ghost, path + ".Ghost", depth+1);
    } catch { Section(109, path + ".Ghost", Unreadable); } }
  }

void Read_CGameManialinkScriptEvent(CGameManialinkScriptEvent@ x, const string &in path, uint depth, bool pageVisible) {
    if (!selected[205] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(17, path, Limit); return; }
    objects++;
    if (x is null) { Section(17, path, Missing); return; }
    if (x.Type == CGameManialinkScriptEvent::EType::KeyPress) return;
    Section(17, path);
    uint64 mark;
    if (selected[686]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(int(x.Type)); }
    catch { Failure(mark, 1); } }
    if (selected[687]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); Text(x.ControlId); }
    catch { Failure(mark, 2); } }
    if (selected[688]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(int(x.MenuNavAction)); }
    catch { Failure(mark, 3); } }
    if (selected[689]) { mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(uint8(x.IsActionAutoRepeat ? 1 : 0)); }
    catch { Failure(mark, 4); } }
    if (selected[690]) { mark = body.GetPosition();
    try { body.Write(uint16(5)); if (!Wide(x.CustomEventType)) { Failure(mark, 5, Unsupported); } }
    catch { Failure(mark, 5); } }
    if (selected[691]) { mark = body.GetPosition();
    try { body.Write(uint16(6)); if (!Wide(x.PluginCustomEventType)) { Failure(mark, 6, Unsupported); } }
    catch { Failure(mark, 6); } }
    if (selected[692]) { mark = body.GetPosition();
    try { body.Write(uint16(7)); body.Write(uint8(x.HasBeenProcessed ? 1 : 0)); }
    catch { Failure(mark, 7); } }
    if (selected[693]) { mark = body.GetPosition();
    try { if (Reviewed("CGameManialinkScriptEvent.CustomEventType", x.CustomEventType)) { body.Write(uint16(8)); uint count = x.CustomEventData.Length;
      if (count > MaxItems) { Failure(mark, 8, Limit); }
      else {
        body.Write(count);
        for (uint j = 0; j < count && !Full(); j++) {
          if (!Wide(x.CustomEventData[j])) { Failure(mark, 8, Unsupported); break; }
        }
      } } else Skip(8, Excluded); }
    catch { Failure(mark, 8); } }
    if (selected[694]) { mark = body.GetPosition();
    try { if (Reviewed("CGameManialinkScriptEvent.PluginCustomEventType", x.PluginCustomEventType)) { body.Write(uint16(9)); uint count = x.PluginCustomEventData.Length;
      if (count > MaxItems) { Failure(mark, 9, Limit); }
      else {
        body.Write(count);
        for (uint j = 0; j < count && !Full(); j++) {
          if (!Wide(x.PluginCustomEventData[j])) { Failure(mark, 9, Unsupported); break; }
        }
      } } else Skip(9, Excluded); }
    catch { Failure(mark, 9); } }
    if (selected[233]) { try {
      if ((setup || results) && pageVisible && (setup || x.Type == CGameManialinkScriptEvent::EType::EntrySubmit)) {
      {
    auto candidate = cast<CGameManialinkEntry>(x.Control);
    if (candidate !is null) Read_CGameManialinkEntry(candidate, path + ".Control", depth+1);
    else Section(45, path + ".Control", x.Control is null ? Missing : WrongClass);
  }
    }
    } catch { Section(45, path + ".Control", Unreadable); } }
  }

void Read_CGameManiaAppScriptEvent(CGameManiaAppScriptEvent@ x, const string &in path, uint depth) {
    if (!selected[207] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(19, path, Limit); return; }
    objects++;
    if (x is null) { Section(19, path, Missing); return; }
    if (x.Type == CGameManiaAppScriptEvent::EType::KeyPress || x.Type == CGameManiaAppScriptEvent::EType::ExternalCustomEvent) return;
    Section(19, path);
    uint64 mark;
    if (selected[695]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(int(x.Type)); }
    catch { Failure(mark, 1); } }
    if (selected[696]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); if (!Wide(x.CustomEventType)) { Failure(mark, 2, Unsupported); } }
    catch { Failure(mark, 2); } }
    if (selected[697]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(int(x.MenuNavAction)); }
    catch { Failure(mark, 3); } }
    if (selected[698]) { mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(uint8(x.IsActionAutoRepeat ? 1 : 0)); }
    catch { Failure(mark, 4); } }
    if (selected[699]) { mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(uint8(x.HasBeenProcessed ? 1 : 0)); }
    catch { Failure(mark, 5); } }
    if (selected[700]) { mark = body.GetPosition();
    try { if (Reviewed("CGameManiaAppScriptEvent.CustomEventType", x.CustomEventType)) { body.Write(uint16(6)); uint count = x.CustomEventData.Length;
      if (count > MaxItems) { Failure(mark, 6, Limit); }
      else {
        body.Write(count);
        for (uint j = 0; j < count && !Full(); j++) {
          if (!Wide(x.CustomEventData[j])) { Failure(mark, 6, Unsupported); break; }
        }
      } } else Skip(6, Excluded); }
    catch { Failure(mark, 6); } }
  }

void Read_CGamePlaygroundUIConfigEvent(CGamePlaygroundUIConfigEvent@ x, const string &in path, uint depth) {
    if (!selected[208] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(20, path, Limit); return; }
    objects++;
    if (x is null) { Section(20, path, Missing); return; }
    if (x.Type == CGamePlaygroundUIConfigEvent::EType::OnModuleStorePurchase || x.Type == CGamePlaygroundUIConfigEvent::EType::OnModuleInventoryDrop || x.Type == CGamePlaygroundUIConfigEvent::EType::OnModuleInventoryEquip) return;
    if (!(x.ModuleType == CGamePlaygroundUIConfigEvent::EModuleType::Hud || x.ModuleType == CGamePlaygroundUIConfigEvent::EModuleType::ScoresTable || x.ModuleType == CGamePlaygroundUIConfigEvent::EModuleType::Chrono || x.ModuleType == CGamePlaygroundUIConfigEvent::EModuleType::SpeedMeter || x.ModuleType == CGamePlaygroundUIConfigEvent::EModuleType::PlayerState || x.ModuleType == CGamePlaygroundUIConfigEvent::EModuleType::TeamState || (x.ModuleType == CGamePlaygroundUIConfigEvent::EModuleType::Undefined && x.Type == CGamePlaygroundUIConfigEvent::EType::OnLayerCustomEvent))) return;
    Section(20, path);
    uint64 mark;
    if (selected[701]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(int(x.Type)); }
    catch { Failure(mark, 1); } }
    if (selected[702]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(int(x.ModuleType)); }
    catch { Failure(mark, 2); } }
    if (selected[703]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); if (!Wide(x.CustomEventType)) { Failure(mark, 3, Unsupported); } }
    catch { Failure(mark, 3); } }
    if (selected[704]) { mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(uint8(x.HasBeenPassed ? 1 : 0)); }
    catch { Failure(mark, 4); } }
    if (selected[705]) { mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(uint8(x.HasBeenDiscarded ? 1 : 0)); }
    catch { Failure(mark, 5); } }
    if (selected[706]) { mark = body.GetPosition();
    try { body.Write(uint16(6)); body.Write(uint8(x.HasBeenProcessed ? 1 : 0)); }
    catch { Failure(mark, 6); } }
    if (selected[707]) { mark = body.GetPosition();
    try { if (Reviewed("CGamePlaygroundUIConfigEvent.CustomEventType", x.CustomEventType)) { body.Write(uint16(7)); uint count = x.CustomEventData.Length;
      if (count > MaxItems) { Failure(mark, 7, Limit); }
      else {
        body.Write(count);
        for (uint j = 0; j < count && !Full(); j++) {
          if (!Wide(x.CustomEventData[j])) { Failure(mark, 7, Unsupported); break; }
        }
      } } else Skip(7, Excluded); }
    catch { Failure(mark, 7); } }
    if (selected[708]) { mark = body.GetPosition();
    try { if (Reviewed("CGamePlaygroundUIConfigEvent.CustomEventType", x.CustomEventType)) { body.Write(uint16(8)); if (!Wide(x.Param1)) { Failure(mark, 8, Unsupported); } } else Skip(8, Excluded); }
    catch { Failure(mark, 8); } }
    if (selected[709]) { mark = body.GetPosition();
    try { if (Reviewed("CGamePlaygroundUIConfigEvent.CustomEventType", x.CustomEventType)) { body.Write(uint16(9)); uint count = x.Param2.Length;
      if (count > MaxItems) { Failure(mark, 9, Limit); }
      else {
        body.Write(count);
        for (uint j = 0; j < count && !Full(); j++) {
          if (!Wide(x.Param2[j])) { Failure(mark, 9, Unsupported); break; }
        }
      } } else Skip(9, Excluded); }
    catch { Failure(mark, 9); } }
    if (selected[276]) { try {
      Read_CGamePlaygroundUIConfig(x.UI, path + ".UI", depth+1);
    } catch { Section(88, path + ".UI", Unreadable); } }
    if (selected[276]) { try {
      Read_CGamePlaygroundUIConfig(x.UIConfig, path + ".UIConfig", depth+1);
    } catch { Section(88, path + ".UIConfig", Unreadable); } }
  }

void Read_CGameServerPluginEvent(CGameServerPluginEvent@ x, const string &in path, uint depth) {
    if (!selected[209] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(21, path, Limit); return; }
    objects++;
    if (x is null) { Section(21, path, Missing); return; }
    if (x.Type == CGameServerPluginEvent::EType::ChatCommand || x.Type == CGameServerPluginEvent::EType::ChatMessage) return;
    Section(21, path);
    uint64 mark;
    if (selected[710]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(int(x.Type)); }
    catch { Failure(mark, 1); } }
    if (selected[711]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); if (!Wide(x.ModeCallbackType)) { Failure(mark, 2, Unsupported); } }
    catch { Failure(mark, 2); } }
    if (selected[712]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); uint count = x.EndMatchRanks.Length;
      if (count > MaxItems) { Failure(mark, 3, Limit); }
      else {
        body.Write(count);
        for (uint j = 0; j < count && !Full(); j++) {
          body.Write(uint(x.EndMatchRanks[j]));
        }
      } }
    catch { Failure(mark, 3); } }
    if (selected[713]) { mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(uint8(x.HasBeenProcessed ? 1 : 0)); }
    catch { Failure(mark, 4); } }
    if (selected[714]) { mark = body.GetPosition();
    try { if (Reviewed("CGameServerPluginEvent.ModeCallbackType", x.ModeCallbackType)) { body.Write(uint16(5)); uint count = x.ModeCallbackData.Length;
      if (count > MaxItems) { Failure(mark, 5, Limit); }
      else {
        body.Write(count);
        for (uint j = 0; j < count && !Full(); j++) {
          if (!Wide(x.ModeCallbackData[j])) { Failure(mark, 5, Unsupported); break; }
        }
      } } else Skip(5, Excluded); }
    catch { Failure(mark, 5); } }
    if (selected[290]) { try {
      uint n = x.EndMatchScores.Length;
      if (n == 0) Section(102, path + ".EndMatchScores", Empty);
      uint stop = 512;
      if (n > stop) Section(102, path + ".EndMatchScores", Limit);
      for (uint i = 0; i < n && i < stop && !Full(); i++) {
        if (objects >= MaxObjects) { Section(102, path + ".EndMatchScores", Limit); break; }
        try {
          {
    auto candidate = cast<CSmArenaScore>(x.EndMatchScores[i]);
    if (candidate !is null) Read_CSmArenaScore(candidate, path + ".EndMatchScores" + "[" + i + "]", depth+1);
    else Section(102, path + ".EndMatchScores" + "[" + i + "]", x.EndMatchScores[i] is null ? Missing : WrongClass);
  }
        } catch { Section(102, path + ".EndMatchScores" + "[" + i + "]", Unreadable); }
      }
    } catch { Section(102, path + ".EndMatchScores", Unreadable); } }
  }

void Read_CGameScriptEntity(CGameScriptEntity@ x, const string &in path, uint depth) {
    if (!selected[210] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(22, path, Limit); return; }
    objects++;
    if (x is null) { Section(22, path, Missing); return; }
    Section(22, path);
    uint64 mark;
    if (selected[715]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(uint(x.MarkerId.Value)); }
    catch { Failure(mark, 1); } }
  }

void Read_CGameManialinkFrame(CGameManialinkFrame@ x, const string &in path, uint depth) {
    if (!selected[212] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(24, path, Limit); return; }
    objects++;
    if (x is null) { Section(24, path, Missing); return; }
    if (!x.Visible) return;
    Section(24, path);
    uint64 mark;
    if (selected[716]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); Text(x.ControlId); }
    catch { Failure(mark, 1); } }
    if (selected[717]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(uint8(x.Visible ? 1 : 0)); }
    catch { Failure(mark, 2); } }
    if (selected[718]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(uint8(x.IsFocused ? 1 : 0)); }
    catch { Failure(mark, 3); } }
    if (selected[212] || selected[233] || selected[372]) { try {
      if ((setup || results)) {
      uint n = x.Controls.Length;
      if (n == 0) Section(24, path + ".Controls", Empty);
      uint stop = 128;
      if (n > stop) Section(24, path + ".Controls", Limit);
      for (uint i = 0; i < n && i < stop && !Full(); i++) {
        if (objects >= MaxObjects) { Section(24, path + ".Controls", Limit); break; }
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
        } catch { Section(24, path + ".Controls" + "[" + i + "]", Unreadable); }
      }
    }
    } catch { Section(24, path + ".Controls", Unreadable); } }
  }

void Read_CGamePlayerInfo(CGamePlayerInfo@ x, const string &in path, uint depth) {
    if (!selected[215] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(27, path, Limit); return; }
    objects++;
    if (x is null) { Section(27, path, Missing); return; }
    Section(27, path);
    uint64 mark;
    if (selected[719]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(uint(x.Id.Value)); }
    catch { Failure(mark, 1); } }
    if (selected[720]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); if (!Wide(x.Name)) { Failure(mark, 2, Unsupported); } }
    catch { Failure(mark, 2); } }
    if (selected[721]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); Vector(x.Color); }
    catch { Failure(mark, 3); } }
    if (selected[722]) { mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(uint8(x.IsFakeUser ? 1 : 0)); }
    catch { Failure(mark, 4); } }
    if (selected[723]) { mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(uint(x.RequestedClan)); }
    catch { Failure(mark, 5); } }
    if (selected[724]) { mark = body.GetPosition();
    try { body.Write(uint16(6)); body.Write(uint8(x.RequestsSpectate ? 1 : 0)); }
    catch { Failure(mark, 6); } }
    if (selected[725]) { mark = body.GetPosition();
    try { body.Write(uint16(7)); body.Write(uint(x.PlaygroundTeamRequested)); }
    catch { Failure(mark, 7); } }
    if (selected[726]) { mark = body.GetPosition();
    try { body.Write(uint16(8)); body.Write(float(x.LightTrailLinearHue)); }
    catch { Failure(mark, 8); } }
    if (selected[727]) { mark = body.GetPosition();
    try { body.Write(uint16(9)); body.Write(uint(x.PlaygroundRoundNum)); }
    catch { Failure(mark, 9); } }
    if (selected[728]) { mark = body.GetPosition();
    try { body.Write(uint16(10)); Text(x.GameStateName); }
    catch { Failure(mark, 10); } }
    if (selected[729]) { mark = body.GetPosition();
    try { body.Write(uint16(11)); body.Write(int(x.PlayerType)); }
    catch { Failure(mark, 11); } }
    if (selected[730]) { mark = body.GetPosition();
    try { body.Write(uint16(12)); body.Write(uint(x.State)); }
    catch { Failure(mark, 12); } }
    if (selected[731]) { mark = body.GetPosition();
    try { body.Write(uint16(13)); body.Write(uint(x.ChallengeSequenceNumber)); }
    catch { Failure(mark, 13); } }
    if (selected[732]) { mark = body.GetPosition();
    try { body.Write(uint16(14)); body.Write(int(x.SpectatorMode)); }
    catch { Failure(mark, 14); } }
    if (selected[733]) { mark = body.GetPosition();
    try { body.Write(uint16(15)); body.Write(uint8(x.IsFirstPartyDisplayName ? 1 : 0)); }
    catch { Failure(mark, 15); } }
    if (selected[734]) { mark = body.GetPosition();
    try { body.Write(uint16(16)); body.Write(uint8(x.IsSpectator ? 1 : 0)); }
    catch { Failure(mark, 16); } }
    if (selected[735]) { mark = body.GetPosition();
    try { body.Write(uint16(17)); Text(x.Trigram); }
    catch { Failure(mark, 17); } }
  }

void Read_CGameCtnMenusManiaPlanet(CGameCtnMenusManiaPlanet@ x, const string &in path, uint depth) {
    if (!selected[218] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(30, path, Limit); return; }
    objects++;
    if (x is null) { Section(30, path, Missing); return; }
    Section(30, path);
    uint64 mark;
    if (selected[736]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(uint(x.HotSeatTime)); }
    catch { Failure(mark, 1); } }
    if (selected[737]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(uint(x.HotSeatTries)); }
    catch { Failure(mark, 2); } }
    if (selected[738]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(int(x.HotSeatGameMode)); }
    catch { Failure(mark, 3); } }
    if (selected[739]) { mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(uint8(x.SplitScreen_2Players ? 1 : 0)); }
    catch { Failure(mark, 4); } }
    if (selected[740]) { mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(uint8(x.SplitScreen_3Players ? 1 : 0)); }
    catch { Failure(mark, 5); } }
    if (selected[741]) { mark = body.GetPosition();
    try { body.Write(uint16(6)); body.Write(uint8(x.SplitScreen_4Players ? 1 : 0)); }
    catch { Failure(mark, 6); } }
    if (selected[742]) { mark = body.GetPosition();
    try { body.Write(uint16(7)); body.Write(uint8(x.SplitScreen_ScoreLeft ? 1 : 0)); }
    catch { Failure(mark, 7); } }
    if (selected[743]) { mark = body.GetPosition();
    try { body.Write(uint16(8)); body.Write(uint8(x.SplitScreen_ScoreMiddle ? 1 : 0)); }
    catch { Failure(mark, 8); } }
    if (selected[744]) { mark = body.GetPosition();
    try { body.Write(uint16(9)); body.Write(uint8(x.SplitScreen_ScoreRight ? 1 : 0)); }
    catch { Failure(mark, 9); } }
    if (selected[745]) { mark = body.GetPosition();
    try { body.Write(uint16(10)); body.Write(uint8(x.SplitScreen_SplitVertical ? 1 : 0)); }
    catch { Failure(mark, 10); } }
    if (selected[746]) { mark = body.GetPosition();
    try { body.Write(uint16(11)); body.Write(uint8(x.SplitScreen_SplitHorizontal ? 1 : 0)); }
    catch { Failure(mark, 11); } }
    if (selected[747]) { mark = body.GetPosition();
    try { body.Write(uint16(12)); body.Write(uint(x.MenuSplitScreenMode_CompetitionPoints)); }
    catch { Failure(mark, 12); } }
    if (selected[748]) { mark = body.GetPosition();
    try { body.Write(uint16(13)); body.Write(int(x.ChallengeDifficulty)); }
    catch { Failure(mark, 13); } }
    if (selected[749]) { mark = body.GetPosition();
    try { if (results || (setup && ProbeNameId.Length > 0 && x.Menus !is null && x.Menus.CurrentFrame is approvedFrame && VerifiedFocus(x.Menus))) { body.Write(uint16(14)); Text(x.SelectedName); } else Skip(14, Excluded); }
    catch { Failure(mark, 14); } }
    if (selected[750]) { mark = body.GetPosition();
    try { body.Write(uint16(15)); body.Write(uint(x.MenuChooseChallenge_ChallengesCount)); }
    catch { Failure(mark, 15); } }
    if (selected[751]) { mark = body.GetPosition();
    try { body.Write(uint16(16)); body.Write(uint8(x.MenuChooseChallenge_Flatten ? 1 : 0)); }
    catch { Failure(mark, 16); } }
    if (selected[752]) { mark = body.GetPosition();
    try { body.Write(uint16(17)); body.Write(uint8(x.MenuChooseChallenge_SortByName ? 1 : 0)); }
    catch { Failure(mark, 17); } }
    if (selected[753]) { mark = body.GetPosition();
    try { body.Write(uint16(18)); body.Write(uint8(x.MenuChooseChallenge_SortOrderAsc ? 1 : 0)); }
    catch { Failure(mark, 18); } }
    if (selected[754]) { mark = body.GetPosition();
    try { if (results) { body.Write(uint16(19)); if (!Wide(x.SelectedNickname)) { Failure(mark, 19, Unsupported); } } else Skip(19, Excluded); }
    catch { Failure(mark, 19); } }
    if (selected[221]) { try {
      if ((setup || results)) {
      Read_CGameMenu(x.Menus, path + ".Menus", depth+1);
    }
    } catch { Section(33, path + ".Menus", Unreadable); } }
    if (selected[221]) { try {
      if ((setup || results)) {
      Read_CGameMenu(x.InGameDialogs, path + ".InGameDialogs", depth+1);
    }
    } catch { Section(33, path + ".InGameDialogs", Unreadable); } }
    if (selected[225]) { try {
      if ((setup || results)) {
      Read_CGameManiaAppTitle(x.MenuCustom_CurrentManiaApp, path + ".MenuCustom_CurrentManiaApp", depth+1);
    }
    } catch { Section(37, path + ".MenuCustom_CurrentManiaApp", Unreadable); } }
    if (selected[231]) { try {
      if ((setup || results)) {
      Read_CGameManialinkScriptHandler(x.ManialinkScriptHandlerMenus, path + ".ManialinkScriptHandlerMenus", depth+1);
    }
    } catch { Section(43, path + ".ManialinkScriptHandlerMenus", Unreadable); } }
    if (selected[304]) { try {
      if (!setup) {
      Read_CGameCtnChallenge(x.CurGameChallenge, path + ".CurGameChallenge", depth+1);
    }
    } catch { Section(116, path + ".CurGameChallenge", Unreadable); } }
    if (selected[306]) { try {
      if (!setup) {
      Read_CGameCtnChallengeInfo(x.SelectedChallengeInfo, path + ".SelectedChallengeInfo", depth+1);
    }
    } catch { Section(118, path + ".SelectedChallengeInfo", Unreadable); } }
  }

void Read_CGameMenu(CGameMenu@ x, const string &in path, uint depth) {
    if (!selected[221] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(33, path, Limit); return; }
    objects++;
    if (x is null) { Section(33, path, Missing); return; }
    if (x.CurrentFrame is null || !x.CurrentFrame.IsVisible || (!results && x.CurrentFrame !is approvedFrame)) return;
    Section(33, path);
    uint64 mark;
    if (selected[755]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); Text(x.IdName); }
    catch { Failure(mark, 1); } }
    if (selected[756]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(int(x.MenuOrder)); }
    catch { Failure(mark, 2); } }
    if (selected[757]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(uint8(x.EnableFrameStack ? 1 : 0)); }
    catch { Failure(mark, 3); } }
    if (selected[223]) { try {
      if ((setup || results)) {
      Read_CGameMenuFrame(x.CurrentFrame, path + ".CurrentFrame", depth+1);
    }
    } catch { Section(35, path + ".CurrentFrame", Unreadable); } }
    if (selected[235]) { try {
      if ((setup || results)) {
      {
    auto candidate = cast<CControlEntry>(x.CurrentFocusedControl);
    if (candidate !is null) Read_CControlEntry(candidate, path + ".CurrentFocusedControl", depth+1);
    else Section(47, path + ".CurrentFocusedControl", x.CurrentFocusedControl is null ? Missing : WrongClass);
  }
    }
    } catch { Section(47, path + ".CurrentFocusedControl", Unreadable); } }
  }

void Read_CGameMenuFrame(CGameMenuFrame@ x, const string &in path, uint depth) {
    if (!selected[223] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(35, path, Limit); return; }
    objects++;
    if (x is null) { Section(35, path, Missing); return; }
    Section(35, path);
    uint64 mark;
    if (selected[758]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); Text(x.IdName); }
    catch { Failure(mark, 1); } }
    if (selected[759]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(uint8(x.IsVisible ? 1 : 0)); }
    catch { Failure(mark, 2); } }
    if (selected[760]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(uint8(x.IsFocused ? 1 : 0)); }
    catch { Failure(mark, 3); } }
    if (selected[761]) { mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(uint8(x.IsSelected ? 1 : 0)); }
    catch { Failure(mark, 4); } }
    if (selected[235] || selected[373] || selected[357]) { try {
      if (results) {
      uint n = x.Childs.Length;
      if (n == 0) Section(47, path + ".Childs", Empty);
      uint stop = 128;
      if (n > stop) Section(47, path + ".Childs", Limit);
      for (uint i = 0; i < n && i < stop && !Full(); i++) {
        if (objects >= MaxObjects) { Section(47, path + ".Childs", Limit); break; }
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
        } catch { Section(47, path + ".Childs" + "[" + i + "]", Unreadable); }
      }
    }
    } catch { Section(47, path + ".Childs", Unreadable); } }
  }

void Queue_CGameManiaAppTitle(CGameManiaAppTitle@ x, const string &in path, uint depth = 0) {
    if (!selected[207]) return;
    if (x is null) { Section(19, path + ".PendingEvents", Missing); return; }
    try {
      uint n = x.PendingEvents.Length;
      if (n == 0) Section(19, path + ".PendingEvents", Empty);
      uint stop = 512;
      if (n > stop) Section(19, path + ".PendingEvents", Limit);
      for (uint i = 0; i < n && i < stop && !Full(); i++) {
        if (objects >= MaxObjects) { Section(19, path + ".PendingEvents", Limit); break; }
        try {
          Read_CGameManiaAppScriptEvent(x.PendingEvents[i], path + ".PendingEvents" + "[" + i + "]", depth+1);
        } catch { Section(19, path + ".PendingEvents" + "[" + i + "]", Unreadable); }
      }
    } catch { Section(19, path + ".PendingEvents", Unreadable); }
  }

void QueueLayers(CGameManiaAppTitle@ x, const string &in path) {
    if (!selected[205] || x is null) return;
    try {
      if (!x.IsVisible) return;
      uint n = x.UILayers.Length;
      if (n > 512) Section(39, path + ".UILayers", Limit);
      for (uint i = 0; i < n && i < 512 && !Full(); i++) {
        try {
          auto layer = x.UILayers[i];
          if (layer is null || !layer.IsVisible) continue;
          auto page = layer.LocalPage;
          if (page is null || page.ScriptHandler is null) continue;
          string source = path + ".UILayers[" + i + "].LocalPage.ScriptHandler";
          auto handler = cast<CGameManialinkScriptHandler>(page.ScriptHandler);
          if (handler is null) Section(43, source, WrongClass);
          else Queue_CGameManialinkScriptHandler(handler, source);
        } catch { Section(39, path + ".UILayers[" + i + "]", Unreadable); }
      }
    } catch { Section(39, path + ".UILayers", Unreadable); }
  }

void Read_CGameManiaAppTitle(CGameManiaAppTitle@ x, const string &in path, uint depth) {
    if (!selected[225] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(37, path, Limit); return; }
    objects++;
    if (x is null) { Section(37, path, Missing); return; }
    Section(37, path);
    uint64 mark;
    if (selected[762]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(int(x.Now)); }
    catch { Failure(mark, 1); } }
    if (selected[763]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(uint8(x.IsVisible ? 1 : 0)); }
    catch { Failure(mark, 2); } }
    if (selected[764]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(uint8(x.LoadingScreenRequireKeyPressed ? 1 : 0)); }
    catch { Failure(mark, 3); } }
    if (selected[765]) { mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(uint8(x.EnableMenuNavigationInputs ? 1 : 0)); }
    catch { Failure(mark, 4); } }
    Queue_CGameManiaAppTitle(x, path, depth);
    if (selected[227]) { try {
      if (x.IsVisible) {
      uint n = x.UILayers.Length;
      if (n == 0) Section(39, path + ".UILayers", Empty);
      uint stop = 512;
      if (n > stop) Section(39, path + ".UILayers", Limit);
      for (uint i = 0; i < n && i < stop && !Full(); i++) {
        if (objects >= MaxObjects) { Section(39, path + ".UILayers", Limit); break; }
        try {
          Read_CGameUILayer(x.UILayers[i], path + ".UILayers" + "[" + i + "]", depth+1);
        } catch { Section(39, path + ".UILayers" + "[" + i + "]", Unreadable); }
      }
    }
    } catch { Section(39, path + ".UILayers", Unreadable); } }
  }

void Read_CGameUILayer(CGameUILayer@ x, const string &in path, uint depth) {
    if (!selected[227] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(39, path, Limit); return; }
    objects++;
    if (x is null) { Section(39, path, Missing); return; }
    if (!x.IsVisible) return;
    Section(39, path);
    uint64 mark;
    if (selected[766]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(uint8(x.IsVisible ? 1 : 0)); }
    catch { Failure(mark, 1); } }
    if (selected[767]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(uint8(x.AnimInProgress ? 1 : 0)); }
    catch { Failure(mark, 2); } }
    if (selected[768]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(int(x.Type)); }
    catch { Failure(mark, 3); } }
    if (selected[769]) { mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(int(x.InAnimation)); }
    catch { Failure(mark, 4); } }
    if (selected[770]) { mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(int(x.OutAnimation)); }
    catch { Failure(mark, 5); } }
    if (selected[771]) { mark = body.GetPosition();
    try { body.Write(uint16(6)); body.Write(int(x.InOutAnimation)); }
    catch { Failure(mark, 6); } }
    if (selected[772]) { mark = body.GetPosition();
    try { body.Write(uint16(7)); Text(x.AttachId); }
    catch { Failure(mark, 7); } }
    if (selected[773]) { mark = body.GetPosition();
    try { body.Write(uint16(8)); body.Write(uint8(x.IsLocalPageScriptRunning ? 1 : 0)); }
    catch { Failure(mark, 8); } }
    if (selected[229]) { try {
      if ((setup || results)) {
      Read_CGameManialinkPage(x.LocalPage, path + ".LocalPage", depth+1);
    }
    } catch { Section(41, path + ".LocalPage", Unreadable); } }
  }

void Read_CGameManialinkPage(CGameManialinkPage@ x, const string &in path, uint depth) {
    if (!selected[229] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(41, path, Limit); return; }
    objects++;
    if (x is null) { Section(41, path, Missing); return; }
    bool pageVisible = false;
    try { auto sourceHandler = x.ScriptHandler;
      auto handler = cast<CGameManialinkScriptHandler>(sourceHandler);
      pageVisible = sourceHandler is null || (handler !is null && handler.PageIsVisible); }
    catch { pageVisible = false; }
    Section(41, path);
    uint64 mark;
    if (selected[774]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); Text(x.IdName); }
    catch { Failure(mark, 1); } }
    if (selected[775]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(uint8(x.LinksInhibited ? 1 : 0)); }
    catch { Failure(mark, 2); } }
    if (selected[212]) { try {
      if ((setup || results) && pageVisible) {
      Read_CGameManialinkFrame(x.MainFrame, path + ".MainFrame", depth+1);
    }
    } catch { Section(24, path + ".MainFrame", Unreadable); } }
    if (selected[231]) { try {
      {
    auto candidate = cast<CGameManialinkScriptHandler>(x.ScriptHandler);
    if (candidate !is null) Read_CGameManialinkScriptHandler(candidate, path + ".ScriptHandler", depth+1);
    else Section(43, path + ".ScriptHandler", x.ScriptHandler is null ? Missing : WrongClass);
  }
    } catch { Section(43, path + ".ScriptHandler", Unreadable); } }
    if (selected[233]) { try {
      if ((setup || results) && pageVisible) {
      {
    auto candidate = cast<CGameManialinkEntry>(x.FocusedControl);
    if (candidate !is null) Read_CGameManialinkEntry(candidate, path + ".FocusedControl", depth+1);
    else Section(45, path + ".FocusedControl", x.FocusedControl is null ? Missing : WrongClass);
  }
    }
    } catch { Section(45, path + ".FocusedControl", Unreadable); } }
  }

void Queue_CGameManialinkScriptHandler(CGameManialinkScriptHandler@ x, const string &in path, uint depth = 0) {
    if (!selected[205]) return;
    if (x is null) { Section(17, path + ".PendingEvents", Missing); return; }
    bool pageVisible = false;
    try { if (setup || results) pageVisible = x.PageIsVisible; }
    catch { pageVisible = false; }
    try {
      uint n = x.PendingEvents.Length;
      if (n == 0) Section(17, path + ".PendingEvents", Empty);
      uint stop = 512;
      if (n > stop) Section(17, path + ".PendingEvents", Limit);
      for (uint i = 0; i < n && i < stop && !Full(); i++) {
        if (objects >= MaxObjects) { Section(17, path + ".PendingEvents", Limit); break; }
        try {
          Read_CGameManialinkScriptEvent(x.PendingEvents[i], path + ".PendingEvents" + "[" + i + "]", depth+1, pageVisible);
        } catch { Section(17, path + ".PendingEvents" + "[" + i + "]", Unreadable); }
      }
    } catch { Section(17, path + ".PendingEvents", Unreadable); }
  }

void Read_CGameManialinkScriptHandler(CGameManialinkScriptHandler@ x, const string &in path, uint depth) {
    if (!selected[231] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(43, path, Limit); return; }
    objects++;
    if (x is null) { Section(43, path, Missing); return; }
    Section(43, path);
    uint64 mark;
    if (selected[776]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(uint8(x.PageIsVisible ? 1 : 0)); }
    catch { Failure(mark, 1); } }
    if (selected[777]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(uint(x.Now)); }
    catch { Failure(mark, 2); } }
    if (selected[778]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(uint(x.Period)); }
    catch { Failure(mark, 3); } }
    if (selected[779]) { mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(uint(x.CurrentTime)); }
    catch { Failure(mark, 4); } }
    if (selected[780]) { mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(uint8(x.EnableMenuNavigationInputs ? 1 : 0)); }
    catch { Failure(mark, 5); } }
    if (selected[781]) { mark = body.GetPosition();
    try { body.Write(uint16(6)); body.Write(uint8(x.IsMenuNavigationForeground ? 1 : 0)); }
    catch { Failure(mark, 6); } }
    if (selected[782]) { mark = body.GetPosition();
    try { body.Write(uint16(7)); body.Write(uint8(x.Dbg_WarnOnDroppedEvents ? 1 : 0)); }
    catch { Failure(mark, 7); } }
    Queue_CGameManialinkScriptHandler(x, path, depth);
    if (selected[229]) { try {
      if ((setup || results) && !path.EndsWith(".ScriptHandler") && x.PageIsVisible) {
      Read_CGameManialinkPage(x.Page, path + ".Page", depth+1);
    }
    } catch { Section(41, path + ".Page", Unreadable); } }
  }

void Read_CGameManialinkEntry(CGameManialinkEntry@ x, const string &in path, uint depth) {
    if (!selected[233] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(45, path, Limit); return; }
    objects++;
    if (x is null) { Section(45, path, Missing); return; }
    if ((!setup && !results) || !VisibleEntry(x)) return;
    Section(45, path);
    uint64 mark;
    if (selected[783]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); Text(x.ControlId); }
    catch { Failure(mark, 1); } }
    if (selected[784]) { mark = body.GetPosition();
    try { if ((ProbeNameId.Length > 0 && x.ControlId == ProbeNameId) || (results && Initials(x.Value))) { body.Write(uint16(2)); if (!Wide(x.Value)) { Failure(mark, 2, Unsupported); } } else Skip(2, Excluded); }
    catch { Failure(mark, 2); } }
    if (selected[785]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(int(x.TextFormat)); }
    catch { Failure(mark, 3); } }
    if (selected[786]) { mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(uint8(x.Visible ? 1 : 0)); }
    catch { Failure(mark, 4); } }
    if (selected[787]) { mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(uint8(x.IsFocused ? 1 : 0)); }
    catch { Failure(mark, 5); } }
    if (selected[788]) { mark = body.GetPosition();
    try { body.Write(uint16(6)); body.Write(int(x.MaxLine)); }
    catch { Failure(mark, 6); } }
    if (selected[789]) { mark = body.GetPosition();
    try { body.Write(uint16(7)); body.Write(int(x.MaxLength)); }
    catch { Failure(mark, 7); } }
    if (selected[790]) { mark = body.GetPosition();
    try { body.Write(uint16(8)); body.Write(int(x.GetValueType())); }
    catch { Failure(mark, 8); } }
    if (selected[235]) { try {
      if ((setup || results)) {
      {
    auto candidate = cast<CControlEntry>(x.Control);
    if (candidate !is null) Read_CControlEntry(candidate, path + ".Control", depth+1);
    else Section(47, path + ".Control", x.Control is null ? Missing : WrongClass);
  }
    }
    } catch { Section(47, path + ".Control", Unreadable); } }
  }

void Read_CControlEntry(CControlEntry@ x, const string &in path, uint depth) {
    if (!selected[235] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(47, path, Limit); return; }
    objects++;
    if (x is null) { Section(47, path, Missing); return; }
    if ((!setup && !results) || x.IsPassword || x.IsNewPassword || !x.IsVisible) return;
    Section(47, path);
    uint64 mark;
    if (selected[791]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); Text(x.IdName); }
    catch { Failure(mark, 1); } }
    if (selected[792]) { mark = body.GetPosition();
    try { if ((ProbeNameId.Length > 0 && x.IdName == ProbeNameId) || (results && Initials(x.String))) { body.Write(uint16(2)); if (!Wide(x.String)) { Failure(mark, 2, Unsupported); } } else Skip(2, Excluded); }
    catch { Failure(mark, 2); } }
    if (selected[793]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(int(x.Type)); }
    catch { Failure(mark, 3); } }
    if (selected[794]) { mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(uint(x.MaxLength)); }
    catch { Failure(mark, 4); } }
    if (selected[795]) { mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(int(x.MaxLine)); }
    catch { Failure(mark, 5); } }
    if (selected[796]) { mark = body.GetPosition();
    try { body.Write(uint16(6)); body.Write(int(x.TextMode)); }
    catch { Failure(mark, 6); } }
    if (selected[797]) { mark = body.GetPosition();
    try { body.Write(uint16(7)); body.Write(uint8(x.IsFocused ? 1 : 0)); }
    catch { Failure(mark, 7); } }
    if (selected[798]) { mark = body.GetPosition();
    try { body.Write(uint16(8)); body.Write(uint8(x.IsReadOnly ? 1 : 0)); }
    catch { Failure(mark, 8); } }
    if (selected[799]) { mark = body.GetPosition();
    try { body.Write(uint16(9)); body.Write(uint8(x.IsVisible ? 1 : 0)); }
    catch { Failure(mark, 9); } }
    if (selected[800]) { mark = body.GetPosition();
    try { body.Write(uint16(10)); body.Write(uint8(x.SetValueOnFocusLost ? 1 : 0)); }
    catch { Failure(mark, 10); } }
  }

void Read_CGameTeamProfile(CGameTeamProfile@ x, const string &in path, uint depth) {
    if (!selected[237] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(49, path, Limit); return; }
    objects++;
    if (x is null) { Section(49, path, Missing); return; }
    Section(49, path);
    uint64 mark;
    if (selected[801]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); if (!Wide(x.Name)) { Failure(mark, 1, Unsupported); } }
    catch { Failure(mark, 1); } }
    if (selected[802]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(float(x.ColorLinearHuePrimary)); }
    catch { Failure(mark, 2); } }
    if (selected[803]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); Vector(x.ColorPrimaryAsColor); }
    catch { Failure(mark, 3); } }
    if (selected[804]) { mark = body.GetPosition();
    try { body.Write(uint16(4)); Vector(x.ColorPrimary); }
    catch { Failure(mark, 4); } }
    if (selected[805]) { mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(float(x.ColorLinearHueSecondary)); }
    catch { Failure(mark, 5); } }
    if (selected[806]) { mark = body.GetPosition();
    try { body.Write(uint16(6)); Vector(x.ColorSecondaryAsColor); }
    catch { Failure(mark, 6); } }
    if (selected[807]) { mark = body.GetPosition();
    try { body.Write(uint16(7)); Vector(x.ColorSecondary); }
    catch { Failure(mark, 7); } }
    if (selected[808]) { mark = body.GetPosition();
    try { body.Write(uint16(8)); if (!Wide(x.ColorText)) { Failure(mark, 8, Unsupported); } }
    catch { Failure(mark, 8); } }
    if (selected[809]) { mark = body.GetPosition();
    try { body.Write(uint16(9)); if (!Wide(x.ColorizedName)) { Failure(mark, 9, Unsupported); } }
    catch { Failure(mark, 9); } }
    if (selected[810]) { mark = body.GetPosition();
    try { body.Write(uint16(10)); Vector(x.ColorUI); }
    catch { Failure(mark, 10); } }
  }

void Read_CTrackMania(CTrackMania@ x, const string &in path, uint depth) {
    if (!selected[239] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(51, path, Limit); return; }
    objects++;
    if (x is null) { Section(51, path, Missing); return; }
    Section(51, path);
    uint64 mark;
    if (selected[811]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(uint8(x.Operation_InProgress ? 1 : 0)); }
    catch { Failure(mark, 1); } }
    if (selected[812]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(int(x.VehicleCollectionId)); }
    catch { Failure(mark, 2); } }
    if (selected[813]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); if (!Wide(x.VehicleCollectionId_Text)) { Failure(mark, 3, Unsupported); } }
    catch { Failure(mark, 3); } }
    if (selected[814]) { mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(uint(x.TimeSinceInitMs)); }
    catch { Failure(mark, 4); } }
    if (selected[815]) { mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(uint8(x.DisableReplayRecording ? 1 : 0)); }
    catch { Failure(mark, 5); } }
    if (selected[241] || selected[258] || selected[353]) { try {
      if (!setup) {
      Read_CGamePlayground(x.CurrentPlayground, path + ".CurrentPlayground", depth+1);
{
    auto candidate = cast<CSmArenaClient>(x.CurrentPlayground);
    if (candidate !is null) Read_CSmArenaClient(candidate, path + ".CurrentPlayground", depth+1);
    else Section(70, path + ".CurrentPlayground", x.CurrentPlayground is null ? Missing : WrongClass);
  }
{
    auto candidate = cast<CGameCtnPlayground>(x.CurrentPlayground);
    if (candidate !is null) Read_CGameCtnPlayground(candidate, path + ".CurrentPlayground", depth+1);
    else Section(165, path + ".CurrentPlayground", x.CurrentPlayground is null ? Missing : WrongClass);
  }
    }
    } catch { Section(53, path + ".CurrentPlayground", Unreadable); } }
    if (selected[243]) { try {
      if (!setup) {
      {
    auto candidate = cast<CTrackManiaNetwork>(x.Network);
    if (candidate !is null) Read_CTrackManiaNetwork(candidate, path + ".Network", depth+1);
    else Section(55, path + ".Network", x.Network is null ? Missing : WrongClass);
  }
    }
    } catch { Section(55, path + ".Network", Unreadable); } }
    if (selected[245] || selected[256]) { try {
      if (!setup) {
      Read_CGamePlaygroundScript(x.PlaygroundScript, path + ".PlaygroundScript", depth+1);
{
    auto candidate = cast<CSmArenaRulesMode>(x.PlaygroundScript);
    if (candidate !is null) Read_CSmArenaRulesMode(candidate, path + ".PlaygroundScript", depth+1);
    else Section(68, path + ".PlaygroundScript", x.PlaygroundScript is null ? Missing : WrongClass);
  }
    }
    } catch { Section(57, path + ".PlaygroundScript", Unreadable); } }
    if (selected[215]) { try {
      if (!setup) {
      Read_CGamePlayerInfo(x.LocalPlayerInfo, path + ".LocalPlayerInfo", depth+1);
    }
    } catch { Section(27, path + ".LocalPlayerInfo", Unreadable); } }
    if (selected[221]) { try {
      if ((setup || results)) {
      uint n = x.ActiveMenus.Length;
      if (n == 0) Section(33, path + ".ActiveMenus", Empty);
      uint stop = 512;
      if (n > stop) Section(33, path + ".ActiveMenus", Limit);
      for (uint i = 0; i < n && i < stop && !Full(); i++) {
        if (objects >= MaxObjects) { Section(33, path + ".ActiveMenus", Limit); break; }
        try {
          Read_CGameMenu(x.ActiveMenus[i], path + ".ActiveMenus" + "[" + i + "]", depth+1);
        } catch { Section(33, path + ".ActiveMenus" + "[" + i + "]", Unreadable); }
      }
    }
    } catch { Section(33, path + ".ActiveMenus", Unreadable); } }
    if (selected[251]) { try {
      if (!setup) {
      uint n = x.MatchSettings.Length;
      if (n == 0) Section(63, path + ".MatchSettings", Empty);
      uint stop = 512;
      if (n > stop) Section(63, path + ".MatchSettings", Limit);
      for (uint i = 0; i < n && i < stop && !Full(); i++) {
        if (objects >= MaxObjects) { Section(63, path + ".MatchSettings", Limit); break; }
        try {
          if (x.MatchSettings[i] is null || !x.MatchSettings[i].Selected) continue;
          Read_CTrackManiaMatchSettings(x.MatchSettings[i], path + ".MatchSettings" + "[" + i + "]", depth+1);
        } catch { Section(63, path + ".MatchSettings" + "[" + i + "]", Unreadable); }
      }
    }
    } catch { Section(63, path + ".MatchSettings", Unreadable); } }
    if (selected[264]) { try {
      Read_NGameLoadProgress_SMgr(x.LoadProgress, path + ".LoadProgress", depth+1);
    } catch { Section(76, path + ".LoadProgress", Unreadable); } }
    if (selected[282]) { try {
      if (!setup) {
      Read_ISceneVis(x.GameScene, path + ".GameScene", depth+1);
    }
    } catch { Section(94, path + ".GameScene", Unreadable); } }
    if (selected[304]) { try {
      if (!setup) {
      Read_CGameCtnChallenge(x.RootMap, path + ".RootMap", depth+1);
    }
    } catch { Section(116, path + ".RootMap", Unreadable); } }
    if (selected[310]) { try {
      if (!setup && mapActive && !setup) {
      Read_CGameCtnCampaign(x.CurrentCampaign, path + ".CurrentCampaign", depth+1);
    }
    } catch { Section(122, path + ".CurrentCampaign", Unreadable); } }
    if (selected[218]) { try {
      Read_CGameCtnMenusManiaPlanet(x.MenuManager, path + ".MenuManager", depth+1);
    } catch { Section(30, path + ".MenuManager", Unreadable); } }
  }

void Read_CGamePlayground(CGamePlayground@ x, const string &in path, uint depth) {
    if (!selected[241] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(53, path, Limit); return; }
    objects++;
    if (x is null) { Section(53, path, Missing); return; }
    Section(53, path);
    uint64 mark;
    if (selected[816]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(uint(x.Id.Value)); }
    catch { Failure(mark, 1); } }
    if (selected[817]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); Text(x.IdName); }
    catch { Failure(mark, 2); } }
    if (selected[818]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(uint8(x.GameTerminals_IsBlackOut ? 1 : 0)); }
    catch { Failure(mark, 3); } }
    if (selected[819]) { mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(uint8(x.GameTerminals_BlackOut_Auto2dVr ? 1 : 0)); }
    catch { Failure(mark, 4); } }
    if (selected[193] || selected[351]) { try {
      uint n = x.Players.Length;
      if (n == 0) Section(5, path + ".Players", Empty);
      uint stop = 512;
      if (n > stop) Section(5, path + ".Players", Limit);
      for (uint i = 0; i < n && i < stop && !Full(); i++) {
        if (objects >= MaxObjects) { Section(5, path + ".Players", Limit); break; }
        try {
          {
    auto candidate = cast<CSmPlayer>(x.Players[i]);
    if (candidate !is null) Read_CSmPlayer(candidate, path + ".Players" + "[" + i + "]", depth+1);
    else Section(5, path + ".Players" + "[" + i + "]", x.Players[i] is null ? Missing : WrongClass);
  }
Read_CGamePlayer(x.Players[i], path + ".Players" + "[" + i + "]", depth+1);
        } catch { Section(5, path + ".Players" + "[" + i + "]", Unreadable); }
      }
    } catch { Section(5, path + ".Players", Unreadable); } }
    if (selected[267]) { try {
      uint n = x.GameTerminals.Length;
      if (n == 0) Section(79, path + ".GameTerminals", Empty);
      uint stop = 512;
      if (n > stop) Section(79, path + ".GameTerminals", Limit);
      for (uint i = 0; i < n && i < stop && !Full(); i++) {
        if (objects >= MaxObjects) { Section(79, path + ".GameTerminals", Limit); break; }
        try {
          Read_CGameTerminal(x.GameTerminals[i], path + ".GameTerminals" + "[" + i + "]", depth+1);
        } catch { Section(79, path + ".GameTerminals" + "[" + i + "]", Unreadable); }
      }
    } catch { Section(79, path + ".GameTerminals", Unreadable); } }
    if (selected[261]) { try {
      Read_CGameAnalyzer(x.Analyzer, path + ".Analyzer", depth+1);
    } catch { Section(73, path + ".Analyzer", Unreadable); } }
    if (selected[276]) { try {
      uint n = x.UIConfigs.Length;
      if (n == 0) Section(88, path + ".UIConfigs", Empty);
      uint stop = 512;
      if (n > stop) Section(88, path + ".UIConfigs", Limit);
      for (uint i = 0; i < n && i < stop && !Full(); i++) {
        if (objects >= MaxObjects) { Section(88, path + ".UIConfigs", Limit); break; }
        try {
          Read_CGamePlaygroundUIConfig(x.UIConfigs[i], path + ".UIConfigs" + "[" + i + "]", depth+1);
        } catch { Section(88, path + ".UIConfigs" + "[" + i + "]", Unreadable); }
      }
    } catch { Section(88, path + ".UIConfigs", Unreadable); } }
    if (selected[301]) { try {
      Read_CGameCtnReplayRecord(x.ReplayRecord, path + ".ReplayRecord", depth+1);
    } catch { Section(113, path + ".ReplayRecord", Unreadable); } }
    if (selected[301]) { try {
      Read_CGameCtnReplayRecord(x.PrevReplayRecord, path + ".PrevReplayRecord", depth+1);
    } catch { Section(113, path + ".PrevReplayRecord", Unreadable); } }
    if (selected[355]) { try {
      Read_CGamePlaygroundInterface(x.Interface, path + ".Interface", depth+1);
    } catch { Section(167, path + ".Interface", Unreadable); } }
  }

void Read_CTrackManiaNetwork(CTrackManiaNetwork@ x, const string &in path, uint depth) {
    if (!selected[243] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(55, path, Limit); return; }
    objects++;
    if (x is null) { Section(55, path, Missing); return; }
    Section(55, path);
    uint64 mark;
    if (selected[820]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(uint(x.NextChallengeIndex)); }
    catch { Failure(mark, 1); } }
    if (selected[821]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(uint8(x.Spectator ? 1 : 0)); }
    catch { Failure(mark, 2); } }
    if (selected[822]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(uint8(x.IsMultiInternet ? 1 : 0)); }
    catch { Failure(mark, 3); } }
    if (selected[823]) { mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(uint8(x.IsEnabled ? 1 : 0)); }
    catch { Failure(mark, 4); } }
    if (selected[824]) { mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(uint8(x.IsServer ? 1 : 0)); }
    catch { Failure(mark, 5); } }
    if (selected[825]) { mark = body.GetPosition();
    try { body.Write(uint16(6)); body.Write(int(x.LatestGamePing)); }
    catch { Failure(mark, 6); } }
    if (selected[826]) { mark = body.GetPosition();
    try { body.Write(uint16(7)); body.Write(int(x.LatestHumanPing)); }
    catch { Failure(mark, 7); } }
    if (selected[827]) { mark = body.GetPosition();
    try { body.Write(uint16(8)); body.Write(float(x.LatestEpsilon)); }
    catch { Failure(mark, 8); } }
    if (selected[828]) { mark = body.GetPosition();
    try { body.Write(uint16(9)); body.Write(float(x.SmoothedEpsilon)); }
    catch { Failure(mark, 9); } }
    if (selected[829]) { mark = body.GetPosition();
    try { body.Write(uint16(10)); body.Write(float(x.PacketLossRate)); }
    catch { Failure(mark, 10); } }
    if (selected[830]) { mark = body.GetPosition();
    try { body.Write(uint16(11)); body.Write(uint(x.SpectatorTimeshift)); }
    catch { Failure(mark, 11); } }
    if (selected[249]) { try {
      Read_CGamePlaygroundClientScriptAPI(x.PlaygroundClientScriptAPI, path + ".PlaygroundClientScriptAPI", depth+1);
    } catch { Section(61, path + ".PlaygroundClientScriptAPI", Unreadable); } }
    if (selected[253]) { try {
      {
    auto candidate = cast<CTrackManiaNetworkServerInfo>(x.ServerInfo);
    if (candidate !is null) Read_CTrackManiaNetworkServerInfo(candidate, path + ".ServerInfo", depth+1);
    else Section(65, path + ".ServerInfo", x.ServerInfo is null ? Missing : WrongClass);
  }
    } catch { Section(65, path + ".ServerInfo", Unreadable); } }
    if (selected[259]) { try {
      Read_CGameServerPlugin(x.ServerPlugin, path + ".ServerPlugin", depth+1);
    } catch { Section(71, path + ".ServerPlugin", Unreadable); } }
    if (selected[270]) { try {
      Read_CGameScriptHandlerPlaygroundInterface(x.PlaygroundInterfaceScriptHandler, path + ".PlaygroundInterfaceScriptHandler", depth+1);
    } catch { Section(82, path + ".PlaygroundInterfaceScriptHandler", Unreadable); } }
    if (selected[272]) { try {
      Read_CGameManiaAppPlayground(x.ClientManiaAppPlayground, path + ".ClientManiaAppPlayground", depth+1);
    } catch { Section(84, path + ".ClientManiaAppPlayground", Unreadable); } }
    if (selected[274]) { try {
      Read_CGamePlaygroundUIConfigMgrScript(x.UIConfigMgr_Rules, path + ".UIConfigMgr_Rules", depth+1);
    } catch { Section(86, path + ".UIConfigMgr_Rules", Unreadable); } }
    if (selected[274]) { try {
      Read_CGamePlaygroundUIConfigMgrScript(x.UIConfigMgr_ServerPlugin, path + ".UIConfigMgr_ServerPlugin", depth+1);
    } catch { Section(86, path + ".UIConfigMgr_ServerPlugin", Unreadable); } }
  }

void Read_CGamePlaygroundScript(CGamePlaygroundScript@ x, const string &in path, uint depth) {
    if (!selected[245] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(57, path, Limit); return; }
    objects++;
    if (x is null) { Section(57, path, Missing); return; }
    Section(57, path);
    uint64 mark;
    if (selected[831]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(uint(x.Id.Value)); }
    catch { Failure(mark, 1); } }
    if (selected[832]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); Text(x.IdName); }
    catch { Failure(mark, 2); } }
    if (selected[833]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); if (!Wide(x.ModeStatusMessage)) { Failure(mark, 3, Unsupported); } }
    catch { Failure(mark, 3); } }
    if (selected[834]) { mark = body.GetPosition();
    try { body.Write(uint16(4)); if (!Wide(x.ServerModeName)) { Failure(mark, 4, Unsupported); } }
    catch { Failure(mark, 4); } }
    if (selected[835]) { mark = body.GetPosition();
    try { body.Write(uint16(5)); if (!Wide(x.MapName)) { Failure(mark, 5, Unsupported); } }
    catch { Failure(mark, 5); } }
    if (selected[836]) { mark = body.GetPosition();
    try { body.Write(uint16(6)); if (!Wide(x.MapPlayerModelName)) { Failure(mark, 6, Unsupported); } }
    catch { Failure(mark, 6); } }
    if (selected[837]) { mark = body.GetPosition();
    try { body.Write(uint16(7)); body.Write(uint(x.Now)); }
    catch { Failure(mark, 7); } }
    if (selected[838]) { mark = body.GetPosition();
    try { body.Write(uint16(8)); body.Write(uint(x.Period)); }
    catch { Failure(mark, 8); } }
    if (selected[839]) { mark = body.GetPosition();
    try { body.Write(uint16(9)); body.Write(uint8(x.MatchEndRequested ? 1 : 0)); }
    catch { Failure(mark, 9); } }
    if (selected[840]) { mark = body.GetPosition();
    try { body.Write(uint16(10)); body.Write(uint8(x.ServerShutdownRequested ? 1 : 0)); }
    catch { Failure(mark, 10); } }
    if (selected[841]) { mark = body.GetPosition();
    try { body.Write(uint16(11)); body.Write(uint8(x.MapLoaded ? 1 : 0)); }
    catch { Failure(mark, 11); } }
    if (selected[842]) { mark = body.GetPosition();
    try { body.Write(uint16(12)); body.Write(uint(x.NextMapIndex)); }
    catch { Failure(mark, 12); } }
    if (selected[843]) { mark = body.GetPosition();
    try { body.Write(uint16(13)); body.Write(uint8(x.Solo_NewRecordSequenceInProgress ? 1 : 0)); }
    catch { Failure(mark, 13); } }
    if (selected[844]) { mark = body.GetPosition();
    try { body.Write(uint16(14)); body.Write(uint(x.Users_EdNbFakeUsers)); }
    catch { Failure(mark, 14); } }
    if (selected[845]) { mark = body.GetPosition();
    try { body.Write(uint16(15)); body.Write(uint8(x.UseMinimap ? 1 : 0)); }
    catch { Failure(mark, 15); } }
    if (selected[846]) { mark = body.GetPosition();
    try { body.Write(uint16(16)); body.Write(uint8(x.Replay_AutoStart ? 1 : 0)); }
    catch { Failure(mark, 16); } }
    if (selected[847]) { mark = body.GetPosition();
    try { body.Write(uint16(17)); body.Write(uint8(x.EnableGhostRecording ? 1 : 0)); }
    catch { Failure(mark, 17); } }
    if (selected[848]) { mark = body.GetPosition();
    try { body.Write(uint16(18)); body.Write(uint8(x.HasPodium ? 1 : 0)); }
    catch { Failure(mark, 18); } }
    if (selected[849]) { mark = body.GetPosition();
    try { body.Write(uint16(19)); body.Write(uint(x.UiUpdatePeriod)); }
    catch { Failure(mark, 19); } }
    if (selected[215]) { try {
      uint n = x.Users.Length;
      if (n == 0) Section(27, path + ".Users", Empty);
      uint stop = 512;
      if (n > stop) Section(27, path + ".Users", Limit);
      for (uint i = 0; i < n && i < stop && !Full(); i++) {
        if (objects >= MaxObjects) { Section(27, path + ".Users", Limit); break; }
        try {
          Read_CGamePlayerInfo(x.Users[i], path + ".Users" + "[" + i + "]", depth+1);
        } catch { Section(27, path + ".Users" + "[" + i + "]", Unreadable); }
      }
    } catch { Section(27, path + ".Users", Unreadable); } }
    if (selected[237]) { try {
      uint n = x.Teams.Length;
      if (n == 0) Section(49, path + ".Teams", Empty);
      uint stop = 512;
      if (n > stop) Section(49, path + ".Teams", Limit);
      for (uint i = 0; i < n && i < stop && !Full(); i++) {
        if (objects >= MaxObjects) { Section(49, path + ".Teams", Limit); break; }
        try {
          Read_CGameTeamProfile(x.Teams[i], path + ".Teams" + "[" + i + "]", depth+1);
        } catch { Section(49, path + ".Teams" + "[" + i + "]", Unreadable); }
      }
    } catch { Section(49, path + ".Teams", Unreadable); } }
    if (selected[247]) { try {
      if (mapActive && mapOffset == 0) {
      Read_CPlugFileTextScript(x.Script, path + ".Script", depth+1);
    }
    } catch { Section(59, path + ".Script", Unreadable); } }
    if (selected[274]) { try {
      Read_CGamePlaygroundUIConfigMgrScript(x.UIManager, path + ".UIManager", depth+1);
    } catch { Section(86, path + ".UIManager", Unreadable); } }
    if (selected[297]) { try {
      uint n = x.Ghosts.Length;
      if (n == 0) Section(109, path + ".Ghosts", Empty);
      uint stop = 512;
      if (n > stop) Section(109, path + ".Ghosts", Limit);
      for (uint i = 0; i < n && i < stop && !Full(); i++) {
        if (objects >= MaxObjects) { Section(109, path + ".Ghosts", Limit); break; }
        try {
          Read_CGameGhostScript(x.Ghosts[i], path + ".Ghosts" + "[" + i + "]", depth+1);
        } catch { Section(109, path + ".Ghosts" + "[" + i + "]", Unreadable); }
      }
    } catch { Section(109, path + ".Ghosts", Unreadable); } }
    if (selected[376]) { try {
      if (x.MapLoaded && !authorQueried) {
      Read_CGameDataFileManagerScript(x.DataFileMgr, path + ".DataFileMgr", depth+1);
    }
    } catch { Section(188, path + ".DataFileMgr", Unreadable); } }
    if (selected[304]) { try {
      Read_CGameCtnChallenge(x.Map, path + ".Map", depth+1);
    } catch { Section(116, path + ".Map", Unreadable); } }
    if (selected[306]) { try {
      if (mapActive && !setup) {
      uint n = x.MapList.Length;
      if (n == 0) Section(118, path + ".MapList", Empty);
      uint stop = mapOffset + MapChunk;
      if (n > stop) moreMap = true;
      for (uint i = mapOffset; i < n && i < stop && !Full(); i++) {
        if (objects >= MaxObjects) { Section(118, path + ".MapList", Limit); break; }
        try {
          Read_CGameCtnChallengeInfo(x.MapList[i], path + ".MapList" + "[" + i + "]", depth+1);
        } catch { Section(118, path + ".MapList" + "[" + i + "]", Unreadable); }
      }
    }
    } catch { Section(118, path + ".MapList", Unreadable); } }
  }

void Read_CPlugFileTextScript(CPlugFileTextScript@ x, const string &in path, uint depth) {
    if (!selected[247] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(59, path, Limit); return; }
    objects++;
    if (x is null) { Section(59, path, Missing); return; }
    Section(59, path);
    uint64 mark;
    if (selected[850]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(uint(x.Id.Value)); }
    catch { Failure(mark, 1); } }
    if (selected[851]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); Text(x.IdName); }
    catch { Failure(mark, 2); } }
  }

void Read_CGamePlaygroundClientScriptAPI(CGamePlaygroundClientScriptAPI@ x, const string &in path, uint depth) {
    if (!selected[249] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(61, path, Limit); return; }
    objects++;
    if (x is null) { Section(61, path, Missing); return; }
    Section(61, path);
    uint64 mark;
    if (selected[852]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(int(x.GameTime)); }
    catch { Failure(mark, 1); } }
    if (selected[853]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(uint8(x.IsSpectator ? 1 : 0)); }
    catch { Failure(mark, 2); } }
    if (selected[854]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(uint8(x.IsSpectatorClient ? 1 : 0)); }
    catch { Failure(mark, 3); } }
    if (selected[855]) { mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(uint8(x.UseClans ? 1 : 0)); }
    catch { Failure(mark, 4); } }
    if (selected[856]) { mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(uint8(x.UseForcedClans ? 1 : 0)); }
    catch { Failure(mark, 5); } }
    if (selected[857]) { mark = body.GetPosition();
    try { body.Write(uint16(6)); body.Write(uint8(x.IsLoadingScreen ? 1 : 0)); }
    catch { Failure(mark, 6); } }
    if (selected[858]) { mark = body.GetPosition();
    try { body.Write(uint16(7)); body.Write(uint(x.SettingsPlayerModelId.Value)); }
    catch { Failure(mark, 7); } }
    if (selected[859]) { mark = body.GetPosition();
    try { body.Write(uint16(8)); body.Write(uint8(x.HasPodium ? 1 : 0)); }
    catch { Failure(mark, 8); } }
    if (selected[860]) { mark = body.GetPosition();
    try { body.Write(uint16(9)); body.Write(uint8(x.IsServerOrSolo ? 1 : 0)); }
    catch { Failure(mark, 9); } }
    if (selected[861]) { mark = body.GetPosition();
    try { body.Write(uint16(10)); body.Write(uint8(x.IsInGameMenuDisplayed ? 1 : 0)); }
    catch { Failure(mark, 10); } }
    if (selected[862]) { mark = body.GetPosition();
    try { body.Write(uint16(11)); body.Write(uint8(x.MapList_IsInProgress ? 1 : 0)); }
    catch { Failure(mark, 11); } }
    if (selected[863]) { mark = body.GetPosition();
    try { body.Write(uint16(12)); body.Write(uint8(x.Request_IsInProgress ? 1 : 0)); }
    catch { Failure(mark, 12); } }
    if (selected[864]) { mark = body.GetPosition();
    try { body.Write(uint16(13)); body.Write(uint8(x.Request_Success ? 1 : 0)); }
    catch { Failure(mark, 13); } }
    if (selected[865]) { mark = body.GetPosition();
    try { if (!setup) { body.Write(uint16(14)); uint count = x.MapList_Names.Length;
      if (count > MaxItems) { Failure(mark, 14, Limit); }
      else {
        body.Write(count);
        for (uint j = 0; j < count && !Full(); j++) {
          if (!Wide(x.MapList_Names[j])) { Failure(mark, 14, Unsupported); break; }
        }
      } } else Skip(14, Excluded); }
    catch { Failure(mark, 14); } }
    if (selected[866]) { mark = body.GetPosition();
    try { if (!setup) { body.Write(uint16(15)); uint count = x.MapList_MapUids.Length;
      if (count > MaxItems) { Failure(mark, 15, Limit); }
      else {
        body.Write(count);
        for (uint j = 0; j < count && !Full(); j++) {
          Text(x.MapList_MapUids[j]);
        }
      } } else Skip(15, Excluded); }
    catch { Failure(mark, 15); } }
    if (selected[867]) { mark = body.GetPosition();
    try { body.Write(uint16(16)); body.Write(int(x.GetSpectatorCameraType())); }
    catch { Failure(mark, 16); } }
    if (selected[868]) { mark = body.GetPosition();
    try { body.Write(uint16(17)); body.Write(int(x.GetSpectatorTargetType())); }
    catch { Failure(mark, 17); } }
    if (selected[215]) { try {
      Read_CGamePlayerInfo(x.LocalUser, path + ".LocalUser", depth+1);
    } catch { Section(27, path + ".LocalUser", Unreadable); } }
    if (selected[237]) { try {
      uint n = x.Teams.Length;
      if (n == 0) Section(49, path + ".Teams", Empty);
      uint stop = 512;
      if (n > stop) Section(49, path + ".Teams", Limit);
      for (uint i = 0; i < n && i < stop && !Full(); i++) {
        if (objects >= MaxObjects) { Section(49, path + ".Teams", Limit); break; }
        try {
          Read_CGameTeamProfile(x.Teams[i], path + ".Teams" + "[" + i + "]", depth+1);
        } catch { Section(49, path + ".Teams" + "[" + i + "]", Unreadable); }
      }
    } catch { Section(49, path + ".Teams", Unreadable); } }
    if (selected[276]) { try {
      Read_CGamePlaygroundUIConfig(x.UI, path + ".UI", depth+1);
    } catch { Section(88, path + ".UI", Unreadable); } }
    if (selected[304]) { try {
      Read_CGameCtnChallenge(x.Map, path + ".Map", depth+1);
    } catch { Section(116, path + ".Map", Unreadable); } }
  }

void Read_CTrackManiaMatchSettings(CTrackManiaMatchSettings@ x, const string &in path, uint depth) {
    if (!selected[251] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(63, path, Limit); return; }
    objects++;
    if (x is null) { Section(63, path, Missing); return; }
    Section(63, path);
    uint64 mark;
    if (selected[869]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(uint8(x.IsSolo ? 1 : 0)); }
    catch { Failure(mark, 1); } }
    if (selected[870]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(uint8(x.IsHotSeat ? 1 : 0)); }
    catch { Failure(mark, 2); } }
    if (selected[871]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(uint8(x.IsLan ? 1 : 0)); }
    catch { Failure(mark, 3); } }
    if (selected[872]) { mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(uint8(x.IsInternet ? 1 : 0)); }
    catch { Failure(mark, 4); } }
    if (selected[873]) { mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(uint8(x.Selected ? 1 : 0)); }
    catch { Failure(mark, 5); } }
    if (selected[874]) { mark = body.GetPosition();
    try { body.Write(uint16(6)); body.Write(uint(x.SortIndex)); }
    catch { Failure(mark, 6); } }
    if (selected[875]) { mark = body.GetPosition();
    try { body.Write(uint16(7)); body.Write(uint8(x.RandomMapOrder ? 1 : 0)); }
    catch { Failure(mark, 7); } }
    if (selected[876]) { mark = body.GetPosition();
    try { body.Write(uint16(8)); body.Write(uint(x.NbChallenges)); }
    catch { Failure(mark, 8); } }
    if (selected[877]) { mark = body.GetPosition();
    try { body.Write(uint16(9)); body.Write(int(x.Network_GameMode)); }
    catch { Failure(mark, 9); } }
    if (selected[878]) { mark = body.GetPosition();
    try { body.Write(uint16(10)); body.Write(int(x.HotSeat_GameMode)); }
    catch { Failure(mark, 10); } }
    if (selected[879]) { mark = body.GetPosition();
    try { body.Write(uint16(11)); body.Write(uint(x.HotSeat_TimeLimit)); }
    catch { Failure(mark, 11); } }
    if (selected[880]) { mark = body.GetPosition();
    try { body.Write(uint16(12)); body.Write(uint(x.HotSeat_Rounds)); }
    catch { Failure(mark, 12); } }
  }

void Read_CTrackManiaNetworkServerInfo(CTrackManiaNetworkServerInfo@ x, const string &in path, uint depth) {
    if (!selected[253] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(65, path, Limit); return; }
    objects++;
    if (x is null) { Section(65, path, Missing); return; }
    Section(65, path);
    uint64 mark;
    if (selected[881]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(int(x.CurGameMode)); }
    catch { Failure(mark, 1); } }
    if (selected[882]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(int(x.CurGameMode_Script)); }
    catch { Failure(mark, 2); } }
    if (selected[883]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); if (!Wide(x.CurGameModeStr)) { Failure(mark, 3, Unsupported); } }
    catch { Failure(mark, 3); } }
    if (selected[884]) { mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(uint(x.CurRoundPointsLimit)); }
    catch { Failure(mark, 4); } }
    if (selected[885]) { mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(uint(x.CurRoundForcedLaps)); }
    catch { Failure(mark, 5); } }
    if (selected[886]) { mark = body.GetPosition();
    try { body.Write(uint16(6)); body.Write(uint8(x.CurRoundUseNewRules ? 1 : 0)); }
    catch { Failure(mark, 6); } }
    if (selected[887]) { mark = body.GetPosition();
    try { body.Write(uint16(7)); body.Write(uint(x.CurRoundPointsLimitNewRules)); }
    catch { Failure(mark, 7); } }
    if (selected[888]) { mark = body.GetPosition();
    try { body.Write(uint16(8)); body.Write(uint(x.CurTeamPointsLimit)); }
    catch { Failure(mark, 8); } }
    if (selected[889]) { mark = body.GetPosition();
    try { body.Write(uint16(9)); body.Write(uint(x.CurTeamMaxPoints)); }
    catch { Failure(mark, 9); } }
    if (selected[890]) { mark = body.GetPosition();
    try { body.Write(uint16(10)); body.Write(uint8(x.CurTeamUseNewRules ? 1 : 0)); }
    catch { Failure(mark, 10); } }
    if (selected[891]) { mark = body.GetPosition();
    try { body.Write(uint16(11)); body.Write(uint(x.CurTeamPointsLimitNewRules)); }
    catch { Failure(mark, 11); } }
    if (selected[892]) { mark = body.GetPosition();
    try { body.Write(uint16(12)); body.Write(uint(x.CurTimeAttackLimit)); }
    catch { Failure(mark, 12); } }
    if (selected[893]) { mark = body.GetPosition();
    try { body.Write(uint16(13)); body.Write(uint(x.CurTimeAttackSynchStartPeriod)); }
    catch { Failure(mark, 13); } }
    if (selected[894]) { mark = body.GetPosition();
    try { body.Write(uint16(14)); body.Write(uint(x.CurLapsNbLaps)); }
    catch { Failure(mark, 14); } }
    if (selected[895]) { mark = body.GetPosition();
    try { body.Write(uint16(15)); body.Write(uint(x.CurLapsTimeLimit)); }
    catch { Failure(mark, 15); } }
    if (selected[896]) { mark = body.GetPosition();
    try { body.Write(uint16(16)); body.Write(uint(x.CurEswcCupPointsLimit)); }
    catch { Failure(mark, 16); } }
    if (selected[897]) { mark = body.GetPosition();
    try { body.Write(uint16(17)); body.Write(uint(x.CurEswcCupRoundsPerChallenge)); }
    catch { Failure(mark, 17); } }
    if (selected[898]) { mark = body.GetPosition();
    try { body.Write(uint16(18)); body.Write(uint(x.CurEswcCupNbWinners)); }
    catch { Failure(mark, 18); } }
    if (selected[899]) { mark = body.GetPosition();
    try { body.Write(uint16(19)); body.Write(uint(x.CurEswcCupWarmUpDuration)); }
    catch { Failure(mark, 19); } }
    if (selected[900]) { mark = body.GetPosition();
    try { body.Write(uint16(20)); body.Write(uint(x.CurFinishTimeout)); }
    catch { Failure(mark, 20); } }
    if (selected[901]) { mark = body.GetPosition();
    try { body.Write(uint16(21)); body.Write(uint(x.CurAllWarmUpDuration)); }
    catch { Failure(mark, 21); } }
    if (selected[902]) { mark = body.GetPosition();
    try { body.Write(uint16(22)); body.Write(uint8(x.CurDisableRespawn ? 1 : 0)); }
    catch { Failure(mark, 22); } }
    if (selected[903]) { mark = body.GetPosition();
    try { body.Write(uint16(23)); body.Write(uint(x.CurForceMaxOpponents)); }
    catch { Failure(mark, 23); } }
    if (selected[904]) { mark = body.GetPosition();
    try { body.Write(uint16(24)); if (!Wide(x.CurScriptRelName)) { Failure(mark, 24, Unsupported); } }
    catch { Failure(mark, 24); } }
    if (selected[905]) { mark = body.GetPosition();
    try { body.Write(uint16(25)); body.Write(int(x.NextGameMode)); }
    catch { Failure(mark, 25); } }
    if (selected[906]) { mark = body.GetPosition();
    try { body.Write(uint16(26)); body.Write(int(x.NextGameMode_Script)); }
    catch { Failure(mark, 26); } }
    if (selected[907]) { mark = body.GetPosition();
    try { body.Write(uint16(27)); body.Write(uint(x.NextRoundPointsLimit)); }
    catch { Failure(mark, 27); } }
    if (selected[908]) { mark = body.GetPosition();
    try { body.Write(uint16(28)); body.Write(uint(x.NextRoundForcedLaps)); }
    catch { Failure(mark, 28); } }
    if (selected[909]) { mark = body.GetPosition();
    try { body.Write(uint16(29)); body.Write(uint8(x.NextRoundUseNewRules ? 1 : 0)); }
    catch { Failure(mark, 29); } }
    if (selected[910]) { mark = body.GetPosition();
    try { body.Write(uint16(30)); body.Write(uint(x.NextRoundPointsLimitNewRules)); }
    catch { Failure(mark, 30); } }
    if (selected[911]) { mark = body.GetPosition();
    try { body.Write(uint16(31)); body.Write(uint(x.NextTeamPointsLimit)); }
    catch { Failure(mark, 31); } }
    if (selected[912]) { mark = body.GetPosition();
    try { body.Write(uint16(32)); body.Write(uint(x.NextTeamMaxPoints)); }
    catch { Failure(mark, 32); } }
    if (selected[913]) { mark = body.GetPosition();
    try { body.Write(uint16(33)); body.Write(uint8(x.NextTeamUseNewRules ? 1 : 0)); }
    catch { Failure(mark, 33); } }
    if (selected[914]) { mark = body.GetPosition();
    try { body.Write(uint16(34)); body.Write(uint(x.NextTeamPointsLimitNewRules)); }
    catch { Failure(mark, 34); } }
    if (selected[915]) { mark = body.GetPosition();
    try { body.Write(uint16(35)); body.Write(uint(x.NextTimeAttackLimit)); }
    catch { Failure(mark, 35); } }
    if (selected[916]) { mark = body.GetPosition();
    try { body.Write(uint16(36)); body.Write(uint(x.NextTimeAttackSynchStartPeriod)); }
    catch { Failure(mark, 36); } }
    if (selected[917]) { mark = body.GetPosition();
    try { body.Write(uint16(37)); body.Write(uint(x.NextLapsNbLaps)); }
    catch { Failure(mark, 37); } }
    if (selected[918]) { mark = body.GetPosition();
    try { body.Write(uint16(38)); body.Write(uint(x.NextLapsTimeLimit)); }
    catch { Failure(mark, 38); } }
    if (selected[919]) { mark = body.GetPosition();
    try { body.Write(uint16(39)); body.Write(uint(x.NextEswcCupPointsLimit)); }
    catch { Failure(mark, 39); } }
    if (selected[920]) { mark = body.GetPosition();
    try { body.Write(uint16(40)); body.Write(uint(x.NextEswcCupRoundsPerChallenge)); }
    catch { Failure(mark, 40); } }
    if (selected[921]) { mark = body.GetPosition();
    try { body.Write(uint16(41)); body.Write(uint(x.NextEswcCupNbWinners)); }
    catch { Failure(mark, 41); } }
    if (selected[922]) { mark = body.GetPosition();
    try { body.Write(uint16(42)); body.Write(uint(x.NextEswcCupWarmUpDuration)); }
    catch { Failure(mark, 42); } }
    if (selected[923]) { mark = body.GetPosition();
    try { body.Write(uint16(43)); body.Write(uint(x.NextFinishTimeout)); }
    catch { Failure(mark, 43); } }
    if (selected[924]) { mark = body.GetPosition();
    try { body.Write(uint16(44)); body.Write(uint(x.NextAllWarmUpDuration)); }
    catch { Failure(mark, 44); } }
    if (selected[925]) { mark = body.GetPosition();
    try { body.Write(uint16(45)); body.Write(uint8(x.NextDisableRespawn ? 1 : 0)); }
    catch { Failure(mark, 45); } }
    if (selected[926]) { mark = body.GetPosition();
    try { body.Write(uint16(46)); body.Write(uint(x.NextForceMaxOpponents)); }
    catch { Failure(mark, 46); } }
    if (selected[927]) { mark = body.GetPosition();
    try { body.Write(uint16(47)); if (!Wide(x.NextScriptRelName)) { Failure(mark, 47, Unsupported); } }
    catch { Failure(mark, 47); } }
    if (selected[928]) { mark = body.GetPosition();
    try { body.Write(uint16(48)); body.Write(uint(x.PlayerCount)); }
    catch { Failure(mark, 48); } }
    if (selected[929]) { mark = body.GetPosition();
    try { body.Write(uint16(49)); body.Write(uint(x.MaxPlayerCount)); }
    catch { Failure(mark, 49); } }
    if (selected[930]) { mark = body.GetPosition();
    try { body.Write(uint16(50)); body.Write(uint(x.SpectatorCount)); }
    catch { Failure(mark, 50); } }
    if (selected[931]) { mark = body.GetPosition();
    try { body.Write(uint16(51)); body.Write(uint(x.MaxSpectatorCount)); }
    catch { Failure(mark, 51); } }
    if (selected[932]) { mark = body.GetPosition();
    try { body.Write(uint16(52)); if (!Wide(x.ModeName)) { Failure(mark, 52, Unsupported); } }
    catch { Failure(mark, 52); } }
    if (selected[933]) { mark = body.GetPosition();
    try { body.Write(uint16(53)); body.Write(uint(x.NbChallenges)); }
    catch { Failure(mark, 53); } }
    if (selected[934]) { mark = body.GetPosition();
    try { body.Write(uint16(54)); body.Write(uint8(x.IsWarmUp ? 1 : 0)); }
    catch { Failure(mark, 54); } }
    if (selected[935]) { mark = body.GetPosition();
    try { body.Write(uint16(55)); body.Write(uint(x.PlaygroundRoundNum)); }
    catch { Failure(mark, 55); } }
    if (selected[936]) { mark = body.GetPosition();
    try { body.Write(uint16(56)); body.Write(uint(x.PlaygroundRoundNumToPlay)); }
    catch { Failure(mark, 56); } }
    if (selected[937]) { mark = body.GetPosition();
    try { body.Write(uint16(57)); Text(x.GameStateName); }
    catch { Failure(mark, 57); } }
    if (selected[938]) { mark = body.GetPosition();
    try { body.Write(uint16(58)); body.Write(uint8(x.IsOnline ? 1 : 0)); }
    catch { Failure(mark, 58); } }
    if (selected[939]) { mark = body.GetPosition();
    try { body.Write(uint16(59)); body.Write(uint8(x.IsServer ? 1 : 0)); }
    catch { Failure(mark, 59); } }
    if (selected[940]) { mark = body.GetPosition();
    try { body.Write(uint16(60)); body.Write(uint(x.State)); }
    catch { Failure(mark, 60); } }
    if (selected[941]) { mark = body.GetPosition();
    try { body.Write(uint16(61)); body.Write(uint(x.ChallengeSequenceNumber)); }
    catch { Failure(mark, 61); } }
    if (selected[942]) { mark = body.GetPosition();
    try { body.Write(uint16(62)); body.Write(uint8(x.IsTeamMode ? 1 : 0)); }
    catch { Failure(mark, 62); } }
    if (selected[943]) { mark = body.GetPosition();
    try { body.Write(uint16(63)); body.Write(uint8(x.IsDisableChangeTeams ? 1 : 0)); }
    catch { Failure(mark, 63); } }
  }

void Queue_CSmArenaRulesMode(CSmArenaRulesMode@ x, const string &in path, uint depth = 0) {
    if (!selected[201]) return;
    if (x is null) { Section(13, path + ".PendingEvents", Missing); return; }
    try {
      uint n = x.PendingEvents.Length;
      if (n == 0) Section(13, path + ".PendingEvents", Empty);
      uint stop = 512;
      if (n > stop) Section(13, path + ".PendingEvents", Limit);
      for (uint i = 0; i < n && i < stop && !Full(); i++) {
        if (objects >= MaxObjects) { Section(13, path + ".PendingEvents", Limit); break; }
        try {
          Read_CSmArenaRulesEvent(x.PendingEvents[i], path + ".PendingEvents" + "[" + i + "]", depth+1);
        } catch { Section(13, path + ".PendingEvents" + "[" + i + "]", Unreadable); }
      }
    } catch { Section(13, path + ".PendingEvents", Unreadable); }
  }

void Read_CSmArenaRulesMode(CSmArenaRulesMode@ x, const string &in path, uint depth) {
    if (!selected[256] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(68, path, Limit); return; }
    objects++;
    if (x is null) { Section(68, path, Missing); return; }
    Section(68, path);
    uint64 mark;
    if (selected[944]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(uint(x.StartTime)); }
    catch { Failure(mark, 1); } }
    if (selected[945]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(uint(x.EndTime)); }
    catch { Failure(mark, 2); } }
    if (selected[946]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(uint(x.SpawnInvulnerabilityDuration)); }
    catch { Failure(mark, 3); } }
    if (selected[947]) { mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(uint(x.UnspawnAnimDuration)); }
    catch { Failure(mark, 4); } }
    if (selected[948]) { mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(uint(x.SpawnDelayDuration)); }
    catch { Failure(mark, 5); } }
    if (selected[949]) { mark = body.GetPosition();
    try { body.Write(uint16(6)); body.Write(int(x.RespawnBehaviour)); }
    catch { Failure(mark, 6); } }
    if (selected[950]) { mark = body.GetPosition();
    try { body.Write(uint16(7)); body.Write(int(x.CheckpointBehaviour)); }
    catch { Failure(mark, 7); } }
    if (selected[951]) { mark = body.GetPosition();
    try { body.Write(uint16(8)); body.Write(int(x.GiveUpBehaviour)); }
    catch { Failure(mark, 8); } }
    if (selected[952]) { mark = body.GetPosition();
    try { body.Write(uint16(9)); body.Write(uint8(x.GiveUpBehaviour_RespawnAfter ? 1 : 0)); }
    catch { Failure(mark, 9); } }
    if (selected[953]) { mark = body.GetPosition();
    try { body.Write(uint16(10)); body.Write(uint8(x.GiveUpBehaviour_SkipAfterFinishLine ? 1 : 0)); }
    catch { Failure(mark, 10); } }
    if (selected[954]) { mark = body.GetPosition();
    try { body.Write(uint16(11)); body.Write(uint(x.LapCountOverride)); }
    catch { Failure(mark, 11); } }
    if (selected[955]) { mark = body.GetPosition();
    try { body.Write(uint16(12)); body.Write(uint8(x.UseMultiClans ? 1 : 0)); }
    catch { Failure(mark, 12); } }
    if (selected[956]) { mark = body.GetPosition();
    try { body.Write(uint16(13)); body.Write(uint8(x.UseClans ? 1 : 0)); }
    catch { Failure(mark, 13); } }
    if (selected[957]) { mark = body.GetPosition();
    try { body.Write(uint16(14)); body.Write(uint8(x.UseForcedClans ? 1 : 0)); }
    catch { Failure(mark, 14); } }
    if (selected[958]) { mark = body.GetPosition();
    try { body.Write(uint16(15)); body.Write(uint8(x.UsePvECollisions ? 1 : 0)); }
    catch { Failure(mark, 15); } }
    if (selected[959]) { mark = body.GetPosition();
    try { body.Write(uint16(16)); body.Write(uint8(x.UsePvPCollisions ? 1 : 0)); }
    catch { Failure(mark, 16); } }
    if (selected[960]) { mark = body.GetPosition();
    try { body.Write(uint16(17)); body.Write(uint8(x.UseGuns ? 1 : 0)); }
    catch { Failure(mark, 17); } }
    if (selected[961]) { mark = body.GetPosition();
    try { body.Write(uint16(18)); body.Write(uint8(x.UsePvPWeapons ? 1 : 0)); }
    catch { Failure(mark, 18); } }
    if (selected[962]) { mark = body.GetPosition();
    try { body.Write(uint16(19)); body.Write(uint8(x.UseInterractiveScreensIn3d ? 1 : 0)); }
    catch { Failure(mark, 19); } }
    if (selected[963]) { mark = body.GetPosition();
    try { body.Write(uint16(20)); body.Write(uint8(x.UseLaserVsBullets ? 1 : 0)); }
    catch { Failure(mark, 20); } }
    if (selected[964]) { mark = body.GetPosition();
    try { body.Write(uint16(21)); body.Write(uint8(x.UseLaserSkewering ? 1 : 0)); }
    catch { Failure(mark, 21); } }
    if (selected[965]) { mark = body.GetPosition();
    try { body.Write(uint16(22)); body.Write(uint8(x.UsePlayerTagging ? 1 : 0)); }
    catch { Failure(mark, 22); } }
    if (selected[966]) { mark = body.GetPosition();
    try { body.Write(uint16(23)); body.Write(uint8(x.UseBeaconsWithRecipients ? 1 : 0)); }
    catch { Failure(mark, 23); } }
    if (selected[967]) { mark = body.GetPosition();
    try { body.Write(uint16(24)); body.Write(uint8(x.UseAmmoBonusOnHit ? 1 : 0)); }
    catch { Failure(mark, 24); } }
    if (selected[968]) { mark = body.GetPosition();
    try { body.Write(uint16(25)); body.Write(uint8(x.UseSameWallJump ? 1 : 0)); }
    catch { Failure(mark, 25); } }
    if (selected[969]) { mark = body.GetPosition();
    try { body.Write(uint16(26)); body.Write(uint8(x.UseDefaultActionEvents ? 1 : 0)); }
    catch { Failure(mark, 26); } }
    if (selected[970]) { mark = body.GetPosition();
    try { body.Write(uint16(27)); body.Write(uint8(x.UseLaunchedCheckpoints ? 1 : 0)); }
    catch { Failure(mark, 27); } }
    if (selected[971]) { mark = body.GetPosition();
    try { body.Write(uint16(28)); body.Write(uint8(x.ReadonlyLaunchedCheckpoints ? 1 : 0)); }
    catch { Failure(mark, 28); } }
    if (selected[972]) { mark = body.GetPosition();
    try { body.Write(uint16(29)); body.Write(uint8(x.CharCanFly ? 1 : 0)); }
    catch { Failure(mark, 29); } }
    if (selected[973]) { mark = body.GetPosition();
    try { body.Write(uint16(30)); body.Write(uint8(x.TrustClientSimu_FallbackToLatestReceivedState ? 1 : 0)); }
    catch { Failure(mark, 30); } }
    if (selected[974]) { mark = body.GetPosition();
    try { body.Write(uint16(31)); body.Write(uint8(x.UseProtectClanmates ? 1 : 0)); }
    catch { Failure(mark, 31); } }
    if (selected[975]) { mark = body.GetPosition();
    try { body.Write(uint16(32)); body.Write(uint8(x.UseAllies ? 1 : 0)); }
    catch { Failure(mark, 32); } }
    if (selected[976]) { mark = body.GetPosition();
    try { body.Write(uint16(33)); body.Write(uint8(x.UseStunts ? 1 : 0)); }
    catch { Failure(mark, 33); } }
    if (selected[977]) { mark = body.GetPosition();
    try { body.Write(uint16(34)); body.Write(uint8(x.CanReTriggerLatestWaypoint ? 1 : 0)); }
    catch { Failure(mark, 34); } }
    if (selected[978]) { mark = body.GetPosition();
    try { body.Write(uint16(35)); body.Write(uint8(x.DisableDefaultSkinPreload ? 1 : 0)); }
    catch { Failure(mark, 35); } }
    if (selected[979]) { mark = body.GetPosition();
    try { body.Write(uint16(36)); body.Write(uint(x.GameplayVersion)); }
    catch { Failure(mark, 36); } }
    if (selected[980]) { mark = body.GetPosition();
    try { body.Write(uint16(37)); body.Write(int(x.Gameplay)); }
    catch { Failure(mark, 37); } }
    if (selected[981]) { mark = body.GetPosition();
    try { body.Write(uint16(38)); body.Write(float(x.OffZoneRadius)); }
    catch { Failure(mark, 38); } }
    if (selected[982]) { mark = body.GetPosition();
    try { body.Write(uint16(39)); body.Write(float(x.OffZoneRadiusSpeed)); }
    catch { Failure(mark, 39); } }
    if (selected[983]) { mark = body.GetPosition();
    try { body.Write(uint16(40)); body.Write(uint(x.OffZoneCenterLandmarkId.Value)); }
    catch { Failure(mark, 40); } }
    if (selected[984]) { mark = body.GetPosition();
    try { body.Write(uint16(41)); body.Write(uint(x.PlayersNbTotal)); }
    catch { Failure(mark, 41); } }
    if (selected[985]) { mark = body.GetPosition();
    try { body.Write(uint16(42)); body.Write(uint(x.PlayersNbAlive)); }
    catch { Failure(mark, 42); } }
    if (selected[986]) { mark = body.GetPosition();
    try { body.Write(uint16(43)); body.Write(uint(x.PlayersNbDead)); }
    catch { Failure(mark, 43); } }
    if (selected[987]) { mark = body.GetPosition();
    try { body.Write(uint16(44)); body.Write(uint(x.ClansNbTotal)); }
    catch { Failure(mark, 44); } }
    if (selected[988]) { mark = body.GetPosition();
    try { body.Write(uint16(45)); body.Write(uint(x.ClansNbAlive)); }
    catch { Failure(mark, 45); } }
    if (selected[989]) { mark = body.GetPosition();
    try { body.Write(uint16(46)); body.Write(uint(x.ClansNbDead)); }
    catch { Failure(mark, 46); } }
    if (selected[990]) { mark = body.GetPosition();
    try { body.Write(uint16(47)); uint count = x.ClansNbPlayers.Length;
      if (count > MaxItems) { Failure(mark, 47, Limit); }
      else {
        body.Write(count);
        for (uint j = 0; j < count && !Full(); j++) {
          body.Write(uint(x.ClansNbPlayers[j]));
        }
      } }
    catch { Failure(mark, 47); } }
    if (selected[991]) { mark = body.GetPosition();
    try { body.Write(uint16(48)); uint count = x.ClansNbPlayersAlive.Length;
      if (count > MaxItems) { Failure(mark, 48, Limit); }
      else {
        body.Write(count);
        for (uint j = 0; j < count && !Full(); j++) {
          body.Write(uint(x.ClansNbPlayersAlive[j]));
        }
      } }
    catch { Failure(mark, 48); } }
    if (selected[992]) { mark = body.GetPosition();
    try { body.Write(uint16(49)); body.Write(uint(x.UiScoresPointsLimit)); }
    catch { Failure(mark, 49); } }
    if (selected[993]) { mark = body.GetPosition();
    try { body.Write(uint16(50)); body.Write(int(x.Clan1Score)); }
    catch { Failure(mark, 50); } }
    if (selected[994]) { mark = body.GetPosition();
    try { body.Write(uint16(51)); body.Write(int(x.Clan2Score)); }
    catch { Failure(mark, 51); } }
    if (selected[995]) { mark = body.GetPosition();
    try { body.Write(uint16(52)); uint count = x.ClanScores.Length;
      if (count > MaxItems) { Failure(mark, 52, Limit); }
      else {
        body.Write(count);
        for (uint j = 0; j < count && !Full(); j++) {
          body.Write(int(x.ClanScores[j]));
        }
      } }
    catch { Failure(mark, 52); } }
    if (selected[996]) { mark = body.GetPosition();
    try { body.Write(uint16(53)); body.Write(int(x.Scores_SortCriteria)); }
    catch { Failure(mark, 53); } }
    if (selected[997]) { mark = body.GetPosition();
    try { body.Write(uint16(54)); body.Write(uint8(x.Scores_AutoUpdateLadderRank ? 1 : 0)); }
    catch { Failure(mark, 54); } }
    if (selected[998]) { mark = body.GetPosition();
    try { body.Write(uint16(55)); body.Write(uint8(x.Scores_AutoUploadPersonalBests ? 1 : 0)); }
    catch { Failure(mark, 55); } }
    if (selected[999]) { mark = body.GetPosition();
    try { body.Write(uint16(56)); body.Write(uint8(x.Bots_AutoSpawn ? 1 : 0)); }
    catch { Failure(mark, 56); } }
    if (selected[1000]) { mark = body.GetPosition();
    try { body.Write(uint16(57)); body.Write(uint8(x.Bots_AutoRespawn ? 1 : 0)); }
    catch { Failure(mark, 57); } }
    if (selected[1001]) { mark = body.GetPosition();
    try { body.Write(uint16(58)); body.Write(uint8(x.Bots_AutoIgnoreBotEvents ? 1 : 0)); }
    catch { Failure(mark, 58); } }
    if (selected[1002]) { mark = body.GetPosition();
    try { body.Write(uint16(59)); body.Write(uint8(x.ForceNavMapsComputation ? 1 : 0)); }
    catch { Failure(mark, 59); } }
    if (selected[1003]) { mark = body.GetPosition();
    try { body.Write(uint16(60)); body.Write(uint8(x.DelayedVisuals_Enabled ? 1 : 0)); }
    catch { Failure(mark, 60); } }
    if (selected[1004]) { mark = body.GetPosition();
    try { body.Write(uint16(61)); body.Write(uint8(x.CrudeExtrapolation_AllowDelay ? 1 : 0)); }
    catch { Failure(mark, 61); } }
    if (selected[190] || selected[1005]) { try {
      uint n = x.Players.Length;
      if (n == 0) Section(2, path + ".Players", Empty);
      uint stop = 512;
      if (n > stop) Section(2, path + ".Players", Limit);
      for (uint i = 0; i < n && i < stop && !Full(); i++) {
        if (objects >= MaxObjects) { Section(2, path + ".Players", Limit); break; }
        try {
          Read_CSmScriptPlayer(x.Players[i], path + ".Players" + "[" + i + "]", depth+1);
      if (selected[1005] && x.Players[i] !is null) {
        Section(68, path + ".Players" + "[" + i + "]");
        uint64 prev = body.GetPosition();
        try { body.Write(uint16(62)); body.Write(uint8(x.CanRespawnPlayer(x.Players[i]) ? 1 : 0)); }
        catch { Failure(prev, 62); }
      }
        } catch { Section(2, path + ".Players" + "[" + i + "]", Unreadable); }
      }
    } catch { Section(2, path + ".Players", Unreadable); } }
    Queue_CSmArenaRulesMode(x, path, depth);
    if (selected[190]) { try {
      uint n = x.AllPlayers.Length;
      if (n == 0) Section(2, path + ".AllPlayers", Empty);
      uint stop = 512;
      if (n > stop) Section(2, path + ".AllPlayers", Limit);
      for (uint i = 0; i < n && i < stop && !Full(); i++) {
        if (objects >= MaxObjects) { Section(2, path + ".AllPlayers", Limit); break; }
        try {
          Read_CSmScriptPlayer(x.AllPlayers[i], path + ".AllPlayers" + "[" + i + "]", depth+1);
        } catch { Section(2, path + ".AllPlayers" + "[" + i + "]", Unreadable); }
      }
    } catch { Section(2, path + ".AllPlayers", Unreadable); } }
    if (selected[290]) { try {
      uint n = x.Scores.Length;
      if (n == 0) Section(102, path + ".Scores", Empty);
      uint stop = 512;
      if (n > stop) Section(102, path + ".Scores", Limit);
      for (uint i = 0; i < n && i < stop && !Full(); i++) {
        if (objects >= MaxObjects) { Section(102, path + ".Scores", Limit); break; }
        try {
          Read_CSmArenaScore(x.Scores[i], path + ".Scores" + "[" + i + "]", depth+1);
        } catch { Section(102, path + ".Scores" + "[" + i + "]", Unreadable); }
      }
    } catch { Section(102, path + ".Scores", Unreadable); } }
    if (selected[297]) { try {
      uint n = x.GhostRecorder_Ghosts.Length;
      if (n == 0) Section(109, path + ".GhostRecorder_Ghosts", Empty);
      uint stop = 512;
      if (n > stop) Section(109, path + ".GhostRecorder_Ghosts", Limit);
      for (uint i = 0; i < n && i < stop && !Full(); i++) {
        if (objects >= MaxObjects) { Section(109, path + ".GhostRecorder_Ghosts", Limit); break; }
        try {
          Read_CGameGhostScript(x.GhostRecorder_Ghosts[i], path + ".GhostRecorder_Ghosts" + "[" + i + "]", depth+1);
        } catch { Section(109, path + ".GhostRecorder_Ghosts" + "[" + i + "]", Unreadable); }
      }
    } catch { Section(109, path + ".GhostRecorder_Ghosts", Unreadable); } }
    if (selected[343]) { try {
      uint n = x.Objects.Length;
      if (n == 0) Section(155, path + ".Objects", Empty);
      uint stop = 512;
      if (n > stop) Section(155, path + ".Objects", Limit);
      for (uint i = 0; i < n && i < stop && !Full(); i++) {
        if (objects >= MaxObjects) { Section(155, path + ".Objects", Limit); break; }
        try {
          Read_CSmObject(x.Objects[i], path + ".Objects" + "[" + i + "]", depth+1);
        } catch { Section(155, path + ".Objects" + "[" + i + "]", Unreadable); }
      }
    } catch { Section(155, path + ".Objects", Unreadable); } }
    if (selected[334]) { try {
      if (mapActive && !setup) {
      uint n = x.MapLandmarks.Length;
      if (n == 0) Section(146, path + ".MapLandmarks", Empty);
      uint stop = mapOffset + MapChunk;
      if (n > stop) moreMap = true;
      for (uint i = mapOffset; i < n && i < stop && !Full(); i++) {
        if (objects >= MaxObjects) { Section(146, path + ".MapLandmarks", Limit); break; }
        try {
          Read_CSmScriptMapLandmark(x.MapLandmarks[i], path + ".MapLandmarks" + "[" + i + "]", depth+1);
        } catch { Section(146, path + ".MapLandmarks" + "[" + i + "]", Unreadable); }
      }
    }
    } catch { Section(146, path + ".MapLandmarks", Unreadable); } }
    if (selected[334]) { try {
      if (mapActive && !setup) {
      uint n = x.MapLandmarks_PlayerSpawn.Length;
      if (n == 0) Section(146, path + ".MapLandmarks_PlayerSpawn", Empty);
      uint stop = mapOffset + MapChunk;
      if (n > stop) moreMap = true;
      for (uint i = mapOffset; i < n && i < stop && !Full(); i++) {
        if (objects >= MaxObjects) { Section(146, path + ".MapLandmarks_PlayerSpawn", Limit); break; }
        try {
          Read_CSmScriptMapLandmark(x.MapLandmarks_PlayerSpawn[i], path + ".MapLandmarks_PlayerSpawn" + "[" + i + "]", depth+1);
        } catch { Section(146, path + ".MapLandmarks_PlayerSpawn" + "[" + i + "]", Unreadable); }
      }
    }
    } catch { Section(146, path + ".MapLandmarks_PlayerSpawn", Unreadable); } }
    if (selected[334]) { try {
      if (mapActive && !setup) {
      uint n = x.MapLandmarks_Gauge.Length;
      if (n == 0) Section(146, path + ".MapLandmarks_Gauge", Empty);
      uint stop = mapOffset + MapChunk;
      if (n > stop) moreMap = true;
      for (uint i = mapOffset; i < n && i < stop && !Full(); i++) {
        if (objects >= MaxObjects) { Section(146, path + ".MapLandmarks_Gauge", Limit); break; }
        try {
          Read_CSmScriptMapLandmark(x.MapLandmarks_Gauge[i], path + ".MapLandmarks_Gauge" + "[" + i + "]", depth+1);
        } catch { Section(146, path + ".MapLandmarks_Gauge" + "[" + i + "]", Unreadable); }
      }
    }
    } catch { Section(146, path + ".MapLandmarks_Gauge", Unreadable); } }
    if (selected[334]) { try {
      if (mapActive && !setup) {
      uint n = x.MapLandmarks_Sector.Length;
      if (n == 0) Section(146, path + ".MapLandmarks_Sector", Empty);
      uint stop = mapOffset + MapChunk;
      if (n > stop) moreMap = true;
      for (uint i = mapOffset; i < n && i < stop && !Full(); i++) {
        if (objects >= MaxObjects) { Section(146, path + ".MapLandmarks_Sector", Limit); break; }
        try {
          Read_CSmScriptMapLandmark(x.MapLandmarks_Sector[i], path + ".MapLandmarks_Sector" + "[" + i + "]", depth+1);
        } catch { Section(146, path + ".MapLandmarks_Sector" + "[" + i + "]", Unreadable); }
      }
    }
    } catch { Section(146, path + ".MapLandmarks_Sector", Unreadable); } }
    if (selected[334]) { try {
      if (mapActive && !setup) {
      uint n = x.MapLandmarks_ObjectAnchor.Length;
      if (n == 0) Section(146, path + ".MapLandmarks_ObjectAnchor", Empty);
      uint stop = mapOffset + MapChunk;
      if (n > stop) moreMap = true;
      for (uint i = mapOffset; i < n && i < stop && !Full(); i++) {
        if (objects >= MaxObjects) { Section(146, path + ".MapLandmarks_ObjectAnchor", Limit); break; }
        try {
          Read_CSmScriptMapLandmark(x.MapLandmarks_ObjectAnchor[i], path + ".MapLandmarks_ObjectAnchor" + "[" + i + "]", depth+1);
        } catch { Section(146, path + ".MapLandmarks_ObjectAnchor" + "[" + i + "]", Unreadable); }
      }
    }
    } catch { Section(146, path + ".MapLandmarks_ObjectAnchor", Unreadable); } }
    if (selected[334]) { try {
      if (mapActive && !setup) {
      uint n = x.MapLandmarks_Gate.Length;
      if (n == 0) Section(146, path + ".MapLandmarks_Gate", Empty);
      uint stop = mapOffset + MapChunk;
      if (n > stop) moreMap = true;
      for (uint i = mapOffset; i < n && i < stop && !Full(); i++) {
        if (objects >= MaxObjects) { Section(146, path + ".MapLandmarks_Gate", Limit); break; }
        try {
          Read_CSmScriptMapLandmark(x.MapLandmarks_Gate[i], path + ".MapLandmarks_Gate" + "[" + i + "]", depth+1);
        } catch { Section(146, path + ".MapLandmarks_Gate" + "[" + i + "]", Unreadable); }
      }
    }
    } catch { Section(146, path + ".MapLandmarks_Gate", Unreadable); } }
  }

void Read_CSmArenaRules(CSmArenaRules@ x, const string &in path, uint depth) {
    if (!selected[257] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(69, path, Limit); return; }
    objects++;
    if (x is null) { Section(69, path, Missing); return; }
    Section(69, path);
    uint64 mark;
    if (selected[1006]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(uint(x.RulesStateStartTime)); }
    catch { Failure(mark, 1); } }
    if (selected[1007]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(uint(x.RulesStateEndTime)); }
    catch { Failure(mark, 2); } }
    if (selected[1008]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(uint(x.RulesStateTeam1Score)); }
    catch { Failure(mark, 3); } }
    if (selected[1009]) { mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(uint(x.RulesStateTeam2Score)); }
    catch { Failure(mark, 4); } }
    if (selected[1010]) { mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(uint(x.RulesStateTeam3Score)); }
    catch { Failure(mark, 5); } }
    if (selected[1011]) { mark = body.GetPosition();
    try { body.Write(uint16(6)); body.Write(uint(x.RulesStateTeam4Score)); }
    catch { Failure(mark, 6); } }
    if (selected[1012]) { mark = body.GetPosition();
    try { body.Write(uint16(7)); body.Write(uint8(x.FeatureArmorBar ? 1 : 0)); }
    catch { Failure(mark, 7); } }
    if (selected[1013]) { mark = body.GetPosition();
    try { body.Write(uint16(8)); body.Write(uint8(x.FeatureUseTeamClans ? 1 : 0)); }
    catch { Failure(mark, 8); } }
    if (selected[1014]) { mark = body.GetPosition();
    try { body.Write(uint16(9)); body.Write(uint8(x.FeatureForcedClans ? 1 : 0)); }
    catch { Failure(mark, 9); } }
    if (selected[1015]) { mark = body.GetPosition();
    try { body.Write(uint16(10)); body.Write(uint8(x.FeatureUseMultiClans ? 1 : 0)); }
    catch { Failure(mark, 10); } }
    if (selected[1016]) { mark = body.GetPosition();
    try { body.Write(uint16(11)); body.Write(uint8(x.FeatureStamina ? 1 : 0)); }
    catch { Failure(mark, 11); } }
    if (selected[1017]) { mark = body.GetPosition();
    try { body.Write(uint16(12)); body.Write(uint8(x.FeatureWallJump ? 1 : 0)); }
    catch { Failure(mark, 12); } }
    if (selected[1018]) { mark = body.GetPosition();
    try { body.Write(uint16(13)); body.Write(uint8(x.FeatureSameWallJump ? 1 : 0)); }
    catch { Failure(mark, 13); } }
    if (selected[1019]) { mark = body.GetPosition();
    try { body.Write(uint16(14)); body.Write(uint8(x.FeatureRocketJump ? 1 : 0)); }
    catch { Failure(mark, 14); } }
    if (selected[1020]) { mark = body.GetPosition();
    try { body.Write(uint16(15)); body.Write(uint8(x.FeatureFallDamage ? 1 : 0)); }
    catch { Failure(mark, 15); } }
    if (selected[1021]) { mark = body.GetPosition();
    try { body.Write(uint16(16)); body.Write(uint8(x.FeatureGuns ? 1 : 0)); }
    catch { Failure(mark, 16); } }
    if (selected[1022]) { mark = body.GetPosition();
    try { body.Write(uint16(17)); body.Write(uint8(x.FeaturePvECollisions ? 1 : 0)); }
    catch { Failure(mark, 17); } }
    if (selected[1023]) { mark = body.GetPosition();
    try { body.Write(uint16(18)); body.Write(uint8(x.FeaturePvPCollisions ? 1 : 0)); }
    catch { Failure(mark, 18); } }
    if (selected[1024]) { mark = body.GetPosition();
    try { body.Write(uint16(19)); body.Write(uint8(x.FeaturePvPWeapons ? 1 : 0)); }
    catch { Failure(mark, 19); } }
    if (selected[1025]) { mark = body.GetPosition();
    try { body.Write(uint16(20)); body.Write(uint8(x.FeatureProtectClanmates ? 1 : 0)); }
    catch { Failure(mark, 20); } }
    if (selected[1026]) { mark = body.GetPosition();
    try { body.Write(uint16(21)); body.Write(uint8(x.FeatureLaserVsBullets ? 1 : 0)); }
    catch { Failure(mark, 21); } }
    if (selected[1027]) { mark = body.GetPosition();
    try { body.Write(uint16(22)); body.Write(uint8(x.FeatureLaserSkewering ? 1 : 0)); }
    catch { Failure(mark, 22); } }
    if (selected[1028]) { mark = body.GetPosition();
    try { body.Write(uint16(23)); body.Write(uint8(x.FeaturePlayerTagging ? 1 : 0)); }
    catch { Failure(mark, 23); } }
    if (selected[1029]) { mark = body.GetPosition();
    try { body.Write(uint16(24)); body.Write(uint8(x.FeatureBeaconsWithRecipients ? 1 : 0)); }
    catch { Failure(mark, 24); } }
    if (selected[1030]) { mark = body.GetPosition();
    try { body.Write(uint16(25)); body.Write(uint8(x.FeatureInteractiveScreensIn3d ? 1 : 0)); }
    catch { Failure(mark, 25); } }
    if (selected[1031]) { mark = body.GetPosition();
    try { body.Write(uint16(26)); body.Write(uint8(x.FeatureGunSpecial ? 1 : 0)); }
    catch { Failure(mark, 26); } }
    if (selected[1032]) { mark = body.GetPosition();
    try { body.Write(uint16(27)); body.Write(uint8(x.FeatureAmmoBonusOnHit ? 1 : 0)); }
    catch { Failure(mark, 27); } }
    if (selected[1033]) { mark = body.GetPosition();
    try { body.Write(uint16(28)); body.Write(uint8(x.FeatureAllies ? 1 : 0)); }
    catch { Failure(mark, 28); } }
    if (selected[1034]) { mark = body.GetPosition();
    try { body.Write(uint16(29)); body.Write(int(x.Gameplay)); }
    catch { Failure(mark, 29); } }
    if (selected[1035]) { mark = body.GetPosition();
    try { body.Write(uint16(30)); body.Write(uint8(x.FeatureCharCanFly ? 1 : 0)); }
    catch { Failure(mark, 30); } }
    if (selected[1036]) { mark = body.GetPosition();
    try { body.Write(uint16(31)); body.Write(uint8(x.FeatureLaunchedCheckpoints ? 1 : 0)); }
    catch { Failure(mark, 31); } }
    if (selected[1037]) { mark = body.GetPosition();
    try { body.Write(uint16(32)); body.Write(uint8(x.FeatureStunts ? 1 : 0)); }
    catch { Failure(mark, 32); } }
    if (selected[1038]) { mark = body.GetPosition();
    try { body.Write(uint16(33)); body.Write(uint8(x.FeatureCanReTriggerLatestWaypoint ? 1 : 0)); }
    catch { Failure(mark, 33); } }
    if (selected[256]) { try {
      Read_CSmArenaRulesMode(x.RulesMode, path + ".RulesMode", depth+1);
    } catch { Section(68, path + ".RulesMode", Unreadable); } }
    if (selected[290]) { try {
      uint n = x.Scores.Length;
      if (n == 0) Section(102, path + ".Scores", Empty);
      uint stop = 512;
      if (n > stop) Section(102, path + ".Scores", Limit);
      for (uint i = 0; i < n && i < stop && !Full(); i++) {
        if (objects >= MaxObjects) { Section(102, path + ".Scores", Limit); break; }
        try {
          Read_CSmArenaScore(x.Scores[i], path + ".Scores" + "[" + i + "]", depth+1);
        } catch { Section(102, path + ".Scores" + "[" + i + "]", Unreadable); }
      }
    } catch { Section(102, path + ".Scores", Unreadable); } }
  }

void Read_CSmArenaClient(CSmArenaClient@ x, const string &in path, uint depth) {
    if (!selected[258] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(70, path, Limit); return; }
    objects++;
    if (x is null) { Section(70, path, Missing); return; }
    Section(70, path);
    uint64 mark;
    if (selected[1039]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(float(x.PredictionSmoothConvergenceSpeed)); }
    catch { Failure(mark, 1); } }
    if (selected[1040]) { Skip(2, Unsupported); }
    if (selected[1041]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(uint(x.PredictionSimDurationMax)); }
    catch { Failure(mark, 3); } }
    if (selected[1042]) { mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(float(x.LocalSmoothMin)); }
    catch { Failure(mark, 4); } }
    if (selected[1043]) { mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(uint(x.LocalSmoothMinInputLag)); }
    catch { Failure(mark, 5); } }
    if (selected[1044]) { mark = body.GetPosition();
    try { body.Write(uint16(6)); body.Write(float(x.LocalSmoothMax)); }
    catch { Failure(mark, 6); } }
    if (selected[1045]) { mark = body.GetPosition();
    try { body.Write(uint16(7)); body.Write(uint(x.LocalSmoothMaxInputLag)); }
    catch { Failure(mark, 7); } }
    if (selected[1046]) { mark = body.GetPosition();
    try { body.Write(uint16(8)); body.Write(float(x.LocalSmoothConvergenceSpeed)); }
    catch { Failure(mark, 8); } }
    if (selected[1047]) { mark = body.GetPosition();
    try { body.Write(uint16(9)); body.Write(float(x.LocalSmoothCoefConvergenceSpeed)); }
    catch { Failure(mark, 9); } }
    if (selected[1048]) { mark = body.GetPosition();
    try { body.Write(uint16(10)); body.Write(uint(x.LocalSmoothCoefConvergenceDelay)); }
    catch { Failure(mark, 10); } }
    if (selected[1049]) { mark = body.GetPosition();
    try { body.Write(uint16(11)); body.Write(float(x.LocalSmooth)); }
    catch { Failure(mark, 11); } }
    if (selected[1050]) { mark = body.GetPosition();
    try { body.Write(uint16(12)); body.Write(float(x.LocalSmoothCoef)); }
    catch { Failure(mark, 12); } }
    if (selected[1051]) { mark = body.GetPosition();
    try { body.Write(uint16(13)); body.Write(float(x.PredictionSmooth)); }
    catch { Failure(mark, 13); } }
    if (selected[361]) { try {
      Read_CSmArena(x.Arena, path + ".Arena", depth+1);
    } catch { Section(173, path + ".Arena", Unreadable); } }
    if (selected[304]) { try {
      Read_CGameCtnChallenge(x.Map, path + ".Map", depth+1);
    } catch { Section(116, path + ".Map", Unreadable); } }
  }

void Queue_CGameServerPlugin(CGameServerPlugin@ x, const string &in path, uint depth = 0) {
    if (!selected[209]) return;
    if (x is null) { Section(21, path + ".PendingEvents", Missing); return; }
    try {
      uint n = x.PendingEvents.Length;
      if (n == 0) Section(21, path + ".PendingEvents", Empty);
      uint stop = 512;
      if (n > stop) Section(21, path + ".PendingEvents", Limit);
      for (uint i = 0; i < n && i < stop && !Full(); i++) {
        if (objects >= MaxObjects) { Section(21, path + ".PendingEvents", Limit); break; }
        try {
          Read_CGameServerPluginEvent(x.PendingEvents[i], path + ".PendingEvents" + "[" + i + "]", depth+1);
        } catch { Section(21, path + ".PendingEvents" + "[" + i + "]", Unreadable); }
      }
    } catch { Section(21, path + ".PendingEvents", Unreadable); }
  }

void Read_CGameServerPlugin(CGameServerPlugin@ x, const string &in path, uint depth) {
    if (!selected[259] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(71, path, Limit); return; }
    objects++;
    if (x is null) { Section(71, path, Missing); return; }
    Section(71, path);
    uint64 mark;
    if (selected[1052]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); uint count = x.ClansNbPlayers.Length;
      if (count > MaxItems) { Failure(mark, 1, Limit); }
      else {
        body.Write(count);
        for (uint j = 0; j < count && !Full(); j++) {
          body.Write(uint(x.ClansNbPlayers[j]));
        }
      } }
    catch { Failure(mark, 1); } }
    if (selected[1053]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); uint count = x.ClanScores.Length;
      if (count > MaxItems) { Failure(mark, 2, Limit); }
      else {
        body.Write(count);
        for (uint j = 0; j < count && !Full(); j++) {
          body.Write(uint(x.ClanScores[j]));
        }
      } }
    catch { Failure(mark, 2); } }
    if (selected[1054]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(uint(x.Now)); }
    catch { Failure(mark, 3); } }
    if (selected[1055]) { mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(uint8(x.MapLoaded ? 1 : 0)); }
    catch { Failure(mark, 4); } }
    if (selected[1056]) { mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(uint8(x.MapUnloadRequested ? 1 : 0)); }
    catch { Failure(mark, 5); } }
    if (selected[1057]) { mark = body.GetPosition();
    try { body.Write(uint16(6)); body.Write(uint(x.CurMapIndex)); }
    catch { Failure(mark, 6); } }
    if (selected[1058]) { mark = body.GetPosition();
    try { body.Write(uint16(7)); body.Write(uint(x.NextMapIndex)); }
    catch { Failure(mark, 7); } }
    if (selected[1059]) { mark = body.GetPosition();
    try { body.Write(uint16(8)); body.Write(uint8(x.HoldMapUnloadRequest ? 1 : 0)); }
    catch { Failure(mark, 8); } }
    Queue_CGameServerPlugin(x, path, depth);
  }

void Read_CGameAnalyzer(CGameAnalyzer@ x, const string &in path, uint depth) {
    if (!selected[261] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(73, path, Limit); return; }
    objects++;
    if (x is null) { Section(73, path, Missing); return; }
    Section(73, path);
    uint64 mark;
    if (selected[1060]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(int(x.Mode)); }
    catch { Failure(mark, 1); } }
    if (selected[263]) { try {
      Read_CMwStatsValue(x.FrameRate, path + ".FrameRate", depth+1);
    } catch { Section(75, path + ".FrameRate", Unreadable); } }
  }

void Read_CMwStatsValue(CMwStatsValue@ x, const string &in path, uint depth) {
    if (!selected[263] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(75, path, Limit); return; }
    objects++;
    if (x is null) { Section(75, path, Missing); return; }
    Section(75, path);
    uint64 mark;
    if (selected[1061]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(uint(x.NbSamples)); }
    catch { Failure(mark, 1); } }
    if (selected[1062]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(float(x.Latest)); }
    catch { Failure(mark, 2); } }
    if (selected[1063]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(float(x.Mean)); }
    catch { Failure(mark, 3); } }
    if (selected[1064]) { mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(float(x.MeanInv)); }
    catch { Failure(mark, 4); } }
    if (selected[1065]) { mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(float(x.StdDev)); }
    catch { Failure(mark, 5); } }
    if (selected[1066]) { mark = body.GetPosition();
    try { body.Write(uint16(6)); body.Write(float(x.Min)); }
    catch { Failure(mark, 6); } }
    if (selected[1067]) { mark = body.GetPosition();
    try { body.Write(uint16(7)); body.Write(float(x.Max)); }
    catch { Failure(mark, 7); } }
    if (selected[1068]) { mark = body.GetPosition();
    try { body.Write(uint16(8)); body.Write(float(x.Median)); }
    catch { Failure(mark, 8); } }
    if (selected[1069]) { mark = body.GetPosition();
    try { body.Write(uint16(9)); body.Write(float(x.MedianStdDev)); }
    catch { Failure(mark, 9); } }
    if (selected[1070]) { mark = body.GetPosition();
    try { body.Write(uint16(10)); body.Write(float(x.DeviatedMean)); }
    catch { Failure(mark, 10); } }
  }

void Read_NGameLoadProgress_SMgr(NGameLoadProgress_SMgr@ x, const string &in path, uint depth) {
    if (!selected[264] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(76, path, Limit); return; }
    objects++;
    if (x is null) { Section(76, path, Missing); return; }
    Section(76, path);
    uint64 mark;
    if (selected[1071]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(int(x.State)); }
    catch { Failure(mark, 1); } }
    if (selected[1072]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(uint8(x.HoldScreenGet_ChallengeData ? 1 : 0)); }
    catch { Failure(mark, 2); } }
    if (selected[1073]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(uint8(x.HoldScreenGet_PreparePlayground ? 1 : 0)); }
    catch { Failure(mark, 3); } }
    if (selected[1074]) { mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(uint8(x.HoldScreenGet_WaitKeyPress ? 1 : 0)); }
    catch { Failure(mark, 4); } }
    if (selected[1075]) { mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(uint8(x.HoldScreenGet_RulesScript ? 1 : 0)); }
    catch { Failure(mark, 5); } }
  }

void Read_CGameTerminal(CGameTerminal@ x, const string &in path, uint depth) {
    if (!selected[267] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(79, path, Limit); return; }
    objects++;
    if (x is null) { Section(79, path, Missing); return; }
    Section(79, path);
    uint64 mark;
    if (selected[1076]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(uint(x.Id.Value)); }
    catch { Failure(mark, 1); } }
    if (selected[1077]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(int(x.SpectatorWantedCameraType)); }
    catch { Failure(mark, 2); } }
    if (selected[1078]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(int(x.SpectatorWantedCameraTarget)); }
    catch { Failure(mark, 3); } }
    if (selected[1079]) { mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(int(x.UISequence_Current)); }
    catch { Failure(mark, 4); } }
    if (selected[1080]) { mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(uint(x.UISequence_LatestChangeHumanTime)); }
    catch { Failure(mark, 5); } }
    if (selected[1081]) { mark = body.GetPosition();
    try { body.Write(uint16(6)); body.Write(uint8(x.UISequence_Num)); }
    catch { Failure(mark, 6); } }
    if (selected[193] || selected[351]) { try {
      {
    auto candidate = cast<CSmPlayer>(x.ControlledPlayer);
    if (candidate !is null) Read_CSmPlayer(candidate, path + ".ControlledPlayer", depth+1);
    else Section(5, path + ".ControlledPlayer", x.ControlledPlayer is null ? Missing : WrongClass);
  }
Read_CGamePlayer(x.ControlledPlayer, path + ".ControlledPlayer", depth+1);
    } catch { Section(5, path + ".ControlledPlayer", Unreadable); } }
    if (selected[193] || selected[351]) { try {
      {
    auto candidate = cast<CSmPlayer>(x.GUIPlayer);
    if (candidate !is null) Read_CSmPlayer(candidate, path + ".GUIPlayer", depth+1);
    else Section(5, path + ".GUIPlayer", x.GUIPlayer is null ? Missing : WrongClass);
  }
Read_CGamePlayer(x.GUIPlayer, path + ".GUIPlayer", depth+1);
    } catch { Section(5, path + ".GUIPlayer", Unreadable); } }
    if (selected[284]) { try {
      Read_CGameCtnMediaClipPlayer(x.MediaClipPlayer, path + ".MediaClipPlayer", depth+1);
    } catch { Section(96, path + ".MediaClipPlayer", Unreadable); } }
    if (selected[284]) { try {
      Read_CGameCtnMediaClipPlayer(x.MediaAmbianceClipPlayer, path + ".MediaAmbianceClipPlayer", depth+1);
    } catch { Section(96, path + ".MediaAmbianceClipPlayer", Unreadable); } }
  }

void Queue_CGameScriptHandlerPlaygroundInterface(CGameScriptHandlerPlaygroundInterface@ x, const string &in path, uint depth = 0) {
    if (!selected[205]) return;
    if (x is null) { Section(17, path + ".PendingEvents", Missing); return; }
    bool pageVisible = false;
    try { if (setup || results) pageVisible = x.PageIsVisible; }
    catch { pageVisible = false; }
    try {
      uint n = x.PendingEvents.Length;
      if (n == 0) Section(17, path + ".PendingEvents", Empty);
      uint stop = 512;
      if (n > stop) Section(17, path + ".PendingEvents", Limit);
      for (uint i = 0; i < n && i < stop && !Full(); i++) {
        if (objects >= MaxObjects) { Section(17, path + ".PendingEvents", Limit); break; }
        try {
          Read_CGameManialinkScriptEvent(x.PendingEvents[i], path + ".PendingEvents" + "[" + i + "]", depth+1, pageVisible);
        } catch { Section(17, path + ".PendingEvents" + "[" + i + "]", Unreadable); }
      }
    } catch { Section(17, path + ".PendingEvents", Unreadable); }
  }

void Read_CGameScriptHandlerPlaygroundInterface(CGameScriptHandlerPlaygroundInterface@ x, const string &in path, uint depth) {
    if (!selected[270] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(82, path, Limit); return; }
    objects++;
    if (x is null) { Section(82, path, Missing); return; }
    Section(82, path);
    uint64 mark;
    if (selected[1082]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(uint(x.GameTime)); }
    catch { Failure(mark, 1); } }
    if (selected[1083]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(uint8(x.IsSpectator ? 1 : 0)); }
    catch { Failure(mark, 2); } }
    if (selected[1084]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(uint8(x.IsSpectatorClient ? 1 : 0)); }
    catch { Failure(mark, 3); } }
    if (selected[1085]) { mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(uint8(x.UseClans ? 1 : 0)); }
    catch { Failure(mark, 4); } }
    if (selected[1086]) { mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(uint8(x.UseForcedClans ? 1 : 0)); }
    catch { Failure(mark, 5); } }
    if (selected[1087]) { mark = body.GetPosition();
    try { body.Write(uint16(6)); body.Write(uint8(x.IsInGameMenuDisplayed ? 1 : 0)); }
    catch { Failure(mark, 6); } }
    if (selected[1088]) { mark = body.GetPosition();
    try { body.Write(uint16(7)); if (!Wide(x.CurrentServerModeName)) { Failure(mark, 7, Unsupported); } }
    catch { Failure(mark, 7); } }
    if (selected[1089]) { mark = body.GetPosition();
    try { body.Write(uint16(8)); body.Write(uint8(x.IsSpectatorMode ? 1 : 0)); }
    catch { Failure(mark, 8); } }
    if (selected[1090]) { mark = body.GetPosition();
    try { body.Write(uint16(9)); body.Write(uint8(x.PageIsVisible ? 1 : 0)); }
    catch { Failure(mark, 9); } }
    if (selected[1091]) { mark = body.GetPosition();
    try { body.Write(uint16(10)); body.Write(uint(x.Now)); }
    catch { Failure(mark, 10); } }
    if (selected[1092]) { mark = body.GetPosition();
    try { body.Write(uint16(11)); body.Write(uint(x.Period)); }
    catch { Failure(mark, 11); } }
    if (selected[1093]) { mark = body.GetPosition();
    try { body.Write(uint16(12)); body.Write(uint(x.CurrentTime)); }
    catch { Failure(mark, 12); } }
    if (selected[1094]) { mark = body.GetPosition();
    try { body.Write(uint16(13)); body.Write(uint(x.SplitScreenNum)); }
    catch { Failure(mark, 13); } }
    if (selected[1095]) { mark = body.GetPosition();
    try { body.Write(uint16(14)); body.Write(uint(x.SplitScreenCount)); }
    catch { Failure(mark, 14); } }
    if (selected[1096]) { mark = body.GetPosition();
    try { body.Write(uint16(15)); body.Write(uint8(x.SplitScreenIsHorizontal ? 1 : 0)); }
    catch { Failure(mark, 15); } }
    Queue_CGameScriptHandlerPlaygroundInterface(x, path, depth);
    if (selected[215]) { try {
      Read_CGamePlayerInfo(x.LocalUser, path + ".LocalUser", depth+1);
    } catch { Section(27, path + ".LocalUser", Unreadable); } }
    if (selected[229]) { try {
      if ((setup || results) && !path.EndsWith(".ScriptHandler") && x.PageIsVisible) {
      Read_CGameManialinkPage(x.Page, path + ".Page", depth+1);
    }
    } catch { Section(41, path + ".Page", Unreadable); } }
    if (selected[249]) { try {
      Read_CGamePlaygroundClientScriptAPI(x.Playground, path + ".Playground", depth+1);
    } catch { Section(61, path + ".Playground", Unreadable); } }
    if (selected[276]) { try {
      Read_CGamePlaygroundUIConfig(x.UI, path + ".UI", depth+1);
    } catch { Section(88, path + ".UI", Unreadable); } }
    if (selected[276]) { try {
      Read_CGamePlaygroundUIConfig(x.ClientUI, path + ".ClientUI", depth+1);
    } catch { Section(88, path + ".ClientUI", Unreadable); } }
    if (selected[304]) { try {
      Read_CGameCtnChallenge(x.Map, path + ".Map", depth+1);
    } catch { Section(116, path + ".Map", Unreadable); } }
  }

void Queue_CGameManiaAppPlayground(CGameManiaAppPlayground@ x, const string &in path, uint depth = 0) {
    if (!selected[203]) return;
    if (x is null) { Section(15, path + ".PendingEvents", Missing); return; }
    try {
      uint n = x.PendingEvents.Length;
      if (n == 0) Section(15, path + ".PendingEvents", Empty);
      uint stop = 512;
      if (n > stop) Section(15, path + ".PendingEvents", Limit);
      for (uint i = 0; i < n && i < stop && !Full(); i++) {
        if (objects >= MaxObjects) { Section(15, path + ".PendingEvents", Limit); break; }
        try {
          Read_CGameManiaAppPlaygroundScriptEvent(x.PendingEvents[i], path + ".PendingEvents" + "[" + i + "]", depth+1);
        } catch { Section(15, path + ".PendingEvents" + "[" + i + "]", Unreadable); }
      }
    } catch { Section(15, path + ".PendingEvents", Unreadable); }
  }

void QueueLayers(CGameManiaAppPlayground@ x, const string &in path) {
    if (!selected[205] || x is null) return;
    try {
      if (!x.IsVisible) return;
      uint n = x.UILayers.Length;
      if (n > 512) Section(39, path + ".UILayers", Limit);
      for (uint i = 0; i < n && i < 512 && !Full(); i++) {
        try {
          auto layer = x.UILayers[i];
          if (layer is null || !layer.IsVisible) continue;
          auto page = layer.LocalPage;
          if (page is null || page.ScriptHandler is null) continue;
          string source = path + ".UILayers[" + i + "].LocalPage.ScriptHandler";
          auto handler = cast<CGameManialinkScriptHandler>(page.ScriptHandler);
          if (handler is null) Section(43, source, WrongClass);
          else Queue_CGameManialinkScriptHandler(handler, source);
        } catch { Section(39, path + ".UILayers[" + i + "]", Unreadable); }
      }
    } catch { Section(39, path + ".UILayers", Unreadable); }
  }

void Read_CGameManiaAppPlayground(CGameManiaAppPlayground@ x, const string &in path, uint depth) {
    if (!selected[272] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(84, path, Limit); return; }
    objects++;
    if (x is null) { Section(84, path, Missing); return; }
    Section(84, path);
    uint64 mark;
    if (selected[1097]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(int(x.Now)); }
    catch { Failure(mark, 1); } }
    if (selected[1098]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(uint8(x.IsVisible ? 1 : 0)); }
    catch { Failure(mark, 2); } }
    if (selected[1099]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(uint8(x.EnableMenuNavigationInputs ? 1 : 0)); }
    catch { Failure(mark, 3); } }
    if (selected[1100]) { mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(uint(x.SplitScreenCount)); }
    catch { Failure(mark, 4); } }
    if (selected[1101]) { mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(uint8(x.HoldLoadingScreen ? 1 : 0)); }
    catch { Failure(mark, 5); } }
    Queue_CGameManiaAppPlayground(x, path, depth);
    if (selected[215]) { try {
      Read_CGamePlayerInfo(x.LocalUser, path + ".LocalUser", depth+1);
    } catch { Section(27, path + ".LocalUser", Unreadable); } }
    if (selected[227]) { try {
      if (x.IsVisible) {
      uint n = x.UILayers.Length;
      if (n == 0) Section(39, path + ".UILayers", Empty);
      uint stop = 512;
      if (n > stop) Section(39, path + ".UILayers", Limit);
      for (uint i = 0; i < n && i < stop && !Full(); i++) {
        if (objects >= MaxObjects) { Section(39, path + ".UILayers", Limit); break; }
        try {
          Read_CGameUILayer(x.UILayers[i], path + ".UILayers" + "[" + i + "]", depth+1);
        } catch { Section(39, path + ".UILayers" + "[" + i + "]", Unreadable); }
      }
    }
    } catch { Section(39, path + ".UILayers", Unreadable); } }
    if (selected[249]) { try {
      Read_CGamePlaygroundClientScriptAPI(x.Playground, path + ".Playground", depth+1);
    } catch { Section(61, path + ".Playground", Unreadable); } }
    if (selected[276]) { try {
      Read_CGamePlaygroundUIConfig(x.UI, path + ".UI", depth+1);
    } catch { Section(88, path + ".UI", Unreadable); } }
    if (selected[276]) { try {
      Read_CGamePlaygroundUIConfig(x.ClientUI, path + ".ClientUI", depth+1);
    } catch { Section(88, path + ".ClientUI", Unreadable); } }
    if (selected[304]) { try {
      Read_CGameCtnChallenge(x.Map, path + ".Map", depth+1);
    } catch { Section(116, path + ".Map", Unreadable); } }
  }

void Queue_CGamePlaygroundUIConfigMgrScript(CGamePlaygroundUIConfigMgrScript@ x, const string &in path, uint depth = 0) {
    if (!selected[208]) return;
    if (x is null) { Section(20, path + ".PendingEvents", Missing); return; }
    try {
      uint n = x.PendingEvents.Length;
      if (n == 0) Section(20, path + ".PendingEvents", Empty);
      uint stop = 512;
      if (n > stop) Section(20, path + ".PendingEvents", Limit);
      for (uint i = 0; i < n && i < stop && !Full(); i++) {
        if (objects >= MaxObjects) { Section(20, path + ".PendingEvents", Limit); break; }
        try {
          Read_CGamePlaygroundUIConfigEvent(x.PendingEvents[i], path + ".PendingEvents" + "[" + i + "]", depth+1);
        } catch { Section(20, path + ".PendingEvents" + "[" + i + "]", Unreadable); }
      }
    } catch { Section(20, path + ".PendingEvents", Unreadable); }
  }

void Read_CGamePlaygroundUIConfigMgrScript(CGamePlaygroundUIConfigMgrScript@ x, const string &in path, uint depth) {
    if (!selected[274] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(86, path, Limit); return; }
    objects++;
    if (x is null) { Section(86, path, Missing); return; }
    Section(86, path);
    uint64 mark;
    if (selected[1102]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(uint(x.UISequenceMaxDuration)); }
    catch { Failure(mark, 1); } }
    if (selected[1103]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(uint8(x.HoldLoadingScreen ? 1 : 0)); }
    catch { Failure(mark, 2); } }
    Queue_CGamePlaygroundUIConfigMgrScript(x, path, depth);
    if (selected[276]) { try {
      Read_CGamePlaygroundUIConfig(x.UIAll, path + ".UIAll", depth+1);
    } catch { Section(88, path + ".UIAll", Unreadable); } }
    if (selected[276]) { try {
      uint n = x.UI.Length;
      if (n == 0) Section(88, path + ".UI", Empty);
      uint stop = 512;
      if (n > stop) Section(88, path + ".UI", Limit);
      for (uint i = 0; i < n && i < stop && !Full(); i++) {
        if (objects >= MaxObjects) { Section(88, path + ".UI", Limit); break; }
        try {
          Read_CGamePlaygroundUIConfig(x.UI[i], path + ".UI" + "[" + i + "]", depth+1);
        } catch { Section(88, path + ".UI" + "[" + i + "]", Unreadable); }
      }
    } catch { Section(88, path + ".UI", Unreadable); } }
    if (selected[276]) { try {
      Read_CGamePlaygroundUIConfig(x.LocalPlayerConfig, path + ".LocalPlayerConfig", depth+1);
    } catch { Section(88, path + ".LocalPlayerConfig", Unreadable); } }
    if (selected[276]) { try {
      Read_CGamePlaygroundUIConfig(x.LocalPlayerConfig1, path + ".LocalPlayerConfig1", depth+1);
    } catch { Section(88, path + ".LocalPlayerConfig1", Unreadable); } }
    if (selected[276]) { try {
      Read_CGamePlaygroundUIConfig(x.LocalPlayerConfig2, path + ".LocalPlayerConfig2", depth+1);
    } catch { Section(88, path + ".LocalPlayerConfig2", Unreadable); } }
    if (selected[276]) { try {
      Read_CGamePlaygroundUIConfig(x.LocalPlayerConfig3, path + ".LocalPlayerConfig3", depth+1);
    } catch { Section(88, path + ".LocalPlayerConfig3", Unreadable); } }
    if (selected[227]) { try {
      if (results) {
      uint n = x.UILayers.Length;
      if (n == 0) Section(39, path + ".UILayers", Empty);
      uint stop = 512;
      if (n > stop) Section(39, path + ".UILayers", Limit);
      for (uint i = 0; i < n && i < stop && !Full(); i++) {
        if (objects >= MaxObjects) { Section(39, path + ".UILayers", Limit); break; }
        try {
          Read_CGameUILayer(x.UILayers[i], path + ".UILayers" + "[" + i + "]", depth+1);
        } catch { Section(39, path + ".UILayers" + "[" + i + "]", Unreadable); }
      }
    }
    } catch { Section(39, path + ".UILayers", Unreadable); } }
    if (selected[227]) { try {
      if (results) {
      uint n = x.UIReplayLayers.Length;
      if (n == 0) Section(39, path + ".UIReplayLayers", Empty);
      uint stop = 512;
      if (n > stop) Section(39, path + ".UIReplayLayers", Limit);
      for (uint i = 0; i < n && i < stop && !Full(); i++) {
        if (objects >= MaxObjects) { Section(39, path + ".UIReplayLayers", Limit); break; }
        try {
          Read_CGameUILayer(x.UIReplayLayers[i], path + ".UIReplayLayers" + "[" + i + "]", depth+1);
        } catch { Section(39, path + ".UIReplayLayers" + "[" + i + "]", Unreadable); }
      }
    }
    } catch { Section(39, path + ".UIReplayLayers", Unreadable); } }
  }

void QueueLayers(CGamePlaygroundUIConfig@ x, const string &in path) {
    if (!selected[205] || x is null) return;
    try {
      uint n = x.UILayers.Length;
      if (n > 512) Section(39, path + ".UILayers", Limit);
      for (uint i = 0; i < n && i < 512 && !Full(); i++) {
        try {
          auto layer = x.UILayers[i];
          if (layer is null || !layer.IsVisible) continue;
          auto page = layer.LocalPage;
          if (page is null || page.ScriptHandler is null) continue;
          string source = path + ".UILayers[" + i + "].LocalPage.ScriptHandler";
          auto handler = cast<CGameManialinkScriptHandler>(page.ScriptHandler);
          if (handler is null) Section(43, source, WrongClass);
          else Queue_CGameManialinkScriptHandler(handler, source);
        } catch { Section(39, path + ".UILayers[" + i + "]", Unreadable); }
      }
    } catch { Section(39, path + ".UILayers", Unreadable); }
  }

void Read_CGamePlaygroundUIConfig(CGamePlaygroundUIConfig@ x, const string &in path, uint depth) {
    if (!selected[276] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(88, path, Limit); return; }
    objects++;
    if (x is null) { Section(88, path, Missing); return; }
    Section(88, path);
    uint64 mark;
    if (selected[1104]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(int(x.UISequence)); }
    catch { Failure(mark, 1); } }
    if (selected[1105]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(uint8(x.UISequenceIsCompleted ? 1 : 0)); }
    catch { Failure(mark, 2); } }
    if (selected[1106]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(uint(x.UISequence_CustomMTRefTime)); }
    catch { Failure(mark, 3); } }
    if (selected[1107]) { mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(uint8(x.UISequence_CanSkipIntroMT ? 1 : 0)); }
    catch { Failure(mark, 4); } }
    if (selected[1108]) { mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(int(x.CountdownEndTime)); }
    catch { Failure(mark, 5); } }
    if (selected[1109]) { mark = body.GetPosition();
    try { body.Write(uint16(6)); Vector(x.CountdownCoord); }
    catch { Failure(mark, 6); } }
    if (selected[1110]) { mark = body.GetPosition();
    try { body.Write(uint16(7)); body.Write(int(x.UIStatus)); }
    catch { Failure(mark, 7); } }
    if (selected[1111]) { mark = body.GetPosition();
    try { body.Write(uint16(8)); body.Write(int(x.BigMessageSound)); }
    catch { Failure(mark, 8); } }
    if (selected[1112]) { mark = body.GetPosition();
    try { body.Write(uint16(9)); body.Write(uint(x.BigMessageSoundVariant)); }
    catch { Failure(mark, 9); } }
    if (selected[1113]) { mark = body.GetPosition();
    try { body.Write(uint16(10)); body.Write(float(x.GaugeRatio)); }
    catch { Failure(mark, 10); } }
    if (selected[1114]) { mark = body.GetPosition();
    try { body.Write(uint16(11)); body.Write(uint(x.GaugeClan)); }
    catch { Failure(mark, 11); } }
    if (selected[1115]) { mark = body.GetPosition();
    try { body.Write(uint16(12)); body.Write(uint8(x.OverlayHideAll ? 1 : 0)); }
    catch { Failure(mark, 12); } }
    if (selected[1116]) { mark = body.GetPosition();
    try { body.Write(uint16(13)); body.Write(uint8(x.OverlayHideNotices ? 1 : 0)); }
    catch { Failure(mark, 13); } }
    if (selected[1117]) { mark = body.GetPosition();
    try { body.Write(uint16(14)); body.Write(uint8(x.OverlayHideMapInfo ? 1 : 0)); }
    catch { Failure(mark, 14); } }
    if (selected[1118]) { mark = body.GetPosition();
    try { body.Write(uint16(15)); body.Write(uint8(x.OverlayHideOpponentsInfo ? 1 : 0)); }
    catch { Failure(mark, 15); } }
    if (selected[1119]) { mark = body.GetPosition();
    try { body.Write(uint16(16)); body.Write(uint8(x.OverlayHideCheckPointList ? 1 : 0)); }
    catch { Failure(mark, 16); } }
    if (selected[1120]) { mark = body.GetPosition();
    try { body.Write(uint16(17)); body.Write(uint8(x.OverlayHideRoundScores ? 1 : 0)); }
    catch { Failure(mark, 17); } }
    if (selected[1121]) { mark = body.GetPosition();
    try { body.Write(uint16(18)); body.Write(uint8(x.OverlayHideCountdown ? 1 : 0)); }
    catch { Failure(mark, 18); } }
    if (selected[1122]) { mark = body.GetPosition();
    try { body.Write(uint16(19)); body.Write(uint8(x.OverlayHideGauges ? 1 : 0)); }
    catch { Failure(mark, 19); } }
    if (selected[1123]) { mark = body.GetPosition();
    try { body.Write(uint16(20)); body.Write(uint8(x.OverlayHide321Go ? 1 : 0)); }
    catch { Failure(mark, 20); } }
    if (selected[1124]) { mark = body.GetPosition();
    try { body.Write(uint16(21)); body.Write(uint8(x.OverlayHideBackground ? 1 : 0)); }
    catch { Failure(mark, 21); } }
    if (selected[1125]) { mark = body.GetPosition();
    try { body.Write(uint16(22)); body.Write(uint8(x.OverlayHideChrono ? 1 : 0)); }
    catch { Failure(mark, 22); } }
    if (selected[1126]) { mark = body.GetPosition();
    try { body.Write(uint16(23)); body.Write(uint8(x.OverlayHideSpeedAndDist ? 1 : 0)); }
    catch { Failure(mark, 23); } }
    if (selected[1127]) { mark = body.GetPosition();
    try { body.Write(uint16(24)); body.Write(uint8(x.OverlayHidePersonnalBestAndRank ? 1 : 0)); }
    catch { Failure(mark, 24); } }
    if (selected[1128]) { mark = body.GetPosition();
    try { body.Write(uint16(25)); body.Write(uint8(x.OverlayHidePosition ? 1 : 0)); }
    catch { Failure(mark, 25); } }
    if (selected[1129]) { mark = body.GetPosition();
    try { body.Write(uint16(26)); body.Write(uint8(x.OverlayHideCheckPointTime ? 1 : 0)); }
    catch { Failure(mark, 26); } }
    if (selected[1130]) { mark = body.GetPosition();
    try { body.Write(uint16(27)); body.Write(uint8(x.OverlayHideEndMapLadderRecap ? 1 : 0)); }
    catch { Failure(mark, 27); } }
    if (selected[1131]) { mark = body.GetPosition();
    try { body.Write(uint16(28)); body.Write(uint8(x.OverlayHideMultilapInfos ? 1 : 0)); }
    catch { Failure(mark, 28); } }
    if (selected[1132]) { mark = body.GetPosition();
    try { body.Write(uint16(29)); body.Write(uint8(x.OverlayHideSpectatorControllers ? 1 : 0)); }
    catch { Failure(mark, 29); } }
    if (selected[1133]) { mark = body.GetPosition();
    try { body.Write(uint16(30)); body.Write(uint8(x.OverlayHideSpectatorInfos ? 1 : 0)); }
    catch { Failure(mark, 30); } }
    if (selected[1134]) { mark = body.GetPosition();
    try { body.Write(uint16(31)); body.Write(int(x.ScoreTableVisibility)); }
    catch { Failure(mark, 31); } }
    if (selected[1135]) { mark = body.GetPosition();
    try { body.Write(uint16(32)); body.Write(int(x.SmallScoreTableVisibility)); }
    catch { Failure(mark, 32); } }
    if (selected[1136]) { mark = body.GetPosition();
    try { body.Write(uint16(33)); body.Write(uint8(x.ScoreTableOnlyManialink ? 1 : 0)); }
    catch { Failure(mark, 33); } }
    if (selected[1137]) { mark = body.GetPosition();
    try { body.Write(uint16(34)); body.Write(uint8(x.AltMenuNoDefaultScores ? 1 : 0)); }
    catch { Failure(mark, 34); } }
    if (selected[1138]) { mark = body.GetPosition();
    try { body.Write(uint16(35)); body.Write(uint8(x.AltMenuNoCustomScores ? 1 : 0)); }
    catch { Failure(mark, 35); } }
    if (selected[1139]) { mark = body.GetPosition();
    try { body.Write(uint16(36)); body.Write(uint8(x.OverlayScoreSummary ? 1 : 0)); }
    catch { Failure(mark, 36); } }
    if (selected[1140]) { mark = body.GetPosition();
    try { body.Write(uint16(37)); body.Write(uint(x.ScoreSummary_Player1.Value)); }
    catch { Failure(mark, 37); } }
    if (selected[1141]) { mark = body.GetPosition();
    try { body.Write(uint16(38)); body.Write(int(x.ScoreSummary_Points1)); }
    catch { Failure(mark, 38); } }
    if (selected[1142]) { mark = body.GetPosition();
    try { body.Write(uint16(39)); body.Write(int(x.ScoreSummary_RoundPoints1)); }
    catch { Failure(mark, 39); } }
    if (selected[1143]) { mark = body.GetPosition();
    try { body.Write(uint16(40)); body.Write(int(x.ScoreSummary_MatchPoints1)); }
    catch { Failure(mark, 40); } }
    if (selected[1144]) { mark = body.GetPosition();
    try { body.Write(uint16(41)); body.Write(float(x.ScoreSummary_Gauge1)); }
    catch { Failure(mark, 41); } }
    if (selected[1145]) { mark = body.GetPosition();
    try { body.Write(uint16(42)); body.Write(uint(x.ScoreSummary_Player2.Value)); }
    catch { Failure(mark, 42); } }
    if (selected[1146]) { mark = body.GetPosition();
    try { body.Write(uint16(43)); body.Write(int(x.ScoreSummary_Points2)); }
    catch { Failure(mark, 43); } }
    if (selected[1147]) { mark = body.GetPosition();
    try { body.Write(uint16(44)); body.Write(int(x.ScoreSummary_RoundPoints2)); }
    catch { Failure(mark, 44); } }
    if (selected[1148]) { mark = body.GetPosition();
    try { body.Write(uint16(45)); body.Write(int(x.ScoreSummary_MatchPoints2)); }
    catch { Failure(mark, 45); } }
    if (selected[1149]) { mark = body.GetPosition();
    try { body.Write(uint16(46)); body.Write(float(x.ScoreSummary_Gauge2)); }
    catch { Failure(mark, 46); } }
    if (selected[1150]) { mark = body.GetPosition();
    try { body.Write(uint16(47)); body.Write(uint8(x.ScreenIn3dHideScoreSummary ? 1 : 0)); }
    catch { Failure(mark, 47); } }
    if (selected[1151]) { mark = body.GetPosition();
    try { body.Write(uint16(48)); body.Write(uint8(x.ScreenIn3dHideVersus ? 1 : 0)); }
    catch { Failure(mark, 48); } }
    if (selected[1152]) { mark = body.GetPosition();
    try { body.Write(uint16(49)); body.Write(uint8(x.ForceSpectator ? 1 : 0)); }
    catch { Failure(mark, 49); } }
    if (selected[1153]) { mark = body.GetPosition();
    try { body.Write(uint16(50)); body.Write(uint(x.SpectatorForceCameraType)); }
    catch { Failure(mark, 50); } }
    if (selected[1154]) { mark = body.GetPosition();
    try { body.Write(uint16(51)); body.Write(float(x.SpectatorCamAutoLatitude)); }
    catch { Failure(mark, 51); } }
    if (selected[1155]) { mark = body.GetPosition();
    try { body.Write(uint16(52)); body.Write(float(x.SpectatorCamAutoLongitude)); }
    catch { Failure(mark, 52); } }
    if (selected[1156]) { mark = body.GetPosition();
    try { body.Write(uint16(53)); body.Write(float(x.SpectatorCamAutoRadius)); }
    catch { Failure(mark, 53); } }
    if (selected[1157]) { mark = body.GetPosition();
    try { body.Write(uint16(54)); body.Write(int(x.SpectatorObserverMode)); }
    catch { Failure(mark, 54); } }
    if (selected[1158]) { mark = body.GetPosition();
    try { body.Write(uint16(55)); body.Write(uint(x.SpectatorAutoTarget.Value)); }
    catch { Failure(mark, 55); } }
    if (selected[1159]) { mark = body.GetPosition();
    try { body.Write(uint16(56)); body.Write(uint(x.SpectatorForcedTarget.Value)); }
    catch { Failure(mark, 56); } }
    if (selected[1160]) { mark = body.GetPosition();
    try { body.Write(uint16(57)); body.Write(int(x.SpectatorForcedClan)); }
    catch { Failure(mark, 57); } }
    if (selected[1161]) { mark = body.GetPosition();
    try { body.Write(uint16(58)); body.Write(int(x.MediaClipStyle)); }
    catch { Failure(mark, 58); } }
    if (selected[1162]) { mark = body.GetPosition();
    try { body.Write(uint16(59)); body.Write(int(x.UISequence_CutSceneStyle)); }
    catch { Failure(mark, 59); } }
    if (selected[1163]) { mark = body.GetPosition();
    try { body.Write(uint16(60)); body.Write(uint8(x.DisableZoomTransitions ? 1 : 0)); }
    catch { Failure(mark, 60); } }
    if (selected[1164]) { mark = body.GetPosition();
    try { body.Write(uint16(61)); body.Write(uint8(x.OverlayMute321Go ? 1 : 0)); }
    catch { Failure(mark, 61); } }
    if (selected[1165]) { mark = body.GetPosition();
    try { body.Write(uint16(62)); body.Write(uint8(x.CameraDisplay_IsActive ? 1 : 0)); }
    catch { Failure(mark, 62); } }
    if (selected[1166]) { mark = body.GetPosition();
    try { body.Write(uint16(63)); body.Write(uint8(x.DisplayControl_UseLiveCamera ? 1 : 0)); }
    catch { Failure(mark, 63); } }
    if (selected[1167]) { mark = body.GetPosition();
    try { body.Write(uint16(64)); body.Write(uint8(x.DisplayControl_UseEsportsProgrammation ? 1 : 0)); }
    catch { Failure(mark, 64); } }
    if (selected[1168]) { mark = body.GetPosition();
    try { body.Write(uint16(65)); body.Write(int(x.LabelsVisibility)); }
    catch { Failure(mark, 65); } }
    if (selected[1169]) { mark = body.GetPosition();
    try { body.Write(uint16(66)); body.Write(uint8(x.PlayerDisableFreeCam ? 1 : 0)); }
    catch { Failure(mark, 66); } }
    if (selected[227]) { try {
      if (results && path.StartsWith("GetApp().CurrentPlayground.UIConfigs[")) {
      uint n = x.UILayers.Length;
      if (n == 0) Section(39, path + ".UILayers", Empty);
      uint stop = 512;
      if (n > stop) Section(39, path + ".UILayers", Limit);
      for (uint i = 0; i < n && i < stop && !Full(); i++) {
        if (objects >= MaxObjects) { Section(39, path + ".UILayers", Limit); break; }
        try {
          Read_CGameUILayer(x.UILayers[i], path + ".UILayers" + "[" + i + "]", depth+1);
        } catch { Section(39, path + ".UILayers" + "[" + i + "]", Unreadable); }
      }
    }
    } catch { Section(39, path + ".UILayers", Unreadable); } }
  }

void Read_ISceneVis(ISceneVis@ x, const string &in path, uint depth) {
    if (!selected[282] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(94, path, Limit); return; }
    objects++;
    if (x is null) { Section(94, path, Missing); return; }
    Section(94, path);
    uint64 mark;
    if (selected[1170]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(float(x.CameraFarZ)); }
    catch { Failure(mark, 1); } }
    if (selected[1171]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); Vector(x.CameraClearColor); }
    catch { Failure(mark, 2); } }
  }

void Read_CGameCtnMediaClipPlayer(CGameCtnMediaClipPlayer@ x, const string &in path, uint depth) {
    if (!selected[284] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(96, path, Limit); return; }
    objects++;
    if (x is null) { Section(96, path, Missing); return; }
    Section(96, path);
    uint64 mark;
    if (selected[1172]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(uint(x.LocalPlayerEntityUId)); }
    catch { Failure(mark, 1); } }
    if (selected[286]) { try {
      Read_CGameCtnMediaClip(x.Clip, path + ".Clip", depth+1);
    } catch { Section(98, path + ".Clip", Unreadable); } }
  }

void Read_CGameCtnMediaClip(CGameCtnMediaClip@ x, const string &in path, uint depth) {
    if (!selected[286] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(98, path, Limit); return; }
    objects++;
    if (x is null) { Section(98, path, Missing); return; }
    Section(98, path);
    uint64 mark;
    if (selected[1173]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); if (!Wide(x.Name)) { Failure(mark, 1, Unsupported); } }
    catch { Failure(mark, 1); } }
    if (selected[1174]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(uint8(x.StopOnRespawn ? 1 : 0)); }
    catch { Failure(mark, 2); } }
    if (selected[1175]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(uint(x.LocalPlayerClipEntIndex)); }
    catch { Failure(mark, 3); } }
    if (selected[1176]) { mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(uint8(x.StopWhenRespawn ? 1 : 0)); }
    catch { Failure(mark, 4); } }
    if (selected[1177]) { mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(uint8(x.StopWhenLeave ? 1 : 0)); }
    catch { Failure(mark, 5); } }
    if (selected[1178]) { mark = body.GetPosition();
    try { body.Write(uint16(6)); body.Write(uint8(x.TriggersBeforeRaceStart ? 1 : 0)); }
    catch { Failure(mark, 6); } }
    if (selected[374]) { try {
      uint n = x.Tracks.Length;
      if (n == 0) Section(186, path + ".Tracks", Empty);
      uint stop = 512;
      if (n > stop) Section(186, path + ".Tracks", Limit);
      for (uint i = 0; i < n && i < stop && !Full(); i++) {
        if (objects >= MaxObjects) { Section(186, path + ".Tracks", Limit); break; }
        try {
          Read_CGameCtnMediaTrack(x.Tracks[i], path + ".Tracks" + "[" + i + "]", depth+1);
        } catch { Section(186, path + ".Tracks" + "[" + i + "]", Unreadable); }
      }
    } catch { Section(186, path + ".Tracks", Unreadable); } }
  }

void Read_CSmArenaScore(CSmArenaScore@ x, const string &in path, uint depth) {
    if (!selected[290] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(102, path, Limit); return; }
    objects++;
    if (x is null) { Section(102, path, Missing); return; }
    Section(102, path);
    uint64 mark;
    if (selected[1179]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(uint(x.TeamNum)); }
    catch { Failure(mark, 1); } }
    if (selected[1180]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(int(x.Points)); }
    catch { Failure(mark, 2); } }
    if (selected[1181]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(int(x.RoundPoints)); }
    catch { Failure(mark, 3); } }
    if (selected[1182]) { mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(uint(x.NbRespawnsRequested)); }
    catch { Failure(mark, 4); } }
    if (selected[1183]) { mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(uint(x.NbEliminationsInflicted)); }
    catch { Failure(mark, 5); } }
    if (selected[1184]) { mark = body.GetPosition();
    try { body.Write(uint16(6)); body.Write(uint(x.NbEliminationsTaken)); }
    catch { Failure(mark, 6); } }
    if (selected[1185]) { mark = body.GetPosition();
    try { body.Write(uint16(7)); body.Write(uint(x.DamageInflicted)); }
    catch { Failure(mark, 7); } }
    if (selected[1186]) { mark = body.GetPosition();
    try { body.Write(uint16(8)); body.Write(uint(x.DamageTaken)); }
    catch { Failure(mark, 8); } }
    if (selected[1187]) { mark = body.GetPosition();
    try { body.Write(uint16(9)); uint count = x.BestRaceTimes.Length;
      if (count > MaxItems) { Failure(mark, 9, Limit); }
      else {
        body.Write(count);
        for (uint j = 0; j < count && !Full(); j++) {
          body.Write(uint(x.BestRaceTimes[j]));
        }
      } }
    catch { Failure(mark, 9); } }
    if (selected[1188]) { mark = body.GetPosition();
    try { body.Write(uint16(10)); uint count = x.PrevRaceTimes.Length;
      if (count > MaxItems) { Failure(mark, 10, Limit); }
      else {
        body.Write(count);
        for (uint j = 0; j < count && !Full(); j++) {
          body.Write(uint(x.PrevRaceTimes[j]));
        }
      } }
    catch { Failure(mark, 10); } }
    if (selected[1189]) { mark = body.GetPosition();
    try { body.Write(uint16(11)); uint count = x.BestLapTimes.Length;
      if (count > MaxItems) { Failure(mark, 11, Limit); }
      else {
        body.Write(count);
        for (uint j = 0; j < count && !Full(); j++) {
          body.Write(uint(x.BestLapTimes[j]));
        }
      } }
    catch { Failure(mark, 11); } }
    if (selected[1190]) { mark = body.GetPosition();
    try { body.Write(uint16(12)); uint count = x.PrevLapTimes.Length;
      if (count > MaxItems) { Failure(mark, 12, Limit); }
      else {
        body.Write(count);
        for (uint j = 0; j < count && !Full(); j++) {
          body.Write(uint(x.PrevLapTimes[j]));
        }
      } }
    catch { Failure(mark, 12); } }
    if (selected[1191]) { mark = body.GetPosition();
    try { body.Write(uint16(13)); body.Write(uint(x.BestRaceNbRespawns)); }
    catch { Failure(mark, 13); } }
    if (selected[1192]) { mark = body.GetPosition();
    try { body.Write(uint16(14)); body.Write(uint(x.PrevRaceNbRespawns)); }
    catch { Failure(mark, 14); } }
    if (selected[1193]) { mark = body.GetPosition();
    try { body.Write(uint16(15)); body.Write(uint(x.NbEliminationsInflicted_Ed)); }
    catch { Failure(mark, 15); } }
    if (selected[1194]) { mark = body.GetPosition();
    try { body.Write(uint16(16)); body.Write(uint(x.NbEliminationsTaken_Ed)); }
    catch { Failure(mark, 16); } }
    if (selected[1195]) { mark = body.GetPosition();
    try { body.Write(uint16(17)); body.Write(uint(x.DamageInflicted_Ed)); }
    catch { Failure(mark, 17); } }
    if (selected[1196]) { mark = body.GetPosition();
    try { body.Write(uint16(18)); body.Write(uint(x.DamageTaken_Ed)); }
    catch { Failure(mark, 18); } }
  }

void Read_CTmRaceResultNod(CTmRaceResultNod@ x, const string &in path, uint depth) {
    if (!selected[292] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(104, path, Limit); return; }
    objects++;
    if (x is null) { Section(104, path, Missing); return; }
    Section(104, path);
    uint64 mark;
    if (selected[1197]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(uint(x.Time)); }
    catch { Failure(mark, 1); } }
    if (selected[1198]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(int(x.Score)); }
    catch { Failure(mark, 2); } }
    if (selected[1199]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(int(x.StuntsScore)); }
    catch { Failure(mark, 3); } }
    if (selected[1200]) { mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(uint(x.NbRespawns)); }
    catch { Failure(mark, 4); } }
    if (selected[1201]) { mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(uint(x.SpawnLandmarkId.Value)); }
    catch { Failure(mark, 5); } }
    if (selected[1202]) { mark = body.GetPosition();
    try { body.Write(uint16(6)); uint count = x.Checkpoints.Length;
      if (count > MaxItems) { Failure(mark, 6, Limit); }
      else {
        body.Write(count);
        for (uint j = 0; j < count && !Full(); j++) {
          body.Write(uint(x.Checkpoints[j]));
        }
      } }
    catch { Failure(mark, 6); } }
    if (selected[1203]) { mark = body.GetPosition();
    try { body.Write(uint16(7)); uint count = x.CheckpointLandmarkIds.Length;
      if (count > MaxItems) { Failure(mark, 7, Limit); }
      else {
        body.Write(count);
        for (uint j = 0; j < count && !Full(); j++) {
          body.Write(uint(x.CheckpointLandmarkIds[j].Value));
        }
      } }
    catch { Failure(mark, 7); } }
  }

void Read_CGamePlaygroundControlScores(CGamePlaygroundControlScores@ x, const string &in path, uint depth) {
    if (!selected[294] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(106, path, Limit); return; }
    objects++;
    if (x is null) { Section(106, path, Missing); return; }
    Section(106, path);
    uint64 mark;
    if (selected[1204]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(uint8(x.Rank ? 1 : 0)); }
    catch { Failure(mark, 1); } }
    if (selected[1205]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(uint8(x.IsLocalPlayer ? 1 : 0)); }
    catch { Failure(mark, 2); } }
    if (selected[1206]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(uint8(x.IsSpectator ? 1 : 0)); }
    catch { Failure(mark, 3); } }
    if (selected[1207]) { mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(uint8(x.Score ? 1 : 0)); }
    catch { Failure(mark, 4); } }
    if (selected[1208]) { mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(uint8(x.ScoreInc ? 1 : 0)); }
    catch { Failure(mark, 5); } }
    if (selected[1209]) { mark = body.GetPosition();
    try { body.Write(uint16(6)); body.Write(uint8(x.LapScore ? 1 : 0)); }
    catch { Failure(mark, 6); } }
    if (selected[1210]) { mark = body.GetPosition();
    try { body.Write(uint16(7)); body.Write(uint8(x.CupModeResult ? 1 : 0)); }
    catch { Failure(mark, 7); } }
    if (selected[1211]) { mark = body.GetPosition();
    try { body.Write(uint16(8)); body.Write(uint8(x.NotPlaying ? 1 : 0)); }
    catch { Failure(mark, 8); } }
    if (selected[1212]) { mark = body.GetPosition();
    try { body.Write(uint16(9)); body.Write(uint(x.Page)); }
    catch { Failure(mark, 9); } }
    if (selected[1213]) { mark = body.GetPosition();
    try { body.Write(uint16(10)); body.Write(uint(x.PageCount)); }
    catch { Failure(mark, 10); } }
    if (selected[1214]) { mark = body.GetPosition();
    try { body.Write(uint16(11)); body.Write(uint(x.ListLineCount)); }
    catch { Failure(mark, 11); } }
    if (selected[1215]) { mark = body.GetPosition();
    try { body.Write(uint16(12)); body.Write(uint(x.ListColumnCount)); }
    catch { Failure(mark, 12); } }
  }

void Read_CGameGhostScript(CGameGhostScript@ x, const string &in path, uint depth) {
    if (!selected[297] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(109, path, Limit); return; }
    objects++;
    if (x is null) { Section(109, path, Missing); return; }
    Section(109, path);
    uint64 mark;
    if (selected[1216]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(uint(x.Id.Value)); }
    catch { Failure(mark, 1); } }
    if (selected[1217]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); if (!Wide(x.Nickname)) { Failure(mark, 2, Unsupported); } }
    catch { Failure(mark, 2); } }
    if (selected[1218]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); Text(x.Trigram); }
    catch { Failure(mark, 3); } }
    if (selected[292]) { try {
      Read_CTmRaceResultNod(x.Result, path + ".Result", depth+1);
    } catch { Section(104, path + ".Result", Unreadable); } }
  }

void Read_CGameCtnGhost(CGameCtnGhost@ x, const string &in path, uint depth) {
    if (!selected[299] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(111, path, Limit); return; }
    objects++;
    if (x is null) { Section(111, path, Missing); return; }
    Section(111, path);
    uint64 mark;
    if (selected[1219]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(uint(x.Duration)); }
    catch { Failure(mark, 1); } }
    if (selected[1220]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(uint(x.Size)); }
    catch { Failure(mark, 2); } }
    if (selected[1221]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(uint(x.ModelIdentName.Value)); }
    catch { Failure(mark, 3); } }
    if (selected[1222]) { mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(int(x.ModelIdentCollection)); }
    catch { Failure(mark, 4); } }
    if (selected[1223]) { mark = body.GetPosition();
    try { body.Write(uint16(5)); Text(x.RecordingContext); }
    catch { Failure(mark, 5); } }
    if (selected[1224]) { mark = body.GetPosition();
    try { body.Write(uint16(6)); Vector(x.LightTrailColor); }
    catch { Failure(mark, 6); } }
    if (selected[1225]) { mark = body.GetPosition();
    try { body.Write(uint16(7)); body.Write(uint(x.RaceTime)); }
    catch { Failure(mark, 7); } }
    if (selected[1226]) { mark = body.GetPosition();
    try { body.Write(uint16(8)); body.Write(uint(x.NbRespawns)); }
    catch { Failure(mark, 8); } }
    if (selected[1227]) { mark = body.GetPosition();
    try { body.Write(uint16(9)); body.Write(uint(x.StuntsScore)); }
    catch { Failure(mark, 9); } }
    if (selected[1228]) { Skip(10, Unsupported); }
    if (selected[1229]) { mark = body.GetPosition();
    try { body.Write(uint16(11)); body.Write(uint(x.Validate_ChallengeUid.Value)); }
    catch { Failure(mark, 11); } }
    if (selected[1230]) { mark = body.GetPosition();
    try { body.Write(uint16(12)); Text(x.Validate_GameMode); }
    catch { Failure(mark, 12); } }
    if (selected[1231]) { mark = body.GetPosition();
    try { body.Write(uint16(13)); Text(x.Validate_TitleId); }
    catch { Failure(mark, 13); } }
    if (selected[1232]) { mark = body.GetPosition();
    try { body.Write(uint16(14)); if (!Wide(x.GhostNickname)) { Failure(mark, 14, Unsupported); } }
    catch { Failure(mark, 14); } }
    if (selected[1233]) { mark = body.GetPosition();
    try { body.Write(uint16(15)); body.Write(uint(x.Id.Value)); }
    catch { Failure(mark, 15); } }
    if (selected[1234]) { mark = body.GetPosition();
    try { body.Write(uint16(16)); Text(x.GhostTrigram); }
    catch { Failure(mark, 16); } }
  }

void Read_CGameCtnReplayRecord(CGameCtnReplayRecord@ x, const string &in path, uint depth) {
    if (!selected[301] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(113, path, Limit); return; }
    objects++;
    if (x is null) { Section(113, path, Missing); return; }
    Section(113, path);
    uint64 mark;
    if (selected[1235]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(uint(x.Duration)); }
    catch { Failure(mark, 1); } }
    if (selected[286]) { try {
      Read_CGameCtnMediaClip(x.Clip, path + ".Clip", depth+1);
    } catch { Section(98, path + ".Clip", Unreadable); } }
    if (selected[299]) { try {
      uint n = x.Ghosts.Length;
      if (n == 0) Section(111, path + ".Ghosts", Empty);
      uint stop = 512;
      if (n > stop) Section(111, path + ".Ghosts", Limit);
      for (uint i = 0; i < n && i < stop && !Full(); i++) {
        if (objects >= MaxObjects) { Section(111, path + ".Ghosts", Limit); break; }
        try {
          Read_CGameCtnGhost(x.Ghosts[i], path + ".Ghosts" + "[" + i + "]", depth+1);
        } catch { Section(111, path + ".Ghosts" + "[" + i + "]", Unreadable); }
      }
    } catch { Section(111, path + ".Ghosts", Unreadable); } }
    if (selected[304]) { try {
      Read_CGameCtnChallenge(x.Challenge, path + ".Challenge", depth+1);
    } catch { Section(116, path + ".Challenge", Unreadable); } }
  }

void Read_CGameCtnChallenge(CGameCtnChallenge@ x, const string &in path, uint depth) {
    if (!selected[304] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(116, path, Limit); return; }
    objects++;
    if (x is null) { Section(116, path, Missing); return; }
    Section(116, path);
    uint64 mark;
    if (selected[1236]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(uint(x.Id.Value)); }
    catch { Failure(mark, 1); } }
    if (selected[1237]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); Text(x.IdName); }
    catch { Failure(mark, 2); } }
    if (selected[1238]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); Text(x.EdChallengeId); }
    catch { Failure(mark, 3); } }
    if (selected[1239]) { mark = body.GetPosition();
    try { body.Write(uint16(4)); if (!Wide(x.MapName)) { Failure(mark, 4, Unsupported); } }
    catch { Failure(mark, 4); } }
    if (selected[1240]) { mark = body.GetPosition();
    try { body.Write(uint16(5)); Text(x.CollectionName); }
    catch { Failure(mark, 5); } }
    if (selected[1241]) { mark = body.GetPosition();
    try { body.Write(uint16(6)); Text(x.DecorationName); }
    catch { Failure(mark, 6); } }
    if (selected[1242]) { mark = body.GetPosition();
    try { body.Write(uint16(7)); if (!Wide(x.MapType)) { Failure(mark, 7, Unsupported); } }
    catch { Failure(mark, 7); } }
    if (selected[1243]) { mark = body.GetPosition();
    try { body.Write(uint16(8)); if (!Wide(x.MapStyle)) { Failure(mark, 8, Unsupported); } }
    catch { Failure(mark, 8); } }
    if (selected[1244]) { mark = body.GetPosition();
    try { body.Write(uint16(9)); body.Write(uint(x.TitleId.Value)); }
    catch { Failure(mark, 9); } }
    if (selected[1245]) { mark = body.GetPosition();
    try { body.Write(uint16(10)); body.Write(uint(x.TMObjective_AuthorTime)); }
    catch { Failure(mark, 10); } }
    if (selected[1246]) { mark = body.GetPosition();
    try { body.Write(uint16(11)); body.Write(uint(x.TMObjective_GoldTime)); }
    catch { Failure(mark, 11); } }
    if (selected[1247]) { mark = body.GetPosition();
    try { body.Write(uint16(12)); body.Write(uint(x.TMObjective_SilverTime)); }
    catch { Failure(mark, 12); } }
    if (selected[1248]) { mark = body.GetPosition();
    try { body.Write(uint16(13)); body.Write(uint(x.TMObjective_BronzeTime)); }
    catch { Failure(mark, 13); } }
    if (selected[1249]) { mark = body.GetPosition();
    try { body.Write(uint16(14)); body.Write(uint(x.TMObjective_NbLaps)); }
    catch { Failure(mark, 14); } }
    if (selected[1250]) { mark = body.GetPosition();
    try { body.Write(uint16(15)); body.Write(uint8(x.TMObjective_IsLapRace ? 1 : 0)); }
    catch { Failure(mark, 15); } }
    if (selected[1251]) { mark = body.GetPosition();
    try { body.Write(uint16(16)); if (!Wide(x.ObjectiveTextAuthor)) { Failure(mark, 16, Unsupported); } }
    catch { Failure(mark, 16); } }
    if (selected[1252]) { mark = body.GetPosition();
    try { body.Write(uint16(17)); if (!Wide(x.ObjectiveTextGold)) { Failure(mark, 17, Unsupported); } }
    catch { Failure(mark, 17); } }
    if (selected[1253]) { mark = body.GetPosition();
    try { body.Write(uint16(18)); if (!Wide(x.ObjectiveTextSilver)) { Failure(mark, 18, Unsupported); } }
    catch { Failure(mark, 18); } }
    if (selected[1254]) { mark = body.GetPosition();
    try { body.Write(uint16(19)); if (!Wide(x.ObjectiveTextBronze)) { Failure(mark, 19, Unsupported); } }
    catch { Failure(mark, 19); } }
    if (selected[1255]) { mark = body.GetPosition();
    try { body.Write(uint16(20)); body.Write(uint(x.CopperPrice)); }
    catch { Failure(mark, 20); } }
    if (selected[1256]) { mark = body.GetPosition();
    try { body.Write(uint16(21)); Vector(x.Size); }
    catch { Failure(mark, 21); } }
    if (selected[1257]) { mark = body.GetPosition();
    try { body.Write(uint16(22)); if (!Wide(x.MapTypeOrLegacyMode)) { Failure(mark, 22, Unsupported); } }
    catch { Failure(mark, 22); } }
    if (selected[1258]) { mark = body.GetPosition();
    try { body.Write(uint16(23)); body.Write(uint(x.VehicleName.Value)); }
    catch { Failure(mark, 23); } }
    if (selected[1259]) { mark = body.GetPosition();
    try { body.Write(uint16(24)); body.Write(int(x.VehicleCollection)); }
    catch { Failure(mark, 24); } }
    if (selected[1260]) { mark = body.GetPosition();
    try { body.Write(uint16(25)); body.Write(uint8(x.NeedUnlock ? 1 : 0)); }
    catch { Failure(mark, 25); } }
    if (selected[1261]) { mark = body.GetPosition();
    try { body.Write(uint16(26)); body.Write(int(x.Kind)); }
    catch { Failure(mark, 26); } }
    if (selected[1262]) { mark = body.GetPosition();
    try { body.Write(uint16(27)); body.Write(int(x.Difficulty)); }
    catch { Failure(mark, 27); } }
    if (selected[1263]) { mark = body.GetPosition();
    try { body.Write(uint16(28)); Vector(x.MapCoordTarget); }
    catch { Failure(mark, 28); } }
    if (selected[1264]) { mark = body.GetPosition();
    try { body.Write(uint16(29)); Vector(x.MapCoordOrigin); }
    catch { Failure(mark, 29); } }
    if (selected[1265]) { mark = body.GetPosition();
    try { body.Write(uint16(30)); body.Write(uint(x.VertexCount)); }
    catch { Failure(mark, 30); } }
    if (selected[1266]) { mark = body.GetPosition();
    try { body.Write(uint16(31)); body.Write(uint(x.DecoBaseHeightOffset)); }
    catch { Failure(mark, 31); } }
    if (selected[1267]) { mark = body.GetPosition();
    try { body.Write(uint16(32)); body.Write(uint8(x.HasCustomIntro ? 1 : 0)); }
    catch { Failure(mark, 32); } }
    if (selected[1268]) { mark = body.GetPosition();
    try { body.Write(uint16(33)); body.Write(uint8(x.HasCustomMusic ? 1 : 0)); }
    catch { Failure(mark, 33); } }
    if (selected[1269]) { mark = body.GetPosition();
    try { body.Write(uint16(34)); if (!Wide(x.VehicleCollection_Text)) { Failure(mark, 34, Unsupported); } }
    catch { Failure(mark, 34); } }
    if (selected[1270]) { mark = body.GetPosition();
    try { body.Write(uint16(35)); uint count = x.BotPathTypes.Length;
      if (count > MaxItems) { Failure(mark, 35, Limit); }
      else {
        body.Write(count);
        for (uint j = 0; j < count && !Full(); j++) {
          body.Write(int(x.BotPathTypes[j]));
        }
      } }
    catch { Failure(mark, 35); } }
    if (selected[1271]) { mark = body.GetPosition();
    try { body.Write(uint16(36)); body.Write(int(x.ColorPalette)); }
    catch { Failure(mark, 36); } }
    if (selected[1272]) { mark = body.GetPosition();
    try { body.Write(uint16(37)); body.Write(uint(x.ColorPaletteAsNat)); }
    catch { Failure(mark, 37); } }
    if (selected[286]) { try {
      Read_CGameCtnMediaClip(x.ClipIntro, path + ".ClipIntro", depth+1);
    } catch { Section(98, path + ".ClipIntro", Unreadable); } }
    if (selected[286]) { try {
      Read_CGameCtnMediaClip(x.ClipAmbiance, path + ".ClipAmbiance", depth+1);
    } catch { Section(98, path + ".ClipAmbiance", Unreadable); } }
    if (selected[306]) { try {
      Read_CGameCtnChallengeInfo(x.MapInfo, path + ".MapInfo", depth+1);
    } catch { Section(118, path + ".MapInfo", Unreadable); } }
    if (selected[308]) { try {
      if (((mapActive && mapOffset == 0) || path == "GetApp().RootMap")) {
      Read_CGameCtnChallengeParameters(x.ChallengeParameters, path + ".ChallengeParameters", depth+1);
    }
    } catch { Section(120, path + ".ChallengeParameters", Unreadable); } }
    if (selected[314]) { try {
      if (mapActive && mapOffset == 0) {
      Read_CGameCtnCollection(x.Collection, path + ".Collection", depth+1);
    }
    } catch { Section(126, path + ".Collection", Unreadable); } }
    if (selected[316]) { try {
      if (mapActive && mapOffset == 0) {
      Read_CGameCtnDecoration(x.Decoration, path + ".Decoration", depth+1);
    }
    } catch { Section(128, path + ".Decoration", Unreadable); } }
    if (selected[359]) { try {
      Read_CGameCtnMediaClipGroup(x.ClipGroupInGame, path + ".ClipGroupInGame", depth+1);
    } catch { Section(171, path + ".ClipGroupInGame", Unreadable); } }
    if (selected[359]) { try {
      Read_CGameCtnMediaClipGroup(x.ClipGroupEndRace, path + ".ClipGroupEndRace", depth+1);
    } catch { Section(171, path + ".ClipGroupEndRace", Unreadable); } }
    if (selected[320]) { try {
      if (mapActive && !setup) {
      uint n = x.Blocks.Length;
      if (n == 0) Section(132, path + ".Blocks", Empty);
      uint stop = mapOffset + MapChunk;
      if (n > stop) moreMap = true;
      for (uint i = mapOffset; i < n && i < stop && !Full(); i++) {
        if (objects >= MaxObjects) { Section(132, path + ".Blocks", Limit); break; }
        try {
          Read_CGameCtnBlock(x.Blocks[i], path + ".Blocks" + "[" + i + "]", depth+1);
        } catch { Section(132, path + ".Blocks" + "[" + i + "]", Unreadable); }
      }
    }
    } catch { Section(132, path + ".Blocks", Unreadable); } }
    if (selected[320]) { try {
      if (mapActive && !setup) {
      uint n = x.BakedBlocks.Length;
      if (n == 0) Section(132, path + ".BakedBlocks", Empty);
      uint stop = mapOffset + MapChunk;
      if (n > stop) moreMap = true;
      for (uint i = mapOffset; i < n && i < stop && !Full(); i++) {
        if (objects >= MaxObjects) { Section(132, path + ".BakedBlocks", Limit); break; }
        try {
          Read_CGameCtnBlock(x.BakedBlocks[i], path + ".BakedBlocks" + "[" + i + "]", depth+1);
        } catch { Section(132, path + ".BakedBlocks" + "[" + i + "]", Unreadable); }
      }
    }
    } catch { Section(132, path + ".BakedBlocks", Unreadable); } }
    if (selected[326]) { try {
      if (mapActive && !setup) {
      uint n = x.AnchoredObjects.Length;
      if (n == 0) Section(138, path + ".AnchoredObjects", Empty);
      uint stop = mapOffset + MapChunk;
      if (n > stop) moreMap = true;
      for (uint i = mapOffset; i < n && i < stop && !Full(); i++) {
        if (objects >= MaxObjects) { Section(138, path + ".AnchoredObjects", Limit); break; }
        try {
          Read_CGameCtnAnchoredObject(x.AnchoredObjects[i], path + ".AnchoredObjects" + "[" + i + "]", depth+1);
        } catch { Section(138, path + ".AnchoredObjects" + "[" + i + "]", Unreadable); }
      }
    }
    } catch { Section(138, path + ".AnchoredObjects", Unreadable); } }
    if (selected[333]) { try {
      if (mapActive && !setup) {
      uint n = x.CarMarksBuffer.Length;
      if (n == 0) Section(145, path + ".CarMarksBuffer", Empty);
      uint stop = mapOffset + MapChunk;
      if (n > stop) moreMap = true;
      for (uint i = mapOffset; i < n && i < stop && !Full(); i++) {
        if (objects >= MaxObjects) { Section(145, path + ".CarMarksBuffer", Limit); break; }
        try {
          Read_CSceneVehicleCarMarksSamples(x.CarMarksBuffer[i], path + ".CarMarksBuffer" + "[" + i + "]", depth+1);
        } catch { Section(145, path + ".CarMarksBuffer" + "[" + i + "]", Unreadable); }
      }
    }
    } catch { Section(145, path + ".CarMarksBuffer", Unreadable); } }
  }

void Read_CGameCtnChallengeInfo(CGameCtnChallengeInfo@ x, const string &in path, uint depth) {
    if (!selected[306] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(118, path, Limit); return; }
    objects++;
    if (x is null) { Section(118, path, Missing); return; }
    Section(118, path);
    uint64 mark;
    if (selected[1273]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); Text(x.MapUid); }
    catch { Failure(mark, 1); } }
    if (selected[1274]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); if (!Wide(x.Name)) { Failure(mark, 2, Unsupported); } }
    catch { Failure(mark, 2); } }
    if (selected[1275]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); if (!Wide(x.NameForUi)) { Failure(mark, 3, Unsupported); } }
    catch { Failure(mark, 3); } }
    if (selected[1276]) { mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(uint(x.CopperPrice)); }
    catch { Failure(mark, 4); } }
    if (selected[1277]) { mark = body.GetPosition();
    try { body.Write(uint16(5)); Text(x.CollectionName); }
    catch { Failure(mark, 5); } }
    if (selected[1278]) { mark = body.GetPosition();
    try { body.Write(uint16(6)); if (!Wide(x.MapType)) { Failure(mark, 6, Unsupported); } }
    catch { Failure(mark, 6); } }
    if (selected[1279]) { mark = body.GetPosition();
    try { body.Write(uint16(7)); if (!Wide(x.MapStyle)) { Failure(mark, 7, Unsupported); } }
    catch { Failure(mark, 7); } }
    if (selected[1280]) { mark = body.GetPosition();
    try { body.Write(uint16(8)); body.Write(uint8(x.IsPlayable ? 1 : 0)); }
    catch { Failure(mark, 8); } }
    if (selected[1281]) { mark = body.GetPosition();
    try { body.Write(uint16(9)); body.Write(uint(x.TMObjective_AuthorTime)); }
    catch { Failure(mark, 9); } }
    if (selected[1282]) { mark = body.GetPosition();
    try { body.Write(uint16(10)); body.Write(uint(x.TMObjective_GoldTime)); }
    catch { Failure(mark, 10); } }
    if (selected[1283]) { mark = body.GetPosition();
    try { body.Write(uint16(11)); body.Write(uint(x.TMObjective_SilverTime)); }
    catch { Failure(mark, 11); } }
    if (selected[1284]) { mark = body.GetPosition();
    try { body.Write(uint16(12)); body.Write(uint(x.TMObjective_BronzeTime)); }
    catch { Failure(mark, 12); } }
    if (selected[1285]) { mark = body.GetPosition();
    try { body.Write(uint16(13)); body.Write(uint(x.TMObjective_NbLaps)); }
    catch { Failure(mark, 13); } }
    if (selected[1286]) { mark = body.GetPosition();
    try { body.Write(uint16(14)); body.Write(uint8(x.TMObjective_IsLapRace ? 1 : 0)); }
    catch { Failure(mark, 14); } }
    if (selected[1287]) { mark = body.GetPosition();
    try { body.Write(uint16(15)); body.Write(uint(x.TMObjective_NbClones)); }
    catch { Failure(mark, 15); } }
    if (selected[1288]) { mark = body.GetPosition();
    try { body.Write(uint16(16)); Vector(x.MapCoordOrigin); }
    catch { Failure(mark, 16); } }
    if (selected[1289]) { mark = body.GetPosition();
    try { body.Write(uint16(17)); Vector(x.MapCoordTarget); }
    catch { Failure(mark, 17); } }
    if (selected[1290]) { mark = body.GetPosition();
    try { body.Write(uint16(18)); body.Write(int(x.Kind)); }
    catch { Failure(mark, 18); } }
    if (selected[1291]) { mark = body.GetPosition();
    try { body.Write(uint16(19)); body.Write(uint8(x.LapRace ? 1 : 0)); }
    catch { Failure(mark, 19); } }
    if (selected[1292]) { mark = body.GetPosition();
    try { body.Write(uint16(20)); body.Write(uint8(x.Selected ? 1 : 0)); }
    catch { Failure(mark, 20); } }
    if (selected[1293]) { mark = body.GetPosition();
    try { body.Write(uint16(21)); body.Write(uint8(x.CreatedWithSimpleEditor ? 1 : 0)); }
    catch { Failure(mark, 21); } }
    if (selected[1294]) { mark = body.GetPosition();
    try { body.Write(uint16(22)); body.Write(uint8(x.CreatedWithPartyEditor ? 1 : 0)); }
    catch { Failure(mark, 22); } }
    if (selected[1295]) { mark = body.GetPosition();
    try { body.Write(uint16(23)); body.Write(uint8(x.CreatedWithGamepadEditor ? 1 : 0)); }
    catch { Failure(mark, 23); } }
  }

void Read_CGameCtnChallengeParameters(CGameCtnChallengeParameters@ x, const string &in path, uint depth) {
    if (!selected[308] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(120, path, Limit); return; }
    objects++;
    if (x is null) { Section(120, path, Missing); return; }
    Section(120, path);
    uint64 mark;
    if (selected[1296]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(uint(x.AuthorScore)); }
    catch { Failure(mark, 1); } }
    if (selected[1297]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(uint(x.AuthorTime)); }
    catch { Failure(mark, 2); } }
    if (selected[1298]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(uint(x.GoldTime)); }
    catch { Failure(mark, 3); } }
    if (selected[1299]) { mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(uint(x.SilverTime)); }
    catch { Failure(mark, 4); } }
    if (selected[1300]) { mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(uint(x.BronzeTime)); }
    catch { Failure(mark, 5); } }
    if (selected[1301]) { mark = body.GetPosition();
    try { body.Write(uint16(6)); if (!Wide(x.MapType)) { Failure(mark, 6, Unsupported); } }
    catch { Failure(mark, 6); } }
    if (selected[1302]) { mark = body.GetPosition();
    try { body.Write(uint16(7)); if (!Wide(x.MapStyle)) { Failure(mark, 7, Unsupported); } }
    catch { Failure(mark, 7); } }
    if (selected[1303]) { mark = body.GetPosition();
    try { body.Write(uint16(8)); if (!Wide(x.Type)) { Failure(mark, 8, Unsupported); } }
    catch { Failure(mark, 8); } }
    if (selected[1304]) { mark = body.GetPosition();
    try { body.Write(uint16(9)); if (!Wide(x.Style)) { Failure(mark, 9, Unsupported); } }
    catch { Failure(mark, 9); } }
    if (selected[1305]) { mark = body.GetPosition();
    try { body.Write(uint16(10)); body.Write(uint8(x.IsValidatedForScriptModes ? 1 : 0)); }
    catch { Failure(mark, 10); } }
    if (selected[299]) { try {
      Read_CGameCtnGhost(x.RaceValidateGhost, path + ".RaceValidateGhost", depth+1);
    } catch { Section(111, path + ".RaceValidateGhost", Unreadable); } }
  }

void Read_CGameCtnCampaign(CGameCtnCampaign@ x, const string &in path, uint depth) {
    if (!selected[310] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(122, path, Limit); return; }
    objects++;
    if (x is null) { Section(122, path, Missing); return; }
    Section(122, path);
    uint64 mark;
    if (selected[1306]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); Text(x.CampaignId); }
    catch { Failure(mark, 1); } }
    if (selected[1307]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(uint(x.CollectionId.Value)); }
    catch { Failure(mark, 2); } }
    if (selected[1308]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(uint(x.IconId.Value)); }
    catch { Failure(mark, 3); } }
    if (selected[1309]) { mark = body.GetPosition();
    try { body.Write(uint16(4)); if (!Wide(x.Name)) { Failure(mark, 4, Unsupported); } }
    catch { Failure(mark, 4); } }
    if (selected[1310]) { mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(int(x.Type)); }
    catch { Failure(mark, 5); } }
    if (selected[1311]) { mark = body.GetPosition();
    try { body.Write(uint16(6)); body.Write(uint(x.Index)); }
    catch { Failure(mark, 6); } }
    if (selected[1312]) { mark = body.GetPosition();
    try { body.Write(uint16(7)); body.Write(int(x.UnlockType)); }
    catch { Failure(mark, 7); } }
    if (selected[1313]) { mark = body.GetPosition();
    try { body.Write(uint16(8)); body.Write(int(x.RequiredPlayersCount)); }
    catch { Failure(mark, 8); } }
    if (selected[1314]) { mark = body.GetPosition();
    try { body.Write(uint16(9)); if (!Wide(x.UnlockedByCampaign)) { Failure(mark, 9, Unsupported); } }
    catch { Failure(mark, 9); } }
    if (selected[1315]) { mark = body.GetPosition();
    try { body.Write(uint16(10)); if (!Wide(x.ModeScriptName)) { Failure(mark, 10, Unsupported); } }
    catch { Failure(mark, 10); } }
    if (selected[1316]) { mark = body.GetPosition();
    try { body.Write(uint16(11)); Text(x.ScoreContext); }
    catch { Failure(mark, 11); } }
    if (selected[1317]) { mark = body.GetPosition();
    try { body.Write(uint16(12)); body.Write(uint8(x.OfficialRecordEnabled ? 1 : 0)); }
    catch { Failure(mark, 12); } }
    if (selected[1318]) { mark = body.GetPosition();
    try { body.Write(uint16(13)); body.Write(uint(x.GetMapGroupCount())); }
    catch { Failure(mark, 13); } }
    if (selected[312]) { try {
      if (mapActive && !setup) {
      uint n = x.MapGroups.Length;
      if (n == 0) Section(124, path + ".MapGroups", Empty);
      uint stop = mapOffset + MapChunk;
      if (n > stop) moreMap = true;
      for (uint i = mapOffset; i < n && i < stop && !Full(); i++) {
        if (objects >= MaxObjects) { Section(124, path + ".MapGroups", Limit); break; }
        try {
          Read_CGameCtnChallengeGroup(x.MapGroups[i], path + ".MapGroups" + "[" + i + "]", depth+1);
        } catch { Section(124, path + ".MapGroups" + "[" + i + "]", Unreadable); }
      }
    }
    } catch { Section(124, path + ".MapGroups", Unreadable); } }
  }

void Read_CGameCtnChallengeGroup(CGameCtnChallengeGroup@ x, const string &in path, uint depth) {
    if (!selected[312] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(124, path, Limit); return; }
    objects++;
    if (x is null) { Section(124, path, Missing); return; }
    Section(124, path);
    uint64 mark;
    if (selected[1319]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); if (!Wide(x.Name)) { Failure(mark, 1, Unsupported); } }
    catch { Failure(mark, 1); } }
  }

void Read_CGameCtnCollection(CGameCtnCollection@ x, const string &in path, uint depth) {
    if (!selected[314] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(126, path, Limit); return; }
    objects++;
    if (x is null) { Section(126, path, Missing); return; }
    Section(126, path);
    uint64 mark;
    if (selected[1320]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(int(x.CollectionId)); }
    catch { Failure(mark, 1); } }
    if (selected[1321]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); if (!Wide(x.DisplayName)) { Failure(mark, 2, Unsupported); } }
    catch { Failure(mark, 2); } }
    if (selected[1322]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(float(x.SquareSize)); }
    catch { Failure(mark, 3); } }
    if (selected[1323]) { mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(float(x.SquareHeight)); }
    catch { Failure(mark, 4); } }
    if (selected[1324]) { mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(float(x.BoardSquareHeight)); }
    catch { Failure(mark, 5); } }
    if (selected[1325]) { mark = body.GetPosition();
    try { body.Write(uint16(6)); body.Write(float(x.BoardSquareBorder)); }
    catch { Failure(mark, 6); } }
    if (selected[1326]) { mark = body.GetPosition();
    try { body.Write(uint16(7)); body.Write(float(x.TerrainHeightOffset)); }
    catch { Failure(mark, 7); } }
    if (selected[1327]) { mark = body.GetPosition();
    try { body.Write(uint16(8)); body.Write(uint8(x.IsWaterMultiHeight ? 1 : 0)); }
    catch { Failure(mark, 8); } }
    if (selected[1328]) { mark = body.GetPosition();
    try { body.Write(uint16(9)); body.Write(float(x.CameraMinHeight)); }
    catch { Failure(mark, 9); } }
    if (selected[1329]) { mark = body.GetPosition();
    try { body.Write(uint16(10)); body.Write(uint(x.VehicleName.Value)); }
    catch { Failure(mark, 10); } }
    if (selected[1330]) { mark = body.GetPosition();
    try { body.Write(uint16(11)); body.Write(int(x.VehicleCollection)); }
    catch { Failure(mark, 11); } }
    if (selected[1331]) { mark = body.GetPosition();
    try { body.Write(uint16(12)); if (!Wide(x.CollectionId_Text)) { Failure(mark, 12, Unsupported); } }
    catch { Failure(mark, 12); } }
    if (selected[1332]) { mark = body.GetPosition();
    try { body.Write(uint16(13)); if (!Wide(x.VehicleCollection_Text)) { Failure(mark, 13, Unsupported); } }
    catch { Failure(mark, 13); } }
    if (selected[1333]) { mark = body.GetPosition();
    try { body.Write(uint16(14)); body.Write(uint(x.VehicleTransform_CarSnow_Name.Value)); }
    catch { Failure(mark, 14); } }
    if (selected[1334]) { mark = body.GetPosition();
    try { body.Write(uint16(15)); body.Write(int(x.VehicleTransform_CarSnow_Collection)); }
    catch { Failure(mark, 15); } }
    if (selected[1335]) { mark = body.GetPosition();
    try { body.Write(uint16(16)); body.Write(uint(x.VehicleTransform_CarRally_Name.Value)); }
    catch { Failure(mark, 16); } }
    if (selected[1336]) { mark = body.GetPosition();
    try { body.Write(uint16(17)); body.Write(int(x.VehicleTransform_CarRally_Collection)); }
    catch { Failure(mark, 17); } }
    if (selected[1337]) { mark = body.GetPosition();
    try { body.Write(uint16(18)); body.Write(uint(x.VehicleTransform_CarDesert_Name.Value)); }
    catch { Failure(mark, 18); } }
    if (selected[1338]) { mark = body.GetPosition();
    try { body.Write(uint16(19)); body.Write(int(x.VehicleTransform_CarDesert_Collection)); }
    catch { Failure(mark, 19); } }
  }

void Read_CGameCtnDecoration(CGameCtnDecoration@ x, const string &in path, uint depth) {
    if (!selected[316] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(128, path, Limit); return; }
    objects++;
    if (x is null) { Section(128, path, Missing); return; }
    Section(128, path);
    uint64 mark;
    if (selected[1339]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); Text(x.IdName); }
    catch { Failure(mark, 1); } }
    if (selected[1340]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); if (!Wide(x.Name)) { Failure(mark, 2, Unsupported); } }
    catch { Failure(mark, 2); } }
    if (selected[1341]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(uint8(x.IsWaterOutsidePlayField ? 1 : 0)); }
    catch { Failure(mark, 3); } }
    if (selected[1342]) { mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(uint(x.DecorationZoneFrontierId.Value)); }
    catch { Failure(mark, 4); } }
    if (selected[1343]) { mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(int(x.CollectionId)); }
    catch { Failure(mark, 5); } }
    if (selected[318]) { try {
      if (mapActive && mapOffset == 0) {
      Read_CGameCtnDecorationMood(x.DecoMood, path + ".DecoMood", depth+1);
    }
    } catch { Section(130, path + ".DecoMood", Unreadable); } }
  }

void Read_CGameCtnDecorationMood(CGameCtnDecorationMood@ x, const string &in path, uint depth) {
    if (!selected[318] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(130, path, Limit); return; }
    objects++;
    if (x is null) { Section(130, path, Missing); return; }
    Section(130, path);
    uint64 mark;
    if (selected[1344]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); Text(x.IdName); }
    catch { Failure(mark, 1); } }
    if (selected[1345]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(float(x.Latitude)); }
    catch { Failure(mark, 2); } }
    if (selected[1346]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(float(x.Longitude)); }
    catch { Failure(mark, 3); } }
    if (selected[1347]) { mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(float(x.DeltaGMT)); }
    catch { Failure(mark, 4); } }
    if (selected[1348]) { mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(float(x.SunMoonIntensity)); }
    catch { Failure(mark, 5); } }
    if (selected[1349]) { mark = body.GetPosition();
    try { body.Write(uint16(6)); Text(x.TimeSunRise); }
    catch { Failure(mark, 6); } }
    if (selected[1350]) { mark = body.GetPosition();
    try { body.Write(uint16(7)); Text(x.TimeSunFall); }
    catch { Failure(mark, 7); } }
    if (selected[1351]) { mark = body.GetPosition();
    try { body.Write(uint16(8)); body.Write(uint8(x.EnableStars ? 1 : 0)); }
    catch { Failure(mark, 8); } }
  }

void Read_CGameCtnBlock(CGameCtnBlock@ x, const string &in path, uint depth) {
    if (!selected[320] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(132, path, Limit); return; }
    objects++;
    if (x is null) { Section(132, path, Missing); return; }
    Section(132, path);
    uint64 mark;
    if (selected[1352]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); Text(x.IdName); }
    catch { Failure(mark, 1); } }
    if (selected[1353]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(uint(x.DescId.Value)); }
    catch { Failure(mark, 2); } }
    if (selected[1354]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(int(x.CollectionId)); }
    catch { Failure(mark, 3); } }
    if (selected[1355]) { mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(uint(x.CoordX)); }
    catch { Failure(mark, 4); } }
    if (selected[1356]) { mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(uint(x.CoordY)); }
    catch { Failure(mark, 5); } }
    if (selected[1357]) { mark = body.GetPosition();
    try { body.Write(uint16(6)); body.Write(uint(x.CoordZ)); }
    catch { Failure(mark, 6); } }
    if (selected[1358]) { mark = body.GetPosition();
    try { body.Write(uint16(7)); Vector(x.Coord); }
    catch { Failure(mark, 7); } }
    if (selected[1359]) { mark = body.GetPosition();
    try { body.Write(uint16(8)); body.Write(int(x.Dir)); }
    catch { Failure(mark, 8); } }
    if (selected[1360]) { mark = body.GetPosition();
    try { body.Write(uint16(9)); body.Write(int(x.Direction)); }
    catch { Failure(mark, 9); } }
    if (selected[1361]) { mark = body.GetPosition();
    try { body.Write(uint16(10)); body.Write(uint(x.MobilIndex)); }
    catch { Failure(mark, 10); } }
    if (selected[1362]) { mark = body.GetPosition();
    try { body.Write(uint16(11)); body.Write(uint8(x.CanHaveAnchor ? 1 : 0)); }
    catch { Failure(mark, 11); } }
    if (selected[1363]) { mark = body.GetPosition();
    try { body.Write(uint16(12)); if (!Wide(x.CollectionId_Text)) { Failure(mark, 12, Unsupported); } }
    catch { Failure(mark, 12); } }
    if (selected[1364]) { mark = body.GetPosition();
    try { body.Write(uint16(13)); body.Write(int(x.BlockDir)); }
    catch { Failure(mark, 13); } }
    if (selected[1365]) { mark = body.GetPosition();
    try { body.Write(uint16(14)); body.Write(uint8(x.IsGround ? 1 : 0)); }
    catch { Failure(mark, 14); } }
    if (selected[1366]) { mark = body.GetPosition();
    try { body.Write(uint16(15)); body.Write(uint(x.BlockInfoVariantIndex)); }
    catch { Failure(mark, 15); } }
    if (selected[1367]) { mark = body.GetPosition();
    try { body.Write(uint16(16)); body.Write(uint(x.MobilVariantIndex)); }
    catch { Failure(mark, 16); } }
    if (selected[1368]) { mark = body.GetPosition();
    try { body.Write(uint16(17)); body.Write(int(x.MapElemColor)); }
    catch { Failure(mark, 17); } }
    if (selected[1369]) { mark = body.GetPosition();
    try { body.Write(uint16(18)); body.Write(int(x.MapElemLmQuality)); }
    catch { Failure(mark, 18); } }
    if (selected[1370]) { mark = body.GetPosition();
    try { body.Write(uint16(19)); body.Write(uint8(x.IsGhostBlock() ? 1 : 0)); }
    catch { Failure(mark, 19); } }
    if (selected[322]) { try {
      Read_CGameCtnBlockInfo(x.BlockInfo, path + ".BlockInfo", depth+1);
    } catch { Section(134, path + ".BlockInfo", Unreadable); } }
    if (selected[322]) { try {
      Read_CGameCtnBlockInfo(x.BlockModel, path + ".BlockModel", depth+1);
    } catch { Section(134, path + ".BlockModel", Unreadable); } }
    if (selected[324]) { try {
      uint n = x.BlockUnits.Length;
      if (n == 0) Section(136, path + ".BlockUnits", Empty);
      uint stop = 512;
      if (n > stop) Section(136, path + ".BlockUnits", Limit);
      for (uint i = 0; i < n && i < stop && !Full(); i++) {
        if (objects >= MaxObjects) { Section(136, path + ".BlockUnits", Limit); break; }
        try {
          Read_CGameCtnBlockUnit(x.BlockUnits[i], path + ".BlockUnits" + "[" + i + "]", depth+1);
        } catch { Section(136, path + ".BlockUnits" + "[" + i + "]", Unreadable); }
      }
    } catch { Section(136, path + ".BlockUnits", Unreadable); } }
    if (selected[324]) { try {
      uint n = x.BlockUnitsE.Length;
      if (n == 0) Section(136, path + ".BlockUnitsE", Empty);
      uint stop = 512;
      if (n > stop) Section(136, path + ".BlockUnitsE", Limit);
      for (uint i = 0; i < n && i < stop && !Full(); i++) {
        if (objects >= MaxObjects) { Section(136, path + ".BlockUnitsE", Limit); break; }
        try {
          Read_CGameCtnBlockUnit(x.BlockUnitsE[i], path + ".BlockUnitsE" + "[" + i + "]", depth+1);
        } catch { Section(136, path + ".BlockUnitsE" + "[" + i + "]", Unreadable); }
      }
    } catch { Section(136, path + ".BlockUnitsE", Unreadable); } }
    if (selected[330]) { try {
      Read_CGameWaypointSpecialProperty(x.WaypointSpecialProperty, path + ".WaypointSpecialProperty", depth+1);
    } catch { Section(142, path + ".WaypointSpecialProperty", Unreadable); } }
  }

void Read_CGameCtnBlockInfo(CGameCtnBlockInfo@ x, const string &in path, uint depth) {
    if (!selected[322] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(134, path, Limit); return; }
    objects++;
    if (x is null) { Section(134, path, Missing); return; }
    Section(134, path);
    uint64 mark;
    if (selected[1371]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); Text(x.IdName); }
    catch { Failure(mark, 1); } }
    if (selected[1372]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); if (!Wide(x.NameE)) { Failure(mark, 2, Unsupported); } }
    catch { Failure(mark, 2); } }
    if (selected[1373]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(int(x.EdWaypointType)); }
    catch { Failure(mark, 3); } }
    if (selected[1374]) { mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(int(x.BaseType)); }
    catch { Failure(mark, 4); } }
    if (selected[1375]) { mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(int(x.Dir)); }
    catch { Failure(mark, 5); } }
    if (selected[1376]) { mark = body.GetPosition();
    try { body.Write(uint16(6)); body.Write(uint8(x.EdNoRespawn ? 1 : 0)); }
    catch { Failure(mark, 6); } }
    if (selected[1377]) { mark = body.GetPosition();
    try { body.Write(uint16(7)); body.Write(uint8(x.IsRoad ? 1 : 0)); }
    catch { Failure(mark, 7); } }
    if (selected[1378]) { mark = body.GetPosition();
    try { body.Write(uint16(8)); body.Write(uint8(x.IsTerrain ? 1 : 0)); }
    catch { Failure(mark, 8); } }
    if (selected[1379]) { mark = body.GetPosition();
    try { body.Write(uint16(9)); body.Write(uint8(x.IsPodium ? 1 : 0)); }
    catch { Failure(mark, 9); } }
    if (selected[1380]) { mark = body.GetPosition();
    try { body.Write(uint16(10)); body.Write(int(x.WaypointType)); }
    catch { Failure(mark, 10); } }
    if (selected[1381]) { mark = body.GetPosition();
    try { body.Write(uint16(11)); body.Write(int(x.WayPointType)); }
    catch { Failure(mark, 11); } }
    if (selected[1382]) { mark = body.GetPosition();
    try { body.Write(uint16(12)); body.Write(uint8(x.NoRespawn ? 1 : 0)); }
    catch { Failure(mark, 12); } }
    if (selected[1383]) { mark = body.GetPosition();
    try { body.Write(uint16(13)); body.Write(uint8(x.IsPillar ? 1 : 0)); }
    catch { Failure(mark, 13); } }
    if (selected[1384]) { mark = body.GetPosition();
    try { body.Write(uint16(14)); body.Write(uint(x.SymmetricalBlockInfoId.Value)); }
    catch { Failure(mark, 14); } }
    if (selected[1385]) { mark = body.GetPosition();
    try { body.Write(uint16(15)); body.Write(int(x.CollectionId)); }
    catch { Failure(mark, 15); } }
    if (selected[1386]) { mark = body.GetPosition();
    try { body.Write(uint16(16)); body.Write(uint8(x.IsMultiHeightPillarOrVFC ? 1 : 0)); }
    catch { Failure(mark, 16); } }
    if (selected[1387]) { mark = body.GetPosition();
    try { body.Write(uint16(17)); body.Write(uint8(x.IsClip ? 1 : 0)); }
    catch { Failure(mark, 17); } }
    if (selected[1388]) { mark = body.GetPosition();
    try { body.Write(uint16(18)); if (!Wide(x.CollectionId_Text)) { Failure(mark, 18, Unsupported); } }
    catch { Failure(mark, 18); } }
  }

void Read_CGameCtnBlockUnit(CGameCtnBlockUnit@ x, const string &in path, uint depth) {
    if (!selected[324] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(136, path, Limit); return; }
    objects++;
    if (x is null) { Section(136, path, Missing); return; }
    Section(136, path);
    uint64 mark;
    if (selected[1389]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(uint(x.PlacePylons)); }
    catch { Failure(mark, 1); } }
    if (selected[1390]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(uint(x.AcceptPylons)); }
    catch { Failure(mark, 2); } }
    if (selected[1391]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); Vector(x.Offset); }
    catch { Failure(mark, 3); } }
    if (selected[1392]) { mark = body.GetPosition();
    try { body.Write(uint16(4)); Vector(x.AbsoluteOffset); }
    catch { Failure(mark, 4); } }
  }

void Read_CGameCtnAnchoredObject(CGameCtnAnchoredObject@ x, const string &in path, uint depth) {
    if (!selected[326] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(138, path, Limit); return; }
    objects++;
    if (x is null) { Section(138, path, Missing); return; }
    Section(138, path);
    uint64 mark;
    if (selected[1393]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); Vector(x.BlockUnitCoord); }
    catch { Failure(mark, 1); } }
    if (selected[1394]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(uint(x.AnchorTreeId.Value)); }
    catch { Failure(mark, 2); } }
    if (selected[1395]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); Vector(x.AbsolutePositionInMap); }
    catch { Failure(mark, 3); } }
    if (selected[1396]) { mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(float(x.Yaw)); }
    catch { Failure(mark, 4); } }
    if (selected[1397]) { mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(float(x.Pitch)); }
    catch { Failure(mark, 5); } }
    if (selected[1398]) { mark = body.GetPosition();
    try { body.Write(uint16(6)); body.Write(float(x.Roll)); }
    catch { Failure(mark, 6); } }
    if (selected[1399]) { mark = body.GetPosition();
    try { body.Write(uint16(7)); body.Write(uint8(x.IsFlying ? 1 : 0)); }
    catch { Failure(mark, 7); } }
    if (selected[1400]) { mark = body.GetPosition();
    try { body.Write(uint16(8)); body.Write(uint8(x.IsAutoPiloted ? 1 : 0)); }
    catch { Failure(mark, 8); } }
    if (selected[1401]) { mark = body.GetPosition();
    try { body.Write(uint16(9)); body.Write(float(x.Scale)); }
    catch { Failure(mark, 9); } }
    if (selected[1402]) { mark = body.GetPosition();
    try { body.Write(uint16(10)); body.Write(uint(x.IVariant)); }
    catch { Failure(mark, 10); } }
    if (selected[1403]) { mark = body.GetPosition();
    try { body.Write(uint16(11)); body.Write(int(x.MapElemColor)); }
    catch { Failure(mark, 11); } }
    if (selected[1404]) { mark = body.GetPosition();
    try { body.Write(uint16(12)); body.Write(int(x.AnimPhaseOffset)); }
    catch { Failure(mark, 12); } }
    if (selected[1405]) { mark = body.GetPosition();
    try { body.Write(uint16(13)); body.Write(int(x.MapElemLmQuality)); }
    catch { Failure(mark, 13); } }
    if (selected[1406]) { mark = body.GetPosition();
    try { body.Write(uint16(14)); body.Write(uint8(x.IsLocationInitialised ? 1 : 0)); }
    catch { Failure(mark, 14); } }
    if (selected[1407]) { mark = body.GetPosition();
    try { body.Write(uint16(15)); Vector(x.BlockLocation); }
    catch { Failure(mark, 15); } }
    if (selected[1408]) { mark = body.GetPosition();
    try { body.Write(uint16(16)); Vector(x.LocationInBlock); }
    catch { Failure(mark, 16); } }
    if (selected[328]) { try {
      Read_CGameItemModel(x.ItemModel, path + ".ItemModel", depth+1);
    } catch { Section(140, path + ".ItemModel", Unreadable); } }
    if (selected[330]) { try {
      Read_CGameWaypointSpecialProperty(x.WaypointSpecialProperty, path + ".WaypointSpecialProperty", depth+1);
    } catch { Section(142, path + ".WaypointSpecialProperty", Unreadable); } }
  }

void Read_CGameItemModel(CGameItemModel@ x, const string &in path, uint depth) {
    if (!selected[328] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(140, path, Limit); return; }
    objects++;
    if (x is null) { Section(140, path, Missing); return; }
    Section(140, path);
    uint64 mark;
    if (selected[1409]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); Text(x.IdName); }
    catch { Failure(mark, 1); } }
    if (selected[1410]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); if (!Wide(x.NameE)) { Failure(mark, 2, Unsupported); } }
    catch { Failure(mark, 2); } }
    if (selected[1411]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(int(x.ItemTypeE)); }
    catch { Failure(mark, 3); } }
    if (selected[1412]) { mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(int(x.CollectionId)); }
    catch { Failure(mark, 4); } }
    if (selected[1413]) { mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(uint8(x.HasPath ? 1 : 0)); }
    catch { Failure(mark, 5); } }
    if (selected[1414]) { mark = body.GetPosition();
    try { body.Write(uint16(6)); body.Write(uint8(x.CanFly ? 1 : 0)); }
    catch { Failure(mark, 6); } }
    if (selected[1415]) { mark = body.GetPosition();
    try { body.Write(uint16(7)); body.Write(int(x.DefaultCam)); }
    catch { Failure(mark, 7); } }
    if (selected[1416]) { mark = body.GetPosition();
    try { body.Write(uint16(8)); body.Write(int(x.WaypointType)); }
    catch { Failure(mark, 8); } }
    if (selected[1417]) { mark = body.GetPosition();
    try { body.Write(uint16(9)); Vector(x.GroundPoint); }
    catch { Failure(mark, 9); } }
    if (selected[1418]) { mark = body.GetPosition();
    try { body.Write(uint16(10)); body.Write(int(x.ItemTypeForUI)); }
    catch { Failure(mark, 10); } }
    if (selected[1419]) { mark = body.GetPosition();
    try { body.Write(uint16(11)); body.Write(int(x.ItemTypeEmbedded)); }
    catch { Failure(mark, 11); } }
    if (selected[1420]) { mark = body.GetPosition();
    try { body.Write(uint16(12)); body.Write(uint8(x.IsStart ? 1 : 0)); }
    catch { Failure(mark, 12); } }
    if (selected[1421]) { mark = body.GetPosition();
    try { body.Write(uint16(13)); body.Write(uint8(x.IsCheckpoint ? 1 : 0)); }
    catch { Failure(mark, 13); } }
    if (selected[1422]) { mark = body.GetPosition();
    try { body.Write(uint16(14)); body.Write(uint8(x.IsFinish ? 1 : 0)); }
    catch { Failure(mark, 14); } }
    if (selected[1423]) { mark = body.GetPosition();
    try { body.Write(uint16(15)); body.Write(uint8(x.IsStartFinish ? 1 : 0)); }
    catch { Failure(mark, 15); } }
    if (selected[1424]) { mark = body.GetPosition();
    try { body.Write(uint16(16)); if (!Wide(x.CollectionId_Text)) { Failure(mark, 16, Unsupported); } }
    catch { Failure(mark, 16); } }
  }

void Read_CGameWaypointSpecialProperty(CGameWaypointSpecialProperty@ x, const string &in path, uint depth) {
    if (!selected[330] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(142, path, Limit); return; }
    objects++;
    if (x is null) { Section(142, path, Missing); return; }
    Section(142, path);
    uint64 mark;
    if (selected[1425]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); Text(x.Tag); }
    catch { Failure(mark, 1); } }
    if (selected[1426]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(uint(x.Order)); }
    catch { Failure(mark, 2); } }
  }

void Read_CSceneVehicleCarMarksSamples(CSceneVehicleCarMarksSamples@ x, const string &in path, uint depth) {
    if (!selected[333] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(145, path, Limit); return; }
    objects++;
    if (x is null) { Section(145, path, Missing); return; }
    Section(145, path);
    uint64 mark;
    if (selected[1427]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(uint(x.ByteSize)); }
    catch { Failure(mark, 1); } }
    if (selected[1428]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(uint8(x.Disabled ? 1 : 0)); }
    catch { Failure(mark, 2); } }
    if (selected[1429]) { mark = body.GetPosition();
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

void Read_CSmScriptMapLandmark(CSmScriptMapLandmark@ x, const string &in path, uint depth) {
    if (!selected[334] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(146, path, Limit); return; }
    objects++;
    if (x is null) { Section(146, path, Missing); return; }
    Section(146, path);
    uint64 mark;
    if (selected[1430]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(uint(x.Id.Value)); }
    catch { Failure(mark, 1); } }
    if (selected[1431]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(uint(x.MarkerId.Value)); }
    catch { Failure(mark, 2); } }
    if (selected[1432]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); Text(x.Tag); }
    catch { Failure(mark, 3); } }
    if (selected[1433]) { mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(uint(x.Order)); }
    catch { Failure(mark, 4); } }
    if (selected[1434]) { mark = body.GetPosition();
    try { body.Write(uint16(5)); Vector(x.Position); }
    catch { Failure(mark, 5); } }
    if (selected[335]) { try {
      Read_CGameScriptMapWaypoint(x.Waypoint, path + ".Waypoint", depth+1);
    } catch { Section(147, path + ".Waypoint", Unreadable); } }
    if (selected[336]) { try {
      Read_CGameScriptMapSpawn(x.PlayerSpawn, path + ".PlayerSpawn", depth+1);
    } catch { Section(148, path + ".PlayerSpawn", Unreadable); } }
    if (selected[337]) { try {
      Read_CGameScriptMapObjectAnchor(x.ObjectAnchor, path + ".ObjectAnchor", depth+1);
    } catch { Section(149, path + ".ObjectAnchor", Unreadable); } }
    if (selected[339]) { try {
      Read_CGameScriptMapSector(x.Sector, path + ".Sector", depth+1);
    } catch { Section(151, path + ".Sector", Unreadable); } }
    if (selected[340]) { try {
      Read_CSmScriptMapBase(x.Base, path + ".Base", depth+1);
    } catch { Section(152, path + ".Base", Unreadable); } }
    if (selected[341]) { try {
      Read_CSmScriptMapGate(x.Gate, path + ".Gate", depth+1);
    } catch { Section(153, path + ".Gate", Unreadable); } }
    if (selected[342]) { try {
      Read_CSmScriptMapGauge(x.Gauge, path + ".Gauge", depth+1);
    } catch { Section(154, path + ".Gauge", Unreadable); } }
  }

void Read_CGameScriptMapWaypoint(CGameScriptMapWaypoint@ x, const string &in path, uint depth) {
    if (!selected[335] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(147, path, Limit); return; }
    objects++;
    if (x is null) { Section(147, path, Missing); return; }
    Section(147, path);
    uint64 mark;
    if (selected[1435]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(uint8(x.IsFinish ? 1 : 0)); }
    catch { Failure(mark, 1); } }
    if (selected[1436]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(uint8(x.IsMultiLap ? 1 : 0)); }
    catch { Failure(mark, 2); } }
  }

void Read_CGameScriptMapSpawn(CGameScriptMapSpawn@ x, const string &in path, uint depth) {
    if (!selected[336] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(148, path, Limit); return; }
    objects++;
    if (x is null) { Section(148, path, Missing); return; }
    Section(148, path);
    uint64 mark;
    if (selected[1437]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(uint(x.Id.Value)); }
    catch { Failure(mark, 1); } }
    if (selected[1438]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); Text(x.IdName); }
    catch { Failure(mark, 2); } }
  }

void Read_CGameScriptMapObjectAnchor(CGameScriptMapObjectAnchor@ x, const string &in path, uint depth) {
    if (!selected[337] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(149, path, Limit); return; }
    objects++;
    if (x is null) { Section(149, path, Missing); return; }
    Section(149, path);
    uint64 mark;
    if (selected[1439]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); if (!Wide(x.ItemName)) { Failure(mark, 1, Unsupported); } }
    catch { Failure(mark, 1); } }
    if (selected[1440]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(uint(x.ItemModelId.Value)); }
    catch { Failure(mark, 2); } }
  }

void Read_CGameScriptMapVehicleAnchor(CGameScriptMapVehicleAnchor@ x, const string &in path, uint depth) {
    if (!selected[338] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(150, path, Limit); return; }
    objects++;
    if (x is null) { Section(150, path, Missing); return; }
    Section(150, path);
    uint64 mark;
    if (selected[1441]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); if (!Wide(x.ItemName)) { Failure(mark, 1, Unsupported); } }
    catch { Failure(mark, 1); } }
    if (selected[1442]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(uint(x.ItemModelId.Value)); }
    catch { Failure(mark, 2); } }
  }

void Read_CGameScriptMapSector(CGameScriptMapSector@ x, const string &in path, uint depth) {
    if (!selected[339] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(151, path, Limit); return; }
    objects++;
    if (x is null) { Section(151, path, Missing); return; }
    Section(151, path);
    uint64 mark;
    if (selected[1443]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); uint count = x.PlayersIds.Length;
      if (count > MaxItems) { Failure(mark, 1, Limit); }
      else {
        body.Write(count);
        for (uint j = 0; j < count && !Full(); j++) {
          body.Write(uint(x.PlayersIds[j].Value));
        }
      } }
    catch { Failure(mark, 1); } }
    if (selected[1444]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); Text(x.Tag); }
    catch { Failure(mark, 2); } }
  }

void Read_CSmScriptMapBase(CSmScriptMapBase@ x, const string &in path, uint depth) {
    if (!selected[340] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(152, path, Limit); return; }
    objects++;
    if (x is null) { Section(152, path, Missing); return; }
    Section(152, path);
    uint64 mark;
    if (selected[1445]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(uint(x.Clan)); }
    catch { Failure(mark, 1); } }
    if (selected[1446]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(uint8(x.IsActive ? 1 : 0)); }
    catch { Failure(mark, 2); } }
    if (selected[1447]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(uint(x.NumberOfCollectors)); }
    catch { Failure(mark, 3); } }
  }

void Read_CSmScriptMapGate(CSmScriptMapGate@ x, const string &in path, uint depth) {
    if (!selected[341] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(153, path, Limit); return; }
    objects++;
    if (x is null) { Section(153, path, Missing); return; }
    Section(153, path);
    uint64 mark;
    if (selected[1448]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(uint(x.Clan)); }
    catch { Failure(mark, 1); } }
    if (selected[1449]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(uint8(x.Automatic ? 1 : 0)); }
    catch { Failure(mark, 2); } }
    if (selected[1450]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(uint8(x.ManualClosed ? 1 : 0)); }
    catch { Failure(mark, 3); } }
    if (selected[1451]) { mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(uint8(x.AutoClosed ? 1 : 0)); }
    catch { Failure(mark, 4); } }
    if (selected[1452]) { mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(uint8(x.AutoIsActive ? 1 : 0)); }
    catch { Failure(mark, 5); } }
    if (selected[1453]) { mark = body.GetPosition();
    try { body.Write(uint16(6)); body.Write(int(x.AutoCloseDelay)); }
    catch { Failure(mark, 6); } }
    if (selected[1454]) { mark = body.GetPosition();
    try { body.Write(uint16(7)); body.Write(int(x.AutoOpenSpeed)); }
    catch { Failure(mark, 7); } }
  }

void Read_CSmScriptMapGauge(CSmScriptMapGauge@ x, const string &in path, uint depth) {
    if (!selected[342] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(154, path, Limit); return; }
    objects++;
    if (x is null) { Section(154, path, Missing); return; }
    Section(154, path);
    uint64 mark;
    if (selected[1455]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(uint(x.Clan)); }
    catch { Failure(mark, 1); } }
    if (selected[1456]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(float(x.ValueReal)); }
    catch { Failure(mark, 2); } }
    if (selected[1457]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(uint(x.Value)); }
    catch { Failure(mark, 3); } }
    if (selected[1458]) { mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(uint(x.Max)); }
    catch { Failure(mark, 4); } }
    if (selected[1459]) { mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(int(x.Speed)); }
    catch { Failure(mark, 5); } }
    if (selected[1460]) { mark = body.GetPosition();
    try { body.Write(uint16(6)); body.Write(uint8(x.Captured ? 1 : 0)); }
    catch { Failure(mark, 6); } }
  }

void Read_CSmObject(CSmObject@ x, const string &in path, uint depth) {
    if (!selected[343] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(155, path, Limit); return; }
    objects++;
    if (x is null) { Section(155, path, Missing); return; }
    Section(155, path);
    uint64 mark;
    if (selected[1461]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(uint(x.Id.Value)); }
    catch { Failure(mark, 1); } }
    if (selected[1462]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(int(x.Status)); }
    catch { Failure(mark, 2); } }
    if (selected[1463]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(uint(x.ModelId.Value)); }
    catch { Failure(mark, 3); } }
    if (selected[1464]) { mark = body.GetPosition();
    try { body.Write(uint16(4)); Vector(x.Position); }
    catch { Failure(mark, 4); } }
    if (selected[1465]) { mark = body.GetPosition();
    try { body.Write(uint16(5)); Vector(x.Vel); }
    catch { Failure(mark, 5); } }
    if (selected[1466]) { mark = body.GetPosition();
    try { body.Write(uint16(6)); body.Write(uint(x.MachineState)); }
    catch { Failure(mark, 6); } }
    if (selected[1467]) { mark = body.GetPosition();
    try { body.Write(uint16(7)); body.Write(uint8(x.Throwable ? 1 : 0)); }
    catch { Failure(mark, 7); } }
    if (selected[1468]) { mark = body.GetPosition();
    try { body.Write(uint16(8)); body.Write(uint(x.ThrowLatestPlayerId.Value)); }
    catch { Failure(mark, 8); } }
    if (selected[1469]) { mark = body.GetPosition();
    try { body.Write(uint16(9)); body.Write(uint(x.MarkerId.Value)); }
    catch { Failure(mark, 9); } }
    if (selected[334]) { try {
      Read_CSmScriptMapLandmark(x.AnchorLandmark, path + ".AnchorLandmark", depth+1);
    } catch { Section(146, path + ".AnchorLandmark", Unreadable); } }
  }

void Read_NHmsCollision_SMgr(NHmsCollision_SMgr@ x, const string &in path, uint depth) {
    if (!selected[344] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(156, path, Limit); return; }
    objects++;
    if (x is null) { Section(156, path, Missing); return; }
    Section(156, path);
    uint64 mark;
    if (selected[1470]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(uint(x.cItemStatic)); }
    catch { Failure(mark, 1); } }
    if (selected[1471]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(uint(x.cItemContinuous)); }
    catch { Failure(mark, 2); } }
    if (selected[1472]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(uint(x.cItemDiscrete)); }
    catch { Failure(mark, 3); } }
    if (selected[1473]) { mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(uint(x.cSurfaceStatic)); }
    catch { Failure(mark, 4); } }
    if (selected[1474]) { mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(uint(x.cSurfaceContinuous)); }
    catch { Failure(mark, 5); } }
    if (selected[1475]) { mark = body.GetPosition();
    try { body.Write(uint16(6)); body.Write(uint(x.cSurfaceDiscrete)); }
    catch { Failure(mark, 6); } }
    if (selected[1476]) { mark = body.GetPosition();
    try { body.Write(uint16(7)); Vector(x.WarpExclusionBoxCenter); }
    catch { Failure(mark, 7); } }
    if (selected[1477]) { mark = body.GetPosition();
    try { body.Write(uint16(8)); Vector(x.WarpExclusionBoxHalf); }
    catch { Failure(mark, 8); } }
  }

void Read_NSceneDyna_SItemState(const NSceneDyna_SItemState &in x, const string &in path, uint depth) {
    if (!selected[345] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(157, path, Limit); return; }
    objects++;
    Section(157, path);
    uint64 mark;
    if (selected[1478]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); Vector(x.Vel); }
    catch { Failure(mark, 1); } }
    if (selected[1479]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); Vector(x.AngularVel); }
    catch { Failure(mark, 2); } }
  }

void Read_NSceneDyna_SKinematicSharedSignal(NSceneDyna_SKinematicSharedSignal@ x, const string &in path, uint depth) {
    if (!selected[346] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(158, path, Limit); return; }
    objects++;
    if (x is null) { Section(158, path, Missing); return; }
    Section(158, path);
    uint64 mark;
    if (selected[1480]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(float(x.Phase)); }
    catch { Failure(mark, 1); } }
    if (selected[1481]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(uint(x.cRef)); }
    catch { Failure(mark, 2); } }
    if (selected[347]) { try {
      if (mapActive && mapOffset == 0) {
      Read_NPlugDyna_SKinematicConstraint(x.Model, path + ".Model", depth+1);
    }
    } catch { Section(159, path + ".Model", Unreadable); } }
  }

void Read_NPlugDyna_SKinematicConstraint(NPlugDyna_SKinematicConstraint@ x, const string &in path, uint depth) {
    if (!selected[347] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(159, path, Limit); return; }
    objects++;
    if (x is null) { Section(159, path, Missing); return; }
    Section(159, path);
    uint64 mark;
    if (selected[1482]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(int(x.TransAxis)); }
    catch { Failure(mark, 1); } }
    if (selected[1483]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(float(x.TransMin)); }
    catch { Failure(mark, 2); } }
    if (selected[1484]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(float(x.TransMax)); }
    catch { Failure(mark, 3); } }
    if (selected[1485]) { mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(int(x.RotAxis)); }
    catch { Failure(mark, 4); } }
    if (selected[1486]) { mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(float(x.AngleMinDeg)); }
    catch { Failure(mark, 5); } }
    if (selected[1487]) { mark = body.GetPosition();
    try { body.Write(uint16(6)); body.Write(float(x.AngleMaxDeg)); }
    catch { Failure(mark, 6); } }
  }

void Read_CGamePlayer(CGamePlayer@ x, const string &in path, uint depth) {
    if (!selected[351] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(163, path, Limit); return; }
    objects++;
    if (x is null) { Section(163, path, Missing); return; }
    if (selected[215]) { try {
      Read_CGamePlayerInfo(x.User, path + ".User", depth+1);
    } catch { Section(27, path + ".User", Unreadable); } }
  }

void Read_CGameCtnPlayground(CGameCtnPlayground@ x, const string &in path, uint depth) {
    if (!selected[353] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(165, path, Limit); return; }
    objects++;
    if (x is null) { Section(165, path, Missing); return; }
    if (selected[299]) { try {
      Read_CGameCtnGhost(x.PlayerRecordedGhost, path + ".PlayerRecordedGhost", depth+1);
    } catch { Section(111, path + ".PlayerRecordedGhost", Unreadable); } }
    if (selected[299]) { try {
      Read_CGameCtnGhost(x.PlayerBestGhost, path + ".PlayerBestGhost", depth+1);
    } catch { Section(111, path + ".PlayerBestGhost", Unreadable); } }
  }

void Read_CGamePlaygroundInterface(CGamePlaygroundInterface@ x, const string &in path, uint depth) {
    if (!selected[355] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(167, path, Limit); return; }
    objects++;
    if (x is null) { Section(167, path, Missing); return; }
    if (selected[231]) { try {
      Read_CGameManialinkScriptHandler(x.ManialinkScriptHandlerBasic, path + ".ManialinkScriptHandlerBasic", depth+1);
    } catch { Section(43, path + ".ManialinkScriptHandlerBasic", Unreadable); } }
    if (selected[270]) { try {
      Read_CGameScriptHandlerPlaygroundInterface(x.ManialinkScriptHandler, path + ".ManialinkScriptHandler", depth+1);
    } catch { Section(82, path + ".ManialinkScriptHandler", Unreadable); } }
    if (selected[304]) { try {
      Read_CGameCtnChallenge(x.Challenge, path + ".Challenge", depth+1);
    } catch { Section(116, path + ".Challenge", Unreadable); } }
    if (selected[357]) { try {
      if (results) {
      {
    auto candidate = cast<CControlContainer>(x.ManialinkPage);
    if (candidate !is null) Read_CControlContainer(candidate, path + ".ManialinkPage", depth+1);
    else Section(169, path + ".ManialinkPage", x.ManialinkPage is null ? Missing : WrongClass);
  }
    }
    } catch { Section(169, path + ".ManialinkPage", Unreadable); } }
    if (selected[357]) { try {
      Read_CControlContainer(x.InterfaceRoot, path + ".InterfaceRoot", depth+1);
    } catch { Section(169, path + ".InterfaceRoot", Unreadable); } }
  }

void Read_CControlContainer(CControlContainer@ x, const string &in path, uint depth) {
    if (!selected[357] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(169, path, Limit); return; }
    objects++;
    if (x is null) { Section(169, path, Missing); return; }
    if (!x.IsVisible) return;
    if (selected[294] || selected[357] || selected[235] || selected[373]) { try {
      uint n = x.Childs.Length;
      if (n == 0) Section(106, path + ".Childs", Empty);
      uint stop = 128;
      if (n > stop) Section(106, path + ".Childs", Limit);
      for (uint i = 0; i < n && i < stop && !Full(); i++) {
        if (objects >= MaxObjects) { Section(106, path + ".Childs", Limit); break; }
        try {
          if (x.Childs[i] is null || !x.Childs[i].IsVisible) continue;
          {
    auto candidate = cast<CGamePlaygroundControlScores>(x.Childs[i]);
    if (candidate !is null) Read_CGamePlaygroundControlScores(candidate, path + ".Childs" + "[" + i + "]", depth+1);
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
        } catch { Section(106, path + ".Childs" + "[" + i + "]", Unreadable); }
      }
    } catch { Section(106, path + ".Childs", Unreadable); } }
  }

void Read_CGameCtnMediaClipGroup(CGameCtnMediaClipGroup@ x, const string &in path, uint depth) {
    if (!selected[359] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(171, path, Limit); return; }
    objects++;
    if (x is null) { Section(171, path, Missing); return; }
    if (selected[286]) { try {
      uint n = x.Clips.Length;
      if (n == 0) Section(98, path + ".Clips", Empty);
      uint stop = 512;
      if (n > stop) Section(98, path + ".Clips", Limit);
      for (uint i = 0; i < n && i < stop && !Full(); i++) {
        if (objects >= MaxObjects) { Section(98, path + ".Clips", Limit); break; }
        try {
          Read_CGameCtnMediaClip(x.Clips[i], path + ".Clips" + "[" + i + "]", depth+1);
        } catch { Section(98, path + ".Clips" + "[" + i + "]", Unreadable); }
      }
    } catch { Section(98, path + ".Clips", Unreadable); } }
  }

void Read_CSmArena(CSmArena@ x, const string &in path, uint depth) {
    if (!selected[361] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(173, path, Limit); return; }
    objects++;
    if (x is null) { Section(173, path, Missing); return; }
    if (selected[193]) { try {
      uint n = x.Players.Length;
      if (n == 0) Section(5, path + ".Players", Empty);
      uint stop = 512;
      if (n > stop) Section(5, path + ".Players", Limit);
      for (uint i = 0; i < n && i < stop && !Full(); i++) {
        if (objects >= MaxObjects) { Section(5, path + ".Players", Limit); break; }
        try {
          Read_CSmPlayer(x.Players[i], path + ".Players" + "[" + i + "]", depth+1);
        } catch { Section(5, path + ".Players" + "[" + i + "]", Unreadable); }
      }
    } catch { Section(5, path + ".Players", Unreadable); } }
    if (selected[257]) { try {
      Read_CSmArenaRules(x.Rules, path + ".Rules", depth+1);
    } catch { Section(69, path + ".Rules", Unreadable); } }
    if (selected[335]) { try {
      if (mapActive && mapOffset == 0) {
      uint n = x.MapWaypoints.Length;
      if (n == 0) Section(147, path + ".MapWaypoints", Empty);
      uint stop = 512;
      if (n > stop) Section(147, path + ".MapWaypoints", Limit);
      for (uint i = 0; i < n && i < stop && !Full(); i++) {
        if (objects >= MaxObjects) { Section(147, path + ".MapWaypoints", Limit); break; }
        try {
          Read_CGameScriptMapWaypoint(x.MapWaypoints[i], path + ".MapWaypoints" + "[" + i + "]", depth+1);
        } catch { Section(147, path + ".MapWaypoints" + "[" + i + "]", Unreadable); }
      }
    }
    } catch { Section(147, path + ".MapWaypoints", Unreadable); } }
    if (selected[336]) { try {
      if (mapActive && mapOffset == 0) {
      uint n = x.MapPlayerSpawns.Length;
      if (n == 0) Section(148, path + ".MapPlayerSpawns", Empty);
      uint stop = 512;
      if (n > stop) Section(148, path + ".MapPlayerSpawns", Limit);
      for (uint i = 0; i < n && i < stop && !Full(); i++) {
        if (objects >= MaxObjects) { Section(148, path + ".MapPlayerSpawns", Limit); break; }
        try {
          Read_CGameScriptMapSpawn(x.MapPlayerSpawns[i], path + ".MapPlayerSpawns" + "[" + i + "]", depth+1);
        } catch { Section(148, path + ".MapPlayerSpawns" + "[" + i + "]", Unreadable); }
      }
    }
    } catch { Section(148, path + ".MapPlayerSpawns", Unreadable); } }
    if (selected[337]) { try {
      if (mapActive && mapOffset == 0) {
      uint n = x.MapObjectAnchors.Length;
      if (n == 0) Section(149, path + ".MapObjectAnchors", Empty);
      uint stop = 512;
      if (n > stop) Section(149, path + ".MapObjectAnchors", Limit);
      for (uint i = 0; i < n && i < stop && !Full(); i++) {
        if (objects >= MaxObjects) { Section(149, path + ".MapObjectAnchors", Limit); break; }
        try {
          Read_CGameScriptMapObjectAnchor(x.MapObjectAnchors[i], path + ".MapObjectAnchors" + "[" + i + "]", depth+1);
        } catch { Section(149, path + ".MapObjectAnchors" + "[" + i + "]", Unreadable); }
      }
    }
    } catch { Section(149, path + ".MapObjectAnchors", Unreadable); } }
    if (selected[338]) { try {
      if (mapActive && mapOffset == 0) {
      uint n = x.MapVehicleAnchors.Length;
      if (n == 0) Section(150, path + ".MapVehicleAnchors", Empty);
      uint stop = 512;
      if (n > stop) Section(150, path + ".MapVehicleAnchors", Limit);
      for (uint i = 0; i < n && i < stop && !Full(); i++) {
        if (objects >= MaxObjects) { Section(150, path + ".MapVehicleAnchors", Limit); break; }
        try {
          Read_CGameScriptMapVehicleAnchor(x.MapVehicleAnchors[i], path + ".MapVehicleAnchors" + "[" + i + "]", depth+1);
        } catch { Section(150, path + ".MapVehicleAnchors" + "[" + i + "]", Unreadable); }
      }
    }
    } catch { Section(150, path + ".MapVehicleAnchors", Unreadable); } }
    if (selected[339]) { try {
      uint n = x.MapSectors.Length;
      if (n == 0) Section(151, path + ".MapSectors", Empty);
      uint stop = 512;
      if (n > stop) Section(151, path + ".MapSectors", Limit);
      for (uint i = 0; i < n && i < stop && !Full(); i++) {
        if (objects >= MaxObjects) { Section(151, path + ".MapSectors", Limit); break; }
        try {
          Read_CGameScriptMapSector(x.MapSectors[i], path + ".MapSectors" + "[" + i + "]", depth+1);
        } catch { Section(151, path + ".MapSectors" + "[" + i + "]", Unreadable); }
      }
    } catch { Section(151, path + ".MapSectors", Unreadable); } }
    if (selected[340]) { try {
      uint n = x.MapBases.Length;
      if (n == 0) Section(152, path + ".MapBases", Empty);
      uint stop = 512;
      if (n > stop) Section(152, path + ".MapBases", Limit);
      for (uint i = 0; i < n && i < stop && !Full(); i++) {
        if (objects >= MaxObjects) { Section(152, path + ".MapBases", Limit); break; }
        try {
          Read_CSmScriptMapBase(x.MapBases[i], path + ".MapBases" + "[" + i + "]", depth+1);
        } catch { Section(152, path + ".MapBases" + "[" + i + "]", Unreadable); }
      }
    } catch { Section(152, path + ".MapBases", Unreadable); } }
    if (selected[341]) { try {
      uint n = x.MapGates.Length;
      if (n == 0) Section(153, path + ".MapGates", Empty);
      uint stop = 512;
      if (n > stop) Section(153, path + ".MapGates", Limit);
      for (uint i = 0; i < n && i < stop && !Full(); i++) {
        if (objects >= MaxObjects) { Section(153, path + ".MapGates", Limit); break; }
        try {
          Read_CSmScriptMapGate(x.MapGates[i], path + ".MapGates" + "[" + i + "]", depth+1);
        } catch { Section(153, path + ".MapGates" + "[" + i + "]", Unreadable); }
      }
    } catch { Section(153, path + ".MapGates", Unreadable); } }
    if (selected[342]) { try {
      uint n = x.MapGauges.Length;
      if (n == 0) Section(154, path + ".MapGauges", Empty);
      uint stop = 512;
      if (n > stop) Section(154, path + ".MapGauges", Limit);
      for (uint i = 0; i < n && i < stop && !Full(); i++) {
        if (objects >= MaxObjects) { Section(154, path + ".MapGauges", Limit); break; }
        try {
          Read_CSmScriptMapGauge(x.MapGauges[i], path + ".MapGauges" + "[" + i + "]", depth+1);
        } catch { Section(154, path + ".MapGauges" + "[" + i + "]", Unreadable); }
      }
    } catch { Section(154, path + ".MapGauges", Unreadable); } }
    if (selected[343]) { try {
      uint n = x.Objects.Length;
      if (n == 0) Section(155, path + ".Objects", Empty);
      uint stop = 512;
      if (n > stop) Section(155, path + ".Objects", Limit);
      for (uint i = 0; i < n && i < stop && !Full(); i++) {
        if (objects >= MaxObjects) { Section(155, path + ".Objects", Limit); break; }
        try {
          Read_CSmObject(x.Objects[i], path + ".Objects" + "[" + i + "]", depth+1);
        } catch { Section(155, path + ".Objects" + "[" + i + "]", Unreadable); }
      }
    } catch { Section(155, path + ".Objects", Unreadable); } }
    if (selected[362]) { try {
      Read_CSmArenaPhysics(x.ArenaPhysics, path + ".ArenaPhysics", depth+1);
    } catch { Section(174, path + ".ArenaPhysics", Unreadable); } }
    if (selected[334]) { try {
      if (mapActive && !setup) {
      uint n = x.MapLandmarks.Length;
      if (n == 0) Section(146, path + ".MapLandmarks", Empty);
      uint stop = mapOffset + MapChunk;
      if (n > stop) moreMap = true;
      for (uint i = mapOffset; i < n && i < stop && !Full(); i++) {
        if (objects >= MaxObjects) { Section(146, path + ".MapLandmarks", Limit); break; }
        try {
          {
    auto candidate = cast<CSmScriptMapLandmark>(x.MapLandmarks[i]);
    if (candidate !is null) Read_CSmScriptMapLandmark(candidate, path + ".MapLandmarks" + "[" + i + "]", depth+1);
    else Section(146, path + ".MapLandmarks" + "[" + i + "]", x.MapLandmarks[i] is null ? Missing : WrongClass);
  }
        } catch { Section(146, path + ".MapLandmarks" + "[" + i + "]", Unreadable); }
      }
    }
    } catch { Section(146, path + ".MapLandmarks", Unreadable); } }
  }

void Read_CSmArenaPhysics(CSmArenaPhysics@ x, const string &in path, uint depth) {
    if (!selected[362] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(174, path, Limit); return; }
    objects++;
    if (x is null) { Section(174, path, Missing); return; }
    if (selected[363]) { try {
      Read_IScenePhy(x.ScenePhy, path + ".ScenePhy", depth+1);
    } catch { Section(175, path + ".ScenePhy", Unreadable); } }
  }

void Read_IScenePhy(IScenePhy@ x, const string &in path, uint depth) {
    if (!selected[363] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(175, path, Limit); return; }
    objects++;
    if (x is null) { Section(175, path, Missing); return; }
    if (selected[344]) { try {
      Read_NHmsCollision_SMgr(x.Collision, path + ".Collision", depth+1);
    } catch { Section(156, path + ".Collision", Unreadable); } }
    if (selected[364]) { try {
      Read_NSceneDyna_SMgr(x.Dyna, path + ".Dyna", depth+1);
    } catch { Section(176, path + ".Dyna", Unreadable); } }
  }

void Read_NSceneDyna_SMgr(NSceneDyna_SMgr@ x, const string &in path, uint depth) {
    if (!selected[364] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(176, path, Limit); return; }
    objects++;
    if (x is null) { Section(176, path, Missing); return; }
    if (selected[346]) { try {
      uint n = x.KinematicSharedSignals.Length;
      if (n == 0) Section(158, path + ".KinematicSharedSignals", Empty);
      uint stop = 512;
      if (n > stop) Section(158, path + ".KinematicSharedSignals", Limit);
      for (uint i = 0; i < n && i < stop && !Full(); i++) {
        if (objects >= MaxObjects) { Section(158, path + ".KinematicSharedSignals", Limit); break; }
        try {
          Read_NSceneDyna_SKinematicSharedSignal(x.KinematicSharedSignals[i], path + ".KinematicSharedSignals" + "[" + i + "]", depth+1);
        } catch { Section(158, path + ".KinematicSharedSignals" + "[" + i + "]", Unreadable); }
      }
    } catch { Section(158, path + ".KinematicSharedSignals", Unreadable); } }
    if (selected[365]) { try {
      Read_NSceneDyna_SItemArrayDyn(x.Items, path + ".Items", depth+1);
    } catch { Section(177, path + ".Items", Unreadable); } }
  }

void Read_NSceneDyna_SItemArrayDyn(const NSceneDyna_SItemArrayDyn &in x, const string &in path, uint depth) {
    if (!selected[365] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(177, path, Limit); return; }
    objects++;
    if (selected[345]) { try {
      uint n = x.States.Length;
      if (n == 0) Section(157, path + ".States", Empty);
      uint stop = 128;
      if (n > stop) Section(157, path + ".States", Limit);
      for (uint i = 0; i < n && i < stop && !Full(); i++) {
        if (objects >= MaxObjects) { Section(157, path + ".States", Limit); break; }
        try {
          Read_NSceneDyna_SItemState(x.States[i], path + ".States" + "[" + i + "]", depth+1);
        } catch { Section(157, path + ".States" + "[" + i + "]", Unreadable); }
      }
    } catch { Section(157, path + ".States", Unreadable); } }
  }

void Read_CGameManialinkLabel(CGameManialinkLabel@ x, const string &in path, uint depth) {
    if (!selected[372] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(184, path, Limit); return; }
    objects++;
    if (x is null) { Section(184, path, Missing); return; }
    if (!results || !x.Visible || !Initials(x.Value, true)) return;
    Section(184, path);
    uint64 mark;
    if (selected[1488]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); Text(x.ControlId); }
    catch { Failure(mark, 1); } }
    if (selected[1489]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(uint8(x.Visible ? 1 : 0)); }
    catch { Failure(mark, 2); } }
    if (selected[1490]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); if (!Wide(x.Value)) { Failure(mark, 3, Unsupported); } }
    catch { Failure(mark, 3); } }
    if (selected[1491]) { mark = body.GetPosition();
    try { body.Write(uint16(4)); Vector(x.AbsolutePosition_V3); }
    catch { Failure(mark, 4); } }
  }

void Read_CControlLabel(CControlLabel@ x, const string &in path, uint depth) {
    if (!selected[373] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(185, path, Limit); return; }
    objects++;
    if (x is null) { Section(185, path, Missing); return; }
    if (!results || !x.IsVisible || !Initials(x.Label, true)) return;
    Section(185, path);
    uint64 mark;
    if (selected[1492]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); Text(x.IdName); }
    catch { Failure(mark, 1); } }
    if (selected[1493]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(uint8(x.IsVisible ? 1 : 0)); }
    catch { Failure(mark, 2); } }
    if (selected[1494]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); if (!Wide(x.Label)) { Failure(mark, 3, Unsupported); } }
    catch { Failure(mark, 3); } }
  }

void Read_CGameCtnMediaTrack(CGameCtnMediaTrack@ x, const string &in path, uint depth) {
    if (!selected[374] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(186, path, Limit); return; }
    objects++;
    if (x is null) { Section(186, path, Missing); return; }
    if (selected[375]) { try {
      uint n = x.Blocks.Length;
      if (n == 0) Section(187, path + ".Blocks", Empty);
      uint stop = 512;
      if (n > stop) Section(187, path + ".Blocks", Limit);
      for (uint i = 0; i < n && i < stop && !Full(); i++) {
        if (objects >= MaxObjects) { Section(187, path + ".Blocks", Limit); break; }
        try {
          {
    auto candidate = cast<CGameCtnMediaBlockGhostTM>(x.Blocks[i]);
    if (candidate !is null) Read_CGameCtnMediaBlockGhostTM(candidate, path + ".Blocks" + "[" + i + "]", depth+1);
  }
        } catch { Section(187, path + ".Blocks" + "[" + i + "]", Unreadable); }
      }
    } catch { Section(187, path + ".Blocks", Unreadable); } }
  }

void Read_CGameCtnMediaBlockGhostTM(CGameCtnMediaBlockGhostTM@ x, const string &in path, uint depth) {
    if (!selected[375] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(187, path, Limit); return; }
    objects++;
    if (x is null) { Section(187, path, Missing); return; }
    Section(187, path);
    uint64 mark;
    if (selected[1495]) { mark = body.GetPosition();
    try { body.Write(uint16(1)); body.Write(float(x.Start)); }
    catch { Failure(mark, 1); } }
    if (selected[1496]) { mark = body.GetPosition();
    try { body.Write(uint16(2)); body.Write(float(x.End)); }
    catch { Failure(mark, 2); } }
    if (selected[1497]) { mark = body.GetPosition();
    try { body.Write(uint16(3)); body.Write(float(x.StartOffset)); }
    catch { Failure(mark, 3); } }
    if (selected[1498]) { mark = body.GetPosition();
    try { body.Write(uint16(4)); body.Write(uint8(x.IsActive ? 1 : 0)); }
    catch { Failure(mark, 4); } }
    if (selected[1499]) { mark = body.GetPosition();
    try { body.Write(uint16(5)); body.Write(uint8(x.IsInstalled ? 1 : 0)); }
    catch { Failure(mark, 5); } }
    if (selected[299]) { try {
      Read_CGameCtnGhost(x.GhostModel, path + ".GhostModel", depth+1);
    } catch { Section(111, path + ".GhostModel", Unreadable); } }
  }

void Read_CGameDataFileManagerScript(CGameDataFileManagerScript@ x, const string &in path, uint depth) {
    if (!selected[376] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(188, path, Limit); return; }
    objects++;
    if (x is null) { Section(188, path, Missing); return; }
    if (selected[297]) { try {
      authorQueried = true;
      Read_CGameGhostScript(x.Map_GetAuthorGhost(GetApp().RootMap), path + ".Map_GetAuthorGhost(GetApp().RootMap)", depth+1);
    } catch { Section(109, path + ".Map_GetAuthorGhost(GetApp().RootMap)", Unreadable); } }
  }

}
#endif
