// In-memory substitutes for Openplanet. No disk or network access from the plugin.
namespace Meta {
    class Plugin { string Version = "1.2.3"; }
    Plugin@ ExecutingPlugin() { return Plugin(); }
}
namespace Time { uint64 Now = 100; }
class PendingWebhook
{
    string eventId = "abc", eventType = "finish", payload = "{}";
    uint eventSequence = 7;
}
void sleep(uint ms) { Time::Now += ms; }
void print(const string &in message) {}
void warn(const string &in message) {}

class vec3 { float x, y, z; }
class CGamePlayer {}
class CGamePlayground { array<CGamePlayer@> Players; }
string CreateUuidV4() { return "finish"; }
string OccurredAtUtc() { return ""; }

CapturedEvent@ FinishEvent()
{
    CapturedEvent event("finish", EventSession());
    event.sessionId = "session";
    event.roundId = "round";
    event.durationMs = 32100;
    @event.entry = RoundEntry();
    event.entry.attemptId = "attempt";
    event.entry.player.login = "driver";
    event.entry.player.playerId = "owner";
    return event;
}
class Score
{
    uint Time = 32100;
    uint NbRespawns = 1;
    array<uint> Checkpoints = {12345, 32100};
}
#if TURBO
string AdapterGameName() { return "turbo"; }
class CTrackManiaPlayer : CGamePlayer { Score@ CurRace = Score(); }
#endif
PlayerObservation@ DriverState()
{
    PlayerObservation state;
#if TURBO
    @state.attempt = DriverAttempt(CTrackManiaPlayer(), 1, 0);
#endif
#if TMNEXT
    @state.attempt = DriverAttempt(CSmPlayer(), 1, 0);
#endif
    state.player.login = "driver";
    state.respawnCount = 1;
    return state;
}

// Identity transforms let the tests check byte flow, not the host's codecs.
namespace Crypto { string Sha256(const string &in data) { return data; } }
namespace Text { string EncodeBase64(const string &in data) { return data; } }
namespace Json
{
    dictionary@ Object() { return dictionary(); }
    dictionary@ sent;
    string Write(dictionary@ obj) { @sent = obj; return string(obj["data"]); }
}
namespace Net
{
    enum HttpMethod { Post }
    class HttpRequest
    {
        string Url, Body;
        dictionary Headers;
        HttpMethod Method;
        bool Redirect = true, done, cancelled;
        void Start() {}
        void Cancel() { cancelled = true; }
        bool Finished() { return done; }
        int ResponseCode() { return 204; }
    }
}

class MemoryBuffer
{
    string data;
    void Seek(uint offset) {}
    uint64 GetSize() { return data.Length; }
    string ReadString(uint64 size) { return data; }
    void WriteFromBase64(const string &in bytes) { data = bytes; }
}
namespace IO
{
    dictionary files;
    string unreadable;
    string FromUserGameFolder(const string &in file) { return "game/" + file; }
    string FromStorageFolder(const string &in file) { return "storage/" + file; }
    bool FileExists(const string &in path) { return files.exists(path); }
    bool FolderExists(const string &in path) { return true; }
    void CreateFolder(const string &in path, bool recursive) {}
    array<string> paths;
    array<string>@ IndexFolder(const string &in path, bool recursive) { return paths; }
    void Move(const string &in path, const string &in target)
    {
        files[target] = string(files[path]);
        files.delete(path);
    }
    enum FileMode { Read, Write }
    class File
    {
        string path;
        File(const string &in file, FileMode mode)
        {
            check(mode == FileMode::Write || (FileExists(file) && file != unreadable), "unreadable file");
            path = file;
        }
        uint64 Size() { return string(files[path]).Length; }
        MemoryBuffer@ Read(uint64 size)
        {
            MemoryBuffer buffer;
            buffer.data = string(files[path]);
            return buffer;
        }
        void Write(MemoryBuffer@ buffer) { files[path] = buffer.data; }
        void Close() {}
    }
}
string tostring(uint i) { return "" + i; }
