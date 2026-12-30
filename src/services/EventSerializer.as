void PutNonEmptyString(Json::Value@ json, const string &in key, const string &in value)
{
    if (value.Length > 0) json[key] = value;
}

Json::Value@ SerializePlayer(const string &in playerId, const string &in confirmedName = "")
{
    Json::Value@ json = Json::Object();
    json["playerId"] = playerId;
    PutNonEmptyString(json, "name", confirmedName);
    return json;
}

Json::Value@ SerializeEntry(RoundEntry@ entry, bool includeProfile)
{
    PlayerSnapshot@ player = entry.player;
    Json::Value@ snapshot = SerializePlayer(player.playerId, includeProfile ? player.confirmedName : "");
    if (includeProfile && (player.profileName.Length > 0 || player.login.Length > 0 || player.localId.Length > 0 || player.accountId.Length > 0)) {
        Json::Value@ profile = Json::Object();
        PutNonEmptyString(profile, "name", player.profileName);
        PutNonEmptyString(profile, "login", player.login);
        PutNonEmptyString(profile, "localId", player.localId);
        PutNonEmptyString(profile, "accountId", player.accountId);
        snapshot["profile"] = profile;
    }
    Json::Value@ json = Json::Object();
    json["player"] = snapshot;
    json["attemptId"] = entry.attemptId;
    if (entry.vehicle !is null) json["vehicle"] = SerializeVehicle(entry.vehicle);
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

Json::Value@ SerializeVehicle(const VehicleSnapshot@ vehicle)
{
    Json::Value@ json = Json::Object();
    json["speedKmh"] = vehicle.speedKmh;
    json["position"] = SerializePosition(vehicle.position);
    return json;
}

Json::Value@ SerializeStatistics(DrivingStatistics@ stats)
{
    Json::Value@ json = Json::Object();
    if (stats.peak.speedKmh >= 0) json["topSpeedKmh"] = stats.peak.speedKmh;
    if (stats.peak.flyingMeters >= 0) json["longestJumpMeters"] = stats.peak.flyingMeters;
    if (stats.peak.flyingMs >= 0) json["longestAirTimeMs"] = stats.peak.flyingMs;
    if (stats.peak.skiddingMeters >= 0) json["longestSkidMeters"] = stats.peak.skiddingMeters;
    if (stats.peak.skiddingMs >= 0) json["longestSkidTimeMs"] = stats.peak.skiddingMs;
    if (stats.airTimeMs >= 0) json["airTimeMs"] = stats.airTimeMs;
    if (stats.skiddingTimeMs >= 0) json["skiddingTimeMs"] = stats.skiddingTimeMs;
    return json;
}

string SerializeEvent(CapturedEvent@ event)
{
    Json::Value@ json = Json::Object();
    string version = Meta::ExecutingPlugin().Version;
    PutNonEmptyString(json, "schemaVersion", version);
    PutNonEmptyString(json, "type", event.eventType);
    PutNonEmptyString(json, "eventId", event.eventId);
    json["sessionId"] = event.sessionId;
    PutNonEmptyString(json, "turnId", event.turnId);
    json["sequence"] = event.sequence;
    PutNonEmptyString(json, "occurredAt", event.occurredAt);
    Json::Value@ source = Json::Object();
    PutNonEmptyString(source, "pluginName", PLUGIN_NAME);
    PutNonEmptyString(source, "pluginVersion", version);
    PutNonEmptyString(source, "game", AdapterGameName());
    json["source"] = source;
    if (event.vehicle !is null) json["vehicle"] = SerializeVehicle(event.vehicle);

    if (event.eventType == "player_name" || event.eventType == "score") {
        json["player"] = SerializePlayer(event.playerId, event.confirmedName);
        if (event.eventType == "player_name") return Json::Write(json);

        if (event.turnId.Length == 0) json["durationMs"] = event.durationMs;
        Json::Value@ attempts = Json::Array();
        for (uint i = 0; i < event.attemptIds.Length; i++) attempts.Add(event.attemptIds[i]);
        json["attemptIds"] = attempts;
        return Json::Write(json);
    }

    json["roundId"] = event.roundId;
    if (!event.entries.IsEmpty()) {
        Json::Value@ entries = Json::Array();
        for (uint i = 0; i < event.entries.Length; i++) entries.Add(SerializeEntry(event.entries[i], event.eventType == "round_start"));
        json["entries"] = entries;
    }
    if (event.eventType == "round_start") {
        json["map"] = SerializeMap(event.map);
        json["mode"] = SerializeMode(event.mode);
        return Json::Write(json);
    }

    json["durationMs"] = event.durationMs;
    if (event.eventType == "round_end") {
        PutNonEmptyString(json, "endReason", event.endReason);
    } else {
        json["player"] = SerializePlayer(event.entry.player.playerId);
        json["attemptId"] = event.entry.attemptId;
        if (event.eventType == "finish" && event.statistics !is null && event.statistics.HasReadings()) {
            json["statistics"] = SerializeStatistics(event.statistics);
        }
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
