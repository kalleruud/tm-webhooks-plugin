// In-memory substitutes for Openplanet. No disk or network access from the plugin.
namespace Meta {
    class Plugin { string Version = "1.2.3"; }
    Plugin@ ExecutingPlugin() { return Plugin(); }
}
namespace Time {
    uint64 Now = 100;
    int64 Stamp = 0;
    int64 ParseFormatString(const string &in format, const string &in value) { return 0; }
}
namespace Math { uint Min(uint a, uint b) { return a < b ? a : b; } }
namespace Text { int ParseInt(const string &in s) { return 0; } }
class PendingWebhook
{
    string eventId, eventType, payload;
    uint eventSequence, attempts;
    uint64 startedAt, nextAttemptAt;
    Net::HttpRequest@ request;
    PendingWebhook(CapturedEvent@ event) { eventId = event.eventId; eventType = "finish"; }
}
void sleep(uint ms) { Time::Now += ms; }
void print(const string &in message) {}
void warn(const string &in message) {}

class PlayerSnapshot { string login = "driver", playerId = "owner"; }
class RoundEntry { PlayerSnapshot player; string attemptId = "attempt"; }
class CapturedEvent
{
    string sessionId = "session", roundId = "round", eventId = "finish";
    uint durationMs = 32100;
    RoundEntry@ entry = RoundEntry();
}
class Score
{
    uint Time = 32100;
    uint NbRespawns = 1;
    array<uint> Checkpoints = {12345, 32100};
}
#if TURBO
string AdapterGameName() { return "turbo"; }
class CTrackManiaPlayer { Score@ CurRace = Score(); }
#endif
class PlayerObservation
{
#if TURBO
    CTrackManiaPlayer@ racer = CTrackManiaPlayer();
#endif
#if TMNEXT
    CSmPlayer@ racer = CSmPlayer();
#endif
    PlayerSnapshot@ player = PlayerSnapshot();
    uint respawnCount = 1;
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
        string String() { return ""; }
        string ResponseHeader(const string &in key) { return ""; }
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
    uint64 FileSize(const string &in path) { return string(files[path]).Length; }
    enum FileMode { Read, Write }
    class File
    {
        string path;
        File(const string &in file, FileMode mode) { path = file; }
        uint64 Size() { return FileSize(path); }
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
