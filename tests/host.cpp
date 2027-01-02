// Runs the plugin source outside the game: AngelScript plus the string, array,
// dictionary and coroutine names that Openplanet adds to it. No game behavior
// belongs here. That lives in tests/fakes.
#include <angelscript.h>
#include <angelscript/scriptarray.h>
#include <angelscript/scriptdictionary.h>
#include <angelscript/scripthelper.h>
#include <angelscript/scriptstdstring.h>
#include <algorithm>
#include <chrono>
#include <cstdio>
#include <cstdlib>
#include <ctime>
#include <fstream>
#include <iostream>
#include <iterator>
#include <list>
#include <map>
#include <set>
#include <sstream>
#include <thread>
#include <sys/wait.h>
#include <unistd.h>

using S = std::string;

static int length(const S &s) { return int(s.size()); }
static S substr(int at, int n, const S &s) { return at < 0 || at > length(s) ? "" : s.substr(at, n < 0 ? S::npos : n); }
static S lower(const S &in) {
    S s = in;
    std::transform(s.begin(), s.end(), s.begin(), [](unsigned char c) { return std::tolower(c); });
    return s;
}
static S trim(const S &s) {
    auto from = s.find_first_not_of(" \t\r\n");
    return from == S::npos ? "" : s.substr(from, s.find_last_not_of(" \t\r\n") - from + 1);
}
static int indexOf(const S &x, const S &s) { return int(s.find(x)); }
static int lastIndexOf(const S &x, const S &s) { return int(s.rfind(x)); }
static bool contains(const S &x, const S &s) { return s.find(x) != S::npos; }
static bool startsWith(const S &x, const S &s) { return s.starts_with(x); }
static bool endsWith(const S &x, const S &s) { return s.ends_with(x); }
static CScriptArray *split(const S &by, const S &s) {
    auto *parts = CScriptArray::Create(asGetActiveContext()->GetEngine()->GetTypeInfoByDecl("array<string>"));
    for (size_t from = 0, to = 0; to != S::npos; from = to + by.size()) {
        to = s.find(by, from);
        S part = s.substr(from, to == S::npos ? to : to - from);
        parts->InsertLast(&part);
    }
    return parts;
}

// Output and codecs used by the fakes.
static void emit(const S &line) { std::cout << line << "\n"; }
static S quote(const S &s) {
    S out = "\"";
    for (char c : s) { if (c == '"' || c == '\\') out += '\\'; out += c; }
    return out + '"';
}
static S number(double v) { std::ostringstream o; o.precision(9); o << v; return o.str(); }
static S utc(const S &format, asINT64 stamp) {
    char text[64];
    time_t t = stamp;
    return S(text, strftime(text, sizeof text, format.c_str(), gmtime(&t)));
}
static const S digits = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/";
static S encode(const S &in) {
    S out;
    for (size_t i = 0; i < in.size(); i += 3) {
        unsigned v = 0;
        for (int j = 0; j < 3; j++) v = v << 8 | (i + j < in.size() ? (unsigned char)in[i + j] : 0);
        for (int j = 0; j < 4; j++) out += i + j > in.size() ? '=' : digits[v >> (18 - 6 * j) & 63];
    }
    return out;
}
static S decode(const S &in) {
    S out;
    unsigned v = 0, bits = 0;
    for (char c : in) {
        if (c == '=') break;
        v = v << 6 | unsigned(digits.find(c));
        if ((bits += 6) >= 8) out += char(v >> (bits -= 8));
    }
    return out;
}

