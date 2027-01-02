// The Openplanet API that src/ calls, kept in memory. Everything the plugin does
// that someone can see becomes one JSON line: requests, archives and warnings.
int frame;
const float NaN = float(parseFloat("nan"));

void Say(const string &in type, const string &in fields)
{
    emit("{\"at\":" + frame + ",\"type\":\"" + type + "\"" + fields + "}");
}
void print(const string &in) {}
void warn(const string &in text)
{
    Say(text.SubStr(0, text.IndexOf("]") + 1), ",\"text\":" + Json::Quote(text));
}

string tostring(uint64 v) { return "" + v; }
class vec3 { float x, y, z; vec3() {} vec3(float a, float b, float c) { x = a; y = b; z = c; } }
class MwId { uint Value; }
class CGamePlayer {}
class CGamePlayground { array<CGamePlayer@> Players; array<CGameTerminal@> GameTerminals = {CGameTerminal()}; }
class CGameCtnChallenge
{
    string MapName = "Example Map", IdName = "ExampleMapUid", AuthorNickName = "Mapper", CollectionName = "Stadium", MapType = "Trackmania\\TM_Race";
    uint Difficulty = 2, TMObjective_NbLaps, TMObjective_AuthorTime = 25000, TMObjective_GoldTime = 28000, TMObjective_SilverTime = 32000, TMObjective_BronzeTime = 40000;
    bool TMObjective_IsLapRace;
}
class CGameCtnApp { CGamePlayground@ CurrentPlayground; CGameCtnNetwork@ Network; }

namespace Math {
    int Max(int a, int b) { return a > b ? a : b; }
    uint Max(uint a, uint b) { return a > b ? a : b; }
    int Min(int a, int b) { return a < b ? a : b; }
    uint Min(uint a, uint b) { return a < b ? a : b; }
    bool IsNaN(float v) { return v != v; }
    bool IsInf(float v) { return v > 3.4e38f || v < -3.4e38f; }
    uint seed = 1;
    int Rand(int a, int b) { seed = seed * 1103515245 + 12345; return a + int((seed >> 16) % uint(b - a)); }
}
namespace Time {
    uint64 Now, FrameCount;
    int64 get_Stamp() property { return 1767225600 + int64(Now / 1000); }
    string FormatStringUTC(const string &in format, int64 stamp) { return utc(format, stamp); }
    // Any HTTP date in a scenario means seven seconds from now.
    int64 ParseFormatString(const string &in, const string &in) { return Stamp + 7; }
}
namespace Text {
    int ParseInt(const string &in s) { return int(parseInt(s)); }
    string EncodeBase64(const string &in data) { return encode(data); }
}
// run.mjs supplies the real digest of each file. Other input stays distinct.
namespace Crypto {
    dictionary digests;
    string Sha256(const string &in data) { string digest; return digests.get(data, digest) ? digest : data; }
}
namespace Meta {
    class Plugin { string Version = "1.1.0"; }
    Plugin plugin;
    Plugin@ ExecutingPlugin() { return plugin; }
}

namespace Json {
    enum Type { Null, String, Number, Object, Array }
    class Value {
        Type type = Type::Null;
        string text;
        array<string> keys;
        array<Value@> items;
        Type GetType() { return type; }
        string opConv() const { return text; }
        Value@ opIndex(const string &in key) {
            int i = keys.find(key);
            if (i >= 0) return items[i];
            keys.insertLast(key);
            items.insertLast(Value());
            return items[items.length() - 1];
        }
        void Add(const Value &in v) { Value copy; copy = v; items.insertLast(copy); }
        void Add(const string &in v) { Value item; item = v; items.insertLast(item); }
        Value& opAssign(const Value &in v) { type = v.type; text = v.text; keys = v.keys; items = v.items; return this; }
        Value& opAssign(const string &in v) { type = Type::String; text = v; return this; }
        Value& opAssign(float v) { type = Type::Number; text = number(v); return this; }
        Value& opAssign(uint v) { type = Type::Number; text = "" + v; return this; }
        Value& opAssign(int v) { type = Type::Number; text = "" + v; return this; }
        Value& opAssign(bool v) { type = Type::Number; text = v ? "true" : "false"; return this; }
    }
    Value@ Object() { Value v; v.type = Type::Object; return v; }
    Value@ Array() { Value v; v.type = Type::Array; return v; }
    Value@ Parse(const string &in s) { Value v; v = s.SubStr(1, s.Length - 2); return v; }
    string Quote(const string &in s) { return "\"" + join(join(s.Split("\\"), "\\\\").Split("\""), "\\\"") + "\""; }
    string Write(Value@ v) {
        if (v.type == Type::Null) return "null";
        if (v.type == Type::Number) return v.text;
        if (v.type == Type::String) return Quote(v.text);
        array<string> parts;
        for (uint i = 0; i < v.items.length(); i++)
            parts.insertLast((v.type == Type::Object ? Quote(v.keys[i]) + ":" : "") + Write(v.items[i]));
        string body = join(parts, ",");
        return v.type == Type::Object ? "{" + body + "}" : "[" + body + "]";
    }
}

