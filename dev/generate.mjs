import { layout } from './selection.mjs'
// Generate direct AngelScript reads. No runtime reflection, offsets, setters
// or reads through the webhook adapters. Every read has its own failure scope.
const hiddenEvents = {
  CGameManiaAppScriptEvent: ['KeyPress', 'ExternalCustomEvent'],
  CGameManiaAppPlaygroundScriptEvent: ['KeyPress', 'ExternalCustomEvent'],
  CGameManialinkScriptEvent: ['KeyPress'],
  CGamePlaygroundUIConfigEvent: [
    'OnModuleStorePurchase',
    'OnModuleInventoryDrop',
    'OnModuleInventoryEquip',
  ],
  CGameServerPluginEvent: ['ChatCommand', 'ChatMessage'],
}
const argumentSources = {
  PlaygroundScriptEventData: 'PlaygroundScriptEventType',
  CustomEventData: 'CustomEventType',
  ChildModuleEventData: 'ChildModuleEventType',
  ParentModuleEventData: 'ParentModuleEventType',
  PluginCustomEventData: 'PluginCustomEventType',
  ModeCallbackData: 'ModeCallbackType',
}
const scopeChecks = {
  'CGameManialinkEntry.Value':
    '(ProbeNameId.Length > 0 && x.ControlId == ProbeNameId) || (results && Initials(x.Value))',
  'CControlEntry.String':
    '(ProbeNameId.Length > 0 && x.IdName == ProbeNameId) || (results && Initials(x.String))',
  'CGameCtnMenusManiaPlanet.SelectedName':
    'results || (setup && ProbeNameId.Length > 0 && x.Menus !is null && x.Menus.CurrentFrame is approvedFrame && VerifiedFocus(x.Menus))',
  'CGameCtnMenusManiaPlanet.SelectedNickname': 'results',
}
const menuSources = new Set([
  'CGameMenu',
  'CGameMenuFrame',
  'CGameManiaAppTitle',
  'CControlEntry',
  'CGameManialinkFrame',
  'CGameManialinkEntry',
  'CGameManialinkPage',
  'CGameManialinkLabel',
  'CControlLabel',
])
const layerApps = new Set(['CGameManiaAppTitle', 'CGameManiaAppPlayground'])
const geometry = new Set([
  'Blocks',
  'BakedBlocks',
  'AnchoredObjects',
  'TrafficElemDescs',
  'CarMarksBuffer',
  'MapList',
  'ChallengeGroups',
  'MapGroups',
])
function mapArray(field) {
  return geometry.has(field) || field.startsWith('MapLandmarks')
}
const byValue = new Set(['NSceneDyna_SItemArrayDyn', 'NSceneDyna_SItemState'])
const enumType = /^(?:UnnamedEnum|E\w+|\w+::\w+)$/
const primitive = /^(?:u?int(?:8|16|64)?|float|double)$/

function writeValue(t, expr, fail) {
  if (primitive.test(t)) return `body.Write(${t}(${expr}));`
  if (t === 'bool') return `body.Write(uint8(${expr} ? 1 : 0));`
  if (t === 'MwId') return `body.Write(uint(${expr}.Value));`
  if (t === 'string') return `Text(${expr});`
  if (t === 'wstring') return `if (!Wide(${expr})) { ${fail} }`
  if (/^(vec[23]|int[23]|nat3|iso4)$/.test(t)) return `Vector(${expr});`
  if (enumType.test(t)) return `body.Write(int(${expr}));`
  throw new Error('Missing writer for ' + t)
}