// Coroutines. Openplanet resumes them after Update, in start order.
struct Coroutine { asIScriptContext *context; asINT64 wake; };
static std::list<Coroutine> coroutines;
static Coroutine *current;
static std::set<std::pair<asIScriptFunction *, int>> reached;
static S name(asIScriptFunction *f) { auto *file = f ? f->GetScriptSectionName() : nullptr; return file ? file : ""; }
static void line(asIScriptContext *c, void *) { reached.emplace(c->GetFunction(0), c->GetLineNumber()); }
static asIScriptContext *prepare(asIScriptEngine *engine, asIScriptFunction *f) {
    auto *context = engine->CreateContext();
    context->Prepare(f);
    context->SetLineCallback(asFUNCTION(line), nullptr, asCALL_CDECL);
    return context;
}
static bool execute(asIScriptContext *context) {
    int state = context->Execute();
    if (state == asEXECUTION_SUSPENDED) return true;
    if (state != asEXECUTION_FINISHED) std::cerr << GetExceptionInfo(context, true) << "\n";
    return false;
}
static void startnew(asIScriptFunction *f) { coroutines.push_back({prepare(f->GetEngine(), f), 0}); f->Release(); }
static void suspendFor(asINT64 ms) {
    if (!current) return;
    current->wake = ms;
    asGetActiveContext()->Suspend();
}
static void yield() { suspendFor(0); }
static void resume(asINT64 now) {
    for (auto it = coroutines.begin(); it != coroutines.end();) {
        current = &*it;
        bool alive = true;
        if (it->wake <= now) {
            alive = execute(it->context);
            it->wake += it->wake ? now : 0;
        }
        it = alive ? std::next(it) : coroutines.erase(it);
    }
    current = nullptr;
}
static void killCoroutines() { coroutines.clear(); }

static void message(const asSMessageInfo *m, void *) {
    if (m->type == asMSGTYPE_ERROR) std::cerr << m->section << ":" << m->row << ":" << m->col << " " << m->message << "\n";
}
static void require(int result) {
    if (result < 0) { std::cerr << "Could not register the host API: " << result << "\n"; std::exit(2); }
}

// Every line of code and what the fakes declare, for the coverage and API drift checks.
static void describe(const S &path, asIScriptModule *module) {
    std::ofstream out(path);
    auto add = [&](asIScriptFunction *f) {
        if (!f || f->GetFuncType() != asFUNC_SCRIPT) return;
        // Rows before the function give -1, and so do rows after it.
        for (int row = 1, found = -1; row < 2000 && (found < 0 || f->FindNextLineWithCode(row) > 0); row++)
            if (f->FindNextLineWithCode(row) == row) out << "line " << name(f) << ":" << (found = row) << "\n";
    };
    for (asUINT i = 0; i < module->GetFunctionCount(); i++) add(module->GetFunctionByIndex(i));
    for (asUINT i = 0; i < module->GetObjectTypeCount(); i++) {
        auto *type = module->GetObjectTypeByIndex(i);
        for (asUINT j = 0; j < type->GetMethodCount(); j++) add(type->GetMethodByIndex(j, false));
        for (asUINT j = 0; j < type->GetFactoryCount(); j++) add(type->GetFactoryByIndex(j));
        auto *base = type->GetBaseType();
        for (asUINT j = base ? base->GetPropertyCount() : 0; j < type->GetPropertyCount(); j++) {
            const char *property;
            int id;
            type->GetProperty(j, &property, &id);
            out << "member " << type->GetName() << " " << property << " " << module->GetEngine()->GetTypeDeclaration(id, true) << "\n";
        }
    }
}

// Each scenario gets its own copy of the freshly compiled plugin.
static pid_t start(asIScriptModule *module, asIScriptFunction *scenario, const S &path) {
    pid_t child = fork();
    if (child < 0) { perror("fork"); std::_Exit(2); }
    if (child) return child;
    if (!freopen((path + ".out").c_str(), "w", stdout) || !freopen((path + ".err").c_str(), "w", stderr)) std::_Exit(2);
    execute(prepare(module->GetEngine(), scenario));
    std::ofstream lines(path + ".lines");
    for (auto &[f, row] : reached) lines << name(f) << ":" << row << "\n";
    lines.close();
    std::cout.flush();
    std::_Exit(0);
}