namespace Net {
    enum HttpMethod { Get, Post }
    int status = 204, fileStatus = 204; // Zero never answers.
    string retryAfter;
    class HttpRequest {
        string Url, Body;
        HttpMethod Method;
        dictionary Headers;
        bool Redirect = true;
        int code;
        void Start() {
            code = Url.EndsWith("/ghost") ? fileStatus : status;
            auto h = Json::Object();
            auto keys = Headers.getKeys();
            for (uint i = 0; i < keys.length(); i++) h[keys[i]] = string(Headers[keys[i]]);
            Say("request", ",\"url\":" + Json::Quote(Url) + ",\"redirect\":" + Redirect + ",\"post\":" + (Method == HttpMethod::Post) +
                ",\"headers\":" + Json::Write(h) + ",\"body\":" + Body);
        }
        bool Finished() { return code > 0; }
        int ResponseCode() { return code; }
        string String() { return "answer"; }
        string ResponseHeader(const string &in) { return retryAfter; }
        void Cancel() { Say("cancel", ""); }
    }
}

class MemoryBuffer
{
    string data;
    void Seek(uint64) {}
    uint64 GetSize() { return data.Length; }
    string ReadString(uint64 size) { return data.SubStr(0, int(size)); }
    void WriteFromBase64(const string &in text) { data = decode(text); }
}
// Paths are keys. The game's user folder is game/ and plugin storage is storage/.
namespace IO {
    dictionary files;
    string unreadable;
    string FromUserGameFolder(const string &in path) { return "game/" + path; }
    string FromStorageFolder(const string &in path) { return "storage/" + path; }
    bool FileExists(const string &in path) { return files.exists(path); }
    bool FolderExists(const string &in path) { return IndexFolder(path.EndsWith("/") ? path : path + "/", false).length() > 0; }
    void CreateFolder(const string &in, bool) {}
    array<string>@ IndexFolder(const string &in folder, bool)
    {
        array<string> found;
        auto paths = files.getKeys();
        for (uint i = 0; i < paths.length(); i++) {
            if (!paths[i].StartsWith(folder)) continue;
            string name = paths[i].SubStr(folder.Length);
            if (name.Contains("/")) name = name.SubStr(0, name.IndexOf("/") + 1);
            if (found.find(folder + name) < 0) found.insertLast(folder + name);
        }
        return found;
    }
    void Move(const string &in from, const string &in to)
    {
        files[to] = string(files[from]);
        files.delete(from);
        Say("archive", ",\"path\":" + Json::Quote(to) + ",\"data\":\"" + encode(string(files[to])) + "\"");
    }
    enum FileMode { Read, Write }
    class File {
        string path;
        File(const string &in name, FileMode mode)
        {
            path = name;
            if (mode == FileMode::Read && (!FileExists(path) || path == unreadable)) throw("unreadable file");
        }
        uint64 Size() { return string(files[path]).Length; }
        MemoryBuffer@ Read(uint64) { MemoryBuffer b; b.data = string(files[path]); return b; }
        void Write(MemoryBuffer@ b) { files[path] = b.data; }
        void Close() {}
    }
}

// Commands for scenarios, in both games.
void SaveFile(const string &in path, const string &in bytes) { IO::files[IO::FromUserGameFolder(path)] = bytes; }
void DeleteArchives()
{
    auto paths = IO::files.getKeys();
    for (uint i = 0; i < paths.length(); i++) if (paths[i].StartsWith("storage/")) IO::files.delete(paths[i]);
}
void Unload() { OnDestroyed(); KillCoroutines(); }

void Leave() { @GetApp().CurrentPlayground = null; }

// One game frame. The two clocks differ so the plugin cannot mix them up.
void Clock(int ms)
{
    frame = ms;
    Time::Now = 500000 + ms;
    SetGameClock();
}
void Frame()
{
    Time::FrameCount++;
    Update(0);
    Resume(Time::Now);
}