// Field order is part of the wire format, not a signal of entity availability.
const entityFields = new Set(
  `Position Velocity Speed DisplaySpeed InputSteer InputGasPedal InputIsBraking
   WheelsContactCount WheelsSkiddingCount AimYaw AimPitch AimRoll AimDirection
   UpDirection LeftDirection IsUnderground IsTouchingGround IsInAir IsInWater
   IsInOffZone IsOnTech IsOnTechGround IsOnTechLaser IsOnTechArrow IsOnTechNucleus
   IsOnTechArmor IsOnTechSafeZone IsOnTechTeleport IsOnTechNoWeapon IsPowerJumpActivable
   IsTeleportActivable IsAttractorActivable NbActiveAttractors IsRunning IsCapturing
   IsFakePlayer IsBot UseDelayedVisuals UseCrudeExtrapolation TrustClientSimu
   AccelCoef ControlCoef GravityCoef AdherenceCoef Upwardness Distance EngineRpm
   EngineCurGear EngineTurboRatio FlyingDuration SkiddingDuration SkiddingDistance
   FlyingDistance HandicapNoGasDuration HandicapForceGasDuration HandicapNoBrakesDuration
   HandicapNoSteeringDuration HandicapNoGripDuration`.split(/\s+/)
)

function permit(row, member) {
  const { c } = row,
    { name } = member
  const guard = scopeChecks[c + '.' + name]
  if (guard) return guard
  if (c === 'CSmScriptPlayer' && entityFields.has(name))
    return 'x.IsEntityStateAvailable'
  if (!member.when) return ''
  const reviewed = field => `Reviewed("${c}.${field}", x.${field})`
  if (name.startsWith('Command'))
    return `x.Type == ${row.fields.Type}::OnCommand && ${reviewed('CommandName')}`
  if (argumentSources[name]) return reviewed(argumentSources[name])
  if (['Param1', 'Param2'].includes(name))
    return reviewed(c === 'CSmArenaRulesEvent' ? 'ActionId' : 'CustomEventType')
  if (name.endsWith('ActionId')) return reviewed(name)
  if (c === 'CGameHighScore' || name.startsWith('MapList_')) return '!setup'
  throw new Error('Missing permission rule for ' + c + '.' + name)
}

function memberCode(row, member) {
  const { id, name, type } = member
  if (member.blocked) return `Skip(${id}, Unsupported);`
  const guard = permit(row, member)
  const expr = 'x.' + name
  const arr = type.match(/^Mw\w+<(.+)>$/)
  const fail = `Failure(mark, ${id}, Unsupported);`
  let code
  if (arr) {
    code = `uint count = ${expr}.Length;
      if (count > MaxItems) { Failure(mark, ${id}, Limit); }
      else {
        body.Write(count);
        for (uint j = 0; j < count && !Full(); j++) {
          ${writeValue(arr[1], expr + '[j]', fail + ' break;')}
        }
      }`
  } else code = writeValue(type, expr, fail)
  const emit = `body.Write(uint16(${id})); ${code}`
  return `mark = body.GetPosition();
    try { ${guard ? `if (${guard}) { ${emit} } else Skip(${id}, Excluded);` : emit} }
    catch { Failure(mark, ${id}); }`
}

function callChild(target, field, declared, array, path, owner) {
  const base = declared.replace(/^.*</, '').replace(/[@>]/g, '')
  const value = owner + '.' + field + (array ? '[i]' : '')
  const child = target.c
  const read = `Read_${child}`
  if (!declared.includes('@') && child === 'NSceneVehiclePhy_SStuntFigure')
    return `ReadLatestFigure(${value}, ${path}, depth+1);`
  if (child === 'CGameManialinkScriptEvent')
    return `${read}(${value}, ${path}, depth+1, pageVisible);`
  if (child === base) return `${read}(${value}, ${path}, depth+1);`
  const quiet = ['Childs', 'Controls', 'Blocks'].includes(field)
  // The HUD tree also runs during ordinary driving. Only try the extra
  // entry and label casts on local result screens.
  const resultControl =
    (field === 'Childs' &&
      ['CControlEntry', 'CControlLabel'].includes(child)) ||
    child === 'CGameManialinkLabel'
  return `${resultControl ? 'if (results) ' : ''}{
    auto candidate = cast<${child}>(${value});
    if (candidate !is null) ${read}(candidate, ${path}, depth+1);
    ${quiet ? '' : `else Section(${target.id}, ${path}, ${value} is null ? Missing : WrongClass);`}
  }`
}

