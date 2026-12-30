void PutNonEmptyString(Json::Value@ json, const string &in key, const string &in value)
{
    if (value.Length > 0) json[key] = value;
}

Json::Value@ SerializePlayer(PlayerSnapshot@ player)
{
    Json::Value@ json = Json::Object();
    json["playerIndex"] = player.playerIndex;
    PutNonEmptyString(json, "name", player.name);
    PutNonEmptyString(json, "login", player.login);
    PutNonEmptyString(json, "localId", player.localId);
    PutNonEmptyString(json, "accountId", player.accountId);
    return json;
}

bool IsFinitePosition(const vec3 &in position)
{
    return !Math::IsNaN(position.x) && !Math::IsInf(position.x) &&
        !Math::IsNaN(position.y) && !Math::IsInf(position.y) &&
        !Math::IsNaN(position.z) && !Math::IsInf(position.z);
}

Json::Value@ SerializePosition(const vec3 &in position)
{
    Json::Value@ json = Json::Object();
    json["x"] = position.x;
    json["y"] = position.y;
    json["z"] = position.z;
    return json;
}

void PutPositions(Json::Value@ json, const string &in key, const array<vec3> &in positions)
{
    if (positions.Length == 0) return;
    Json::Value@ list = Json::Array();
    for (uint i = 0; i < positions.Length; i++) {
        if (!IsFinitePosition(positions[i])) return;
        list.Add(SerializePosition(positions[i]));
    }
    json[key] = list;
}

Json::Value@ SerializeAttempt(AttemptSnapshot@ attempt)
{
    Json::Value@ json = Json::Object();
    json["playerIndex"] = attempt.playerIndex;
    json["attemptId"] = attempt.attemptId;
    json["participantId"] = attempt.participantId;
    PutNonEmptyString(json, "sessionId", attempt.sessionId);
    PutNonEmptyString(json, "turnId", attempt.turnId);
    return json;
}

Json::Value@ SerializeMap(MapSnapshot@ map)
{
    if (map is null) return Json::Value();

    Json::Value@ json = Json::Object();
    json["name"] = map.name;
    json["uid"] = map.uid;
    json["author"] = map.author;
    json["environment"] = map.environment;
    json["type"] = map.mapType;
    PutNonEmptyString(json, "level", map.level);
    json["isLaps"] = map.isLaps;
    if (map.isLaps && map.totalLaps > 0) json["totalLaps"] = map.totalLaps;
    json["checkpointsPerLap"] = map.checkpointsPerLap;
    if (map.landmarks !is null) {
        if (map.landmarks.hasStart && IsFinitePosition(map.landmarks.start)) {
            json["startPosition"] = SerializePosition(map.landmarks.start);
        }
        PutPositions(json, "checkpointPositions", map.landmarks.checkpoints);
        PutPositions(json, "finishPositions", map.landmarks.finishes);
    }
    Json::Value@ medals = Json::Object();
    medals["author"] = map.authorTime;
    medals["gold"] = map.goldTime;
    medals["silver"] = map.silverTime;
    medals["bronze"] = map.bronzeTime;
    json["medalTimesMs"] = medals;
    return json;
}

Json::Value@ SerializeMode(ModeSnapshot@ mode)
{
    if (mode is null) return Json::Value();

    Json::Value@ json = Json::Object();
    json["name"] = mode.name;
    PutNonEmptyString(json, "type", mode.modeType);
    return json;
}

string SerializeEvent(CapturedEvent@ event)
{
    Json::Value@ json = Json::Object();
    PutNonEmptyString(json, "schemaVersion", SCHEMA_VERSION);
    PutNonEmptyString(json, "type", event.eventType);
    PutNonEmptyString(json, "eventId", event.eventId);
    json["sequence"] = event.sequence;
    PutNonEmptyString(json, "occurredAt", event.occurredAt);
    if (event.eventType != "score" && event.eventType != "player_name") {
        json["durationMs"] = event.durationMs;
        Json::Value@ round = Json::Object();
        PutNonEmptyString(round, "roundId", event.roundId);
        round["totalPlayers"] = event.totalPlayers;
        json["round"] = round;
    }
    Json::Value@ source = Json::Object();
    PutNonEmptyString(source, "pluginName", PLUGIN_NAME);
    PutNonEmptyString(source, "pluginVersion", Meta::ExecutingPlugin().Version);
    PutNonEmptyString(source, "game", AdapterGameName());
    json["source"] = source;

    if (event.eventType == "player_name") {
        json["sessionId"] = event.sessionId;
        json["participantId"] = event.participantId;
        json["name"] = event.player.name;
    } else if (event.eventType == "score") {
        json["sessionId"] = event.sessionId;
        json["mapUid"] = event.mapUid;
        json["mode"] = event.scoreMode;
        if (event.scoreMode == "arcade") {
            json["turnId"] = event.turnId;
            Json::Value@ player = Json::Object();
            player["name"] = event.player.name;
            json["player"] = player;
            Json::Value@ attempts = Json::Array();
            for (uint i = 0; i < event.attemptIds.Length; i++) attempts.Add(event.attemptIds[i]);
            json["attemptIds"] = attempts;
            json["captureComplete"] = event.captureComplete;
            Json::Value@ participants = Json::Array();
            for (uint i = 0; i < event.participantIds.Length; i++) participants.Add(event.participantIds[i]);
            json["participantIds"] = participants;
        } else if (event.scoreMode == "hot-seat") {
            json["participantId"] = event.participantId;
            json["attemptId"] = event.attemptId;
            if (event.player.name.Length > 0) {
                Json::Value@ player = Json::Object();
                player["name"] = event.player.name;
                json["player"] = player;
            }
            Json::Value@ result = Json::Object();
            result["status"] = "finished";
            result["timeMs"] = event.timeMs;
            json["result"] = result;
        }
    } else if (event.eventType == "start") {
        Json::Value@ players = Json::Array();
        for (uint i = 0; i < event.players.Length; i++) players.Add(SerializePlayer(event.players[i]));
        json["players"] = players;
        Json::Value@ attempts = Json::Array();
        for (uint i = 0; i < event.attempts.Length; i++) attempts.Add(SerializeAttempt(event.attempts[i]));
        json["attempts"] = attempts;
        json["map"] = SerializeMap(event.map);
        json["mode"] = SerializeMode(event.mode);
    } else if (event.eventType == "end") {
        PutNonEmptyString(json, "endReason", event.endReason);
    } else {
        json["player"] = SerializePlayer(event.player);
        json["attempt"] = SerializeAttempt(event.attempt);
        if (event.eventType != "first_throttle") {
            Json::Value@ checkpoint = Json::Object();
            checkpoint["checkpointIndex"] = event.checkpointIndex;
            checkpoint["checkpointLapIndex"] = event.checkpointLapIndex;
            checkpoint["lapNumber"] = event.lapNumber;
            if (event.theoreticalDurationMs >= 0) checkpoint["theoreticalDurationMs"] = event.theoreticalDurationMs;
            if (event.lostMs >= 0) checkpoint["lostMs"] = event.lostMs;
            json["checkpoint"] = checkpoint;
        }
    }
    return Json::Write(json);
}