// host <folder> <script>...: compile the scripts as one plugin and run every
// global Scenario_* function. Prints the name and duration of each one when it is
// done. Anything in <folder>/<name>.err is a failure.
int main(int argc, char **argv) {
    auto *engine = asCreateScriptEngine();
    require(engine->SetMessageCallback(asFUNCTION(message), nullptr, asCALL_CDECL));
    RegisterStdString(engine);
    RegisterScriptArray(engine, true);
    // Openplanet's names must exist before array<string> is first used.
    auto array = [&](const char *d, asSFuncPtr f) { require(engine->RegisterObjectMethod("array<T>", d, f, asCALL_THISCALL)); };
    array("uint get_Length() const property", asMETHOD(CScriptArray, GetSize));
    array("bool IsEmpty() const", asMETHOD(CScriptArray, IsEmpty));
    array("void InsertLast(const T &in)", asMETHOD(CScriptArray, InsertLast));
    array("void RemoveAt(uint)", asMETHOD(CScriptArray, RemoveAt));
    array("void Resize(uint)", asMETHODPR(CScriptArray, Resize, (asUINT), void));
    RegisterStdStringUtils(engine);
    RegisterScriptDictionary(engine);
    RegisterExceptionRoutines(engine);
    auto dictionary = [&](const char *d, asSFuncPtr f, asDWORD call) { require(engine->RegisterObjectMethod("dictionary", d, f, call)); };
    dictionary("bool Exists(const string &in) const", asMETHOD(CScriptDictionary, Exists), asCALL_THISCALL);
    dictionary("void DeleteAll()", asMETHOD(CScriptDictionary, DeleteAll), asCALL_THISCALL);
    dictionary("bool Get(const string &in, ?&out) const", asMETHODPR(CScriptDictionary, Get, (const S &, void *, int) const, bool), asCALL_THISCALL);
    auto string = [&](const char *d, asSFuncPtr f) { require(engine->RegisterObjectMethod("string", d, f, asCALL_CDECL_OBJLAST)); };
    string("int get_Length() const property", asFUNCTION(length));
    string("string SubStr(int, int = -1) const", asFUNCTION(substr));
    string("string ToLower() const", asFUNCTION(lower));
    string("string Trim() const", asFUNCTION(trim));
    string("int IndexOf(const string &in) const", asFUNCTION(indexOf));
    string("int LastIndexOf(const string &in) const", asFUNCTION(lastIndexOf));
    string("bool Contains(const string &in) const", asFUNCTION(contains));
    string("bool StartsWith(const string &in) const", asFUNCTION(startsWith));
    string("bool EndsWith(const string &in) const", asFUNCTION(endsWith));
    string("array<string>@ Split(const string &in) const", asFUNCTION(split));
    auto global = [&](const char *d, asSFuncPtr f) { require(engine->RegisterGlobalFunction(d, f, asCALL_CDECL)); };
    require(engine->RegisterFuncdef("void CoroutineFunc()"));
    global("void startnew(CoroutineFunc@)", asFUNCTION(startnew));
    global("void sleep(int64)", asFUNCTION(suspendFor));
    global("void yield()", asFUNCTION(yield));
    global("void Resume(int64)", asFUNCTION(resume));
    global("void KillCoroutines()", asFUNCTION(killCoroutines));
    global("void emit(const string &in)", asFUNCTION(emit));
    global("string quote(const string &in)", asFUNCTION(quote));
    global("string number(double)", asFUNCTION(number));
    global("string utc(const string &in, int64)", asFUNCTION(utc));
    global("string encode(const string &in)", asFUNCTION(encode));
    global("string decode(const string &in)", asFUNCTION(decode));

    auto *module = engine->GetModule("plugin", asGM_ALWAYS_CREATE);
    for (int i = 2; i < argc; i++) {
        std::ifstream file(argv[i], std::ios::binary);
        S code{std::istreambuf_iterator<char>(file), {}};
        module->AddScriptSection(argv[i], code.c_str(), code.size());
    }
    if (module->Build() < 0) return 1;
    describe(S(argv[1]) + "/module.txt", module);
    using Clock = std::chrono::steady_clock;
    struct Run { S name; Clock::time_point from; };
    std::map<pid_t, Run> running;
    auto wait = [&] {
        int status = 0;
        pid_t child = ::wait(&status);
        auto &[name, from] = running[child];
        if (status) std::ofstream(S(argv[1]) + "/" + name + ".err", std::ios::app) << "The host crashed: " << status << "\n";
        // Flush now: a fork would copy what is still buffered.
        std::cout << name << " " << (Clock::now() - from) / std::chrono::milliseconds(1) << std::endl;
        running.erase(child);
    };
    for (asUINT i = 0; i < module->GetFunctionCount(); i++) {
        auto *f = module->GetFunctionByIndex(i);
        if (!startsWith("Scenario_", f->GetName())) continue;
        if (running.size() >= std::max(1u, std::thread::hardware_concurrency())) wait();
        auto from = Clock::now();
        running[start(module, f, S(argv[1]) + "/" + f->GetName())] = {f->GetName(), from};
    }
    while (!running.empty()) wait();
    std::_Exit(0);
}