function edge(row, field, link, game) {
  const [declared, ...names] = link
  // Value members have the same declared and destination class.
  if (!names.length) names.push(declared)
  const array = declared.includes('<')
  const basePath = `path + ".${field}"`
  const path = array ? `${basePath} + "[" + i + "]"` : basePath
  const targets = names.map(c => game.get(c))
  const cls = targets[0].id
  const routes = targets.map(t => `selected[${t.visit}]`)
  // All Turbo root reads except MatchSettings exist on CGameManiaPlanet.
  const needsTrackMania =
    row.g === 'turbo' && row.c === 'CTrackMania' && field === 'MatchSettings'
  const owner = needsTrackMania ? 'tm' : 'x'
  let visit = targets
    .map(target => callChild(target, field, declared, array, path, owner))
    .join('\n')
  if (row.c === 'CSmArenaRulesMode' && field === 'Players') {
    const query = row.members.find(m => m.name.startsWith('CanRespawnPlayer('))
    if (query) {
      routes.push(`selected[${query.slot}]`)
      visit += `
      if (selected[${query.slot}] && x.Players[i] !is null) {
        Section(${row.id}, ${path});
        uint64 prev = body.GetPosition();
        try { body.Write(uint16(${query.id})); body.Write(uint8(x.CanRespawnPlayer(x.Players[i]) ? 1 : 0)); }
        catch { Failure(prev, ${query.id}); }
      }`
    }
  }
  const conditions = []
  const mediaTrack = row.c === 'CGameCtnMediaTrack'
  const chunk = !mediaTrack && mapArray(field)
  if (
    row.c === 'CTrackMania' &&
    !['MenuManager', 'ActiveMenus', 'LoadProgress'].includes(field)
  )
    conditions.push('!setup')
  if (names.every(c => menuSources.has(c)))
    conditions.push('(setup || results)')
  if (row.c === 'CGameManialinkPage' && field !== 'ScriptHandler')
    conditions.push('pageVisible')
  if (field === 'Page' && names.includes('CGameManialinkPage'))
    conditions.push('!path.EndsWith(".ScriptHandler") && x.PageIsVisible')
  if (
    row.c === 'CGameCtnMenusManiaPlanet' &&
    ![
      'Menus',
      'InGameDialogs',
      'ManialinkScriptHandlerMenus',
      'MenuCustom_CurrentManiaApp',
    ].includes(field)
  )
    conditions.push('!setup')
  if (field === 'ManialinkScriptHandlerMenus')
    conditions.push('(setup || results)')
  if (
    row.c === 'CGameMenuFrame' ||
    field === 'ManialinkPage' ||
    field === 'UIReplayLayers'
  )
    conditions.push('results')
  if (field === 'UILayers')
    conditions.push(layerApps.has(row.c) ? 'x.IsVisible' : 'results')
  // The same UI config is also reachable from a large number of script
  // handles. Walk its layers through the local playground's slots only.
  if (row.c === 'CGamePlaygroundUIConfig' && field === 'UILayers')
    conditions.push('path.StartsWith("GetApp().CurrentPlayground.UIConfigs[")')
  if (row.c === 'CGameManialinkScriptEvent' && field === 'Control')
    conditions.push(
      'pageVisible && (setup || x.Type == CGameManialinkScriptEvent::EType::EntrySubmit)'
    )
  if (field === 'DataFileMgr') conditions.push('x.MapLoaded && !authorQueried')
  if (row.c === 'CGameDataFileManagerScript') {
    // The returned object is a script ghost. Never serialize a handle or
    // load, save, release or play an asset on the game's behalf.
    visit = 'authorQueried = true;\n      ' + visit
  }
  const nestedInMap = [
    'CGameCtnBlock',
    'CGameCtnAnchoredObject',
    'CGameCtnBlockInfo',
    'CSmScriptMapLandmark',
  ].includes(row.c)
  if (chunk || field === 'CurrentCampaign')
    conditions.push('mapActive && !setup')
  else if (field === 'ChallengeParameters') {
    const root = row.g === 'turbo' ? 'Challenge' : 'RootMap'
    conditions.push(
      `((mapActive && mapOffset == 0) || path == "GetApp().${root}")`
    )
  } else if (
    !nestedInMap &&
    targets.every(t => t.read === 'Map') &&
    ![
      'CGameCtnChallenge',
      'CGameCtnChallengeInfo',
      'CSmScriptMapLandmark',
    ].includes(names[0])
  )
    conditions.push('mapActive && mapOffset == 0')
  if (array) {
    const max = ['Childs', 'Controls', 'States'].includes(field)
      ? 128
      : MaxArrayLength
    let filter = ''
    if (field === 'MatchSettings')
      filter = `if (${owner}.MatchSettings[i] is null || !${owner}.MatchSettings[i].Selected) continue;`
    if (field === 'Childs')
      filter = 'if (x.Childs[i] is null || !x.Childs[i].IsVisible) continue;'
    visit = `uint n = ${owner}.${field}.Length;
      if (n == 0) Section(${cls}, ${basePath}, Empty);
      ${
        chunk
          ? `uint stop = mapOffset + MapChunk;
      if (n > stop) moreMap = true;`
          : `uint stop = ${max};
      if (n > stop) Section(${cls}, ${basePath}, Limit);`
      }
      for (uint i = ${chunk ? 'mapOffset' : '0'}; i < n && i < stop && !Full(); i++) {
        if (objects >= MaxObjects) { Section(${cls}, ${basePath}, Limit); break; }
        try {
          ${filter}
          ${visit}
        } catch { Section(${cls}, ${path}, Unreadable); }
      }`
  }
  if (needsTrackMania)
    visit = `auto tm = cast<CTrackMania>(x);
      if (tm is null) Section(${cls}, ${basePath}, WrongClass);
      else { ${visit} }`
  // A binding getter in a guard can throw just like the link itself.
  if (conditions.length)
    visit = `if (${conditions.join(' && ')}) {
      ${visit}
    }`
  const guarded = `try {
      ${visit}
    } catch { Section(${cls}, ${basePath}, Unreadable); }`
  return field === 'PendingEvents'
    ? guarded
    : `if (${routes.join(' || ')}) { ${guarded} }`
}
const MaxArrayLength = 512

// A visibility failure withholds control text without losing queue metadata.
function pageVisibility(check) {
  return `bool pageVisible = false;
    try { ${check} }
    catch { pageVisible = false; }`
}

function reader(row, game, copy = false) {
  const { c, id, members, links = {} } = row
  const value = copy || byValue.has(c)
  const owner =
    row.g === 'turbo' && c === 'CTrackMania' ? 'CGameManiaPlanet' : c
  const arg = value ? `const ${c} &in` : `${owner}@`
  const fn = copy ? 'ReadLatestFigure' : 'Read_' + c
  const gates = []
  if (!value)
    gates.push(`if (x is null) { Section(${id}, path, Missing); return; }`)
  if (hiddenEvents[c]) {
    const comparisons = hiddenEvents[c].map(
      v => `x.Type == ${row.fields.Type}::${v}`
    )
    if (row.fields.PlaygroundType)
      comparisons.push(
        `x.PlaygroundType == ${row.fields.PlaygroundType}::KeyPress`
      )
    gates.push(`if (${comparisons.join(' || ')}) return;`)
  }
  if (c === 'CGamePlaygroundUIConfigEvent') {
    const raceModules = [
      'Hud',
      'ScoresTable',
      'Chrono',
      'SpeedMeter',
      'PlayerState',
      'TeamState',
    ]
    const allowed = raceModules.map(
      m => `x.ModuleType == ${row.fields.ModuleType}::${m}`
    )
    allowed.push(
      `(x.ModuleType == ${row.fields.ModuleType}::Undefined && x.Type == ${row.fields.Type}::OnLayerCustomEvent)`
    )
    gates.push(`if (!(${allowed.join(' || ')})) return;`)
  }
  if (c === 'CGameMenu')
    gates.push(
      'if (x.CurrentFrame is null || !x.CurrentFrame.IsVisible || (!results && x.CurrentFrame !is approvedFrame)) return;'
    )
  if (c === 'CGameUILayer' || c === 'CControlContainer')
    gates.push('if (!x.IsVisible) return;')
  if (c === 'CGameManialinkPage') {
    const check =
      row.g === 'next'
        ? `auto handler = cast<CGameManialinkScriptHandler>(sourceHandler);
      pageVisible = sourceHandler is null || (handler !is null && handler.PageIsVisible);`
        : 'pageVisible = sourceHandler is null || sourceHandler.PageIsVisible;'
    gates.push(
      pageVisibility(`auto sourceHandler = x.ScriptHandler;
      ${check}`)
    )
  }
  if (c === 'CGameManialinkFrame') gates.push('if (!x.Visible) return;')
  if (c === 'CControlEntry')
    gates.push(
      'if ((!setup && !results) || x.IsPassword || x.IsNewPassword || !x.IsVisible) return;'
    )
  if (c === 'CGameManialinkEntry')
    gates.push('if ((!setup && !results) || !VisibleEntry(x)) return;')
  if (c === 'CGameManialinkLabel')
    gates.push(
      'if (!results || !x.Visible || !Initials(x.Value, true)) return;'
    )
  if (c === 'CControlLabel')
    gates.push(
      'if (!results || !x.IsVisible || !Initials(x.Label, true)) return;'
    )
  const values = members.filter(m => !m.name.startsWith('CanRespawnPlayer('))
  const linksInOrder = Object.entries(links).sort(
    ([a], [b]) => priority(a) - priority(b)
  )
  const vis = game.get('CSceneVehicleVis')
  const vehicle =
    c === 'CSmPlayer' && vis
      ? `
    if (selected[${vis.visit}]) { try {
      auto app = GetApp();
      if (app.GameScene !is null)
        Read_CSceneVehicleVis(VehicleState::GetVis(app.GameScene, x), path + ".VehicleState::GetVis()", depth+1);
      else Section(${vis.id}, path + ".VehicleState::GetVis()", Missing);
    } catch { Section(${vis.id}, path + ".VehicleState::GetVis()", Unreadable); } }`
      : ''
  const visibility =
    c === 'CGameManialinkScriptEvent' ? ', bool pageVisible' : ''
  return `void ${fn}(${arg} x, const string &in path, uint depth${visibility}) {
    if (!selected[${row.visit}] || Full()) return;
    if (depth > 16 || objects >= MaxObjects) { Section(${id}, path, Limit); return; }
    objects++;
    ${gates.join('\n    ')}
    ${
      values.length
        ? `Section(${id}, path);
    uint64 mark;
    ${values.map(m => `if (selected[${m.slot}]) { ${memberCode(row, m)} }`).join('\n    ')}`
        : ''
    }
    ${vehicle}
    ${linksInOrder.map(([field, link]) => (field === 'PendingEvents' ? `Queue_${c}(x, path, depth);` : edge(row, field, link, game))).join('\n    ')}
  }`
}

// Share the exact same queue walk and payload filters across callback times.
// The extra callbacks must never walk the whole app or the map.
function queueReader(row, game) {
  const link = row.links.PendingEvents
  const event = game.get(link[1])
  const visibility =
    event.c === 'CGameManialinkScriptEvent'
      ? pageVisibility('if (setup || results) pageVisible = x.PageIsVisible;')
      : ''
  return `void Queue_${row.c}(${row.c}@ x, const string &in path, uint depth = 0) {
    if (!selected[${event.visit}]) return;
    if (x is null) { Section(${event.id}, path + ".PendingEvents", Missing); return; }
    ${visibility}
    ${edge(row, 'PendingEvents', link, game)}
  }`
}

function layerQueues(row, game) {
  const layer = game.get('CGameUILayer').id
  const handler = game.get('CGameManialinkScriptHandler').id
  const source =
    row.g === 'turbo'
      ? 'page.ScriptHandler'
      : 'cast<CGameManialinkScriptHandler>(page.ScriptHandler)'
  return `void QueueLayers(${row.c}@ x, const string &in path) {
    if (!selected[${game.get('CGameManialinkScriptEvent').visit}] || x is null) return;
    try {
      ${layerApps.has(row.c) ? 'if (!x.IsVisible) return;' : ''}
      uint n = x.UILayers.Length;
      if (n > ${MaxArrayLength}) Section(${layer}, path + ".UILayers", Limit);
      for (uint i = 0; i < n && i < ${MaxArrayLength} && !Full(); i++) {
        try {
          auto layer = x.UILayers[i];
          if (layer is null || !layer.IsVisible) continue;
          auto page = layer.LocalPage;
          if (page is null || page.ScriptHandler is null) continue;
          string source = path + ".UILayers[" + i + "].LocalPage.ScriptHandler";
          auto handler = ${source};
          if (handler is null) Section(${handler}, source, WrongClass);
          else Queue_CGameManialinkScriptHandler(handler, source);
        } catch { Section(${layer}, path + ".UILayers[" + i + "]", Unreadable); }
      }
    } catch { Section(${layer}, path + ".UILayers", Unreadable); }
  }`
}

function priority(field) {
  if (['PendingEvents', 'Players', 'GameTerminals'].includes(field)) return -2
  if (['CurrentPlayground', 'Network', 'PlaygroundScript'].includes(field))
    return -1
  if (
    mapArray(field) ||
    ['InterfaceRoot', 'Map', 'MenuManager', 'States'].includes(field)
  )
    return 1
  return 0
}

export function generate(catalog, g) {
  const { rows: game, words } = layout(catalog, g)
  const raceEvent = game.get(
    g === 'turbo' ? 'CTmRaceRulesEvent' : 'CSmArenaRulesEvent'
  )
  const output = [
    `// Generated from the API inventory. Run node dev/build.mjs --update-readers to regenerate.
#if ${g === 'next' ? 'TMNEXT' : 'TURBO'}
namespace RaceProbe {
  const uint8 Game = ${g === 'next' ? 2 : 1};
  const uint16 RaceEventClass = ${raceEvent.id};
  const uint16 MenuClass = ${game.get('CGameCtnMenusManiaPlanet').id};
  const uint16 PageEventClass = ${game.get('CGameManialinkScriptEvent').id};
  const uint16 TitleClass = ${game.get('CGameManiaAppTitle').id};
  const uint16 ConfigClass = ${game.get('CGamePlaygroundUIConfig').id};
  const uint16 NetworkClass = ${game.get('CTrackManiaNetwork').id};
  const uint16 ClientAppClass = ${game.get('CGameManiaAppPlayground').id};
  const uint16 InterfaceClass = ${game.get('CGamePlaygroundInterface').id};
  const uint SelectionWords = ${words};
  const uint Schema = 0x${catalog.schema.toString(16)};`,
  ]
  // Read real enum constants once per connection. Never guess a code from
  // the order in which the documentation happens to list enum labels.
  output.push('void WriteDictionary() {')
  for (const row of game.values()) {
    for (const field of row.members) {
      if (
        ![
          'Type',
          'PlaygroundType',
          'GameplaySpecialType',
          'RaceState',
          'SpawnStatus',
          'UISequence',
          'UISequence_Current',
        ].includes(field.name)
      )
        continue
      if (row.read !== 'Queue' && field.name === 'Type') continue
      field.labels?.forEach((label, i) => {
        if (!/^\w+::\w+$/.test(field.type) || !/^[A-Za-z]\w+$/.test(label))
          return
        output.push(
          `  if (selected[${field.slot}]) EnumCode(${row.id}, ${field.id}, ${i}, int(${field.type}::${label}));`
        )
      })
    }
  }
  output.push('}')
  for (const row of game.values()) {
    if (row.c === 'CGameCtnApp') continue // GetApp() supplies the cast root.
    if (row.links?.PendingEvents) output.push(queueReader(row, game))
    if (layerApps.has(row.c) || row.c === 'CGamePlaygroundUIConfig')
      output.push(layerQueues(row, game))
    output.push(reader(row, game))
    if (row.c === 'NSceneVehiclePhy_SStuntFigure')
      output.push(reader(row, game, true))
  }
  output.push('}\n#endif\n')
  return output.join('\n\n').replace(/^ +\n/gm, '')
}
