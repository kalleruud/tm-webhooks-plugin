// Debian angelscript-dev. Bridge the Openplanet string/array spelling used by
// the binary reader to the upstream AngelScript add-ons.
#include <angelscript.h>
#include <angelscript/scriptarray.h>
#include <angelscript/scriptdictionary.h>
#include <angelscript/scriptstdstring.h>
#include <algorithm>
#include <fstream>
#include <iostream>
#include <string>

using namespace AngelScript;
using namespace std;

string load(const string& path) {
    ifstream f(path, ios::binary);
    if (!f) throw runtime_error("missing input");
    return {istreambuf_iterator<char>(f), {}};
}
void message(const asSMessageInfo* m, void*) {
    cerr << m->section << ':' << m->row << ' ' << m->message << endl;
}
string lower(string s) {
    transform(s.begin(), s.end(), s.begin(), [](unsigned char c){return tolower(c);});
    return s;
}
string lowercase(const string& s) { return lower(s); }
bool starts(const string& x, const string& s) { return s.starts_with(x); }
bool endsWith(const string& x, const string& s) { return s.ends_with(x); }
bool containsText(const string& x, const string& s) { return s.find(x) != string::npos; }
string replaced(const string& from, const string& to, const string& s) {
    string result = s;
    if (!from.empty()) for (size_t i = 0; (i = result.find(from,i)) != string::npos; i += to.size())
        result.replace(i,from.size(),to);
    return result;
}
void check(bool b, const string& test) {
    if (!b) asGetActiveContext()->SetException(test.c_str());
}

int main(int argc, char** argv) {
    auto engine = asCreateScriptEngine();
    engine->SetMessageCallback(asFUNCTION(message), nullptr, asCALL_CDECL);
    RegisterStdString(engine);
    RegisterScriptArray(engine,true);
    RegisterScriptDictionary(engine);
    engine->RegisterObjectMethod("string","bool Contains(const string &in) const", asFUNCTION(containsText), asCALL_CDECL_OBJLAST);
    engine->RegisterObjectMethod("string","string Replace(const string &in,const string &in) const", asFUNCTION(replaced), asCALL_CDECL_OBJLAST);
    engine->RegisterObjectMethod("string","string ToLower() const", asFUNCTION(lowercase), asCALL_CDECL_OBJLAST);
    engine->RegisterObjectMethod("string","bool StartsWith(const string &in) const", asFUNCTION(starts), asCALL_CDECL_OBJLAST);
    engine->RegisterObjectMethod("string","bool EndsWith(const string &in) const", asFUNCTION(endsWith), asCALL_CDECL_OBJLAST);
    engine->RegisterGlobalFunction("string load(const string &in)",asFUNCTION(load),asCALL_CDECL);
    engine->RegisterGlobalFunction("void check(bool, const string &in)",asFUNCTION(check),asCALL_CDECL);
    auto mod = engine->GetModule("test",asGM_ALWAYS_CREATE);
    for(int i=1;i<argc;i++) mod->AddScriptSection(argv[i],load(argv[i]).c_str());
    if(mod->Build()<0) return 1;
    auto ctx = engine->CreateContext();
    if(ctx->Prepare(mod->GetFunctionByDecl("void test()")) < 0) return 1;
    if(ctx->Execute()!=asEXECUTION_FINISHED) {
        cerr << ctx->GetExceptionString() << " at line " << ctx->GetExceptionLineNumber() << endl;
        return 1;
    }
    ctx->Release();
    engine->ShutDownAndRelease();
}
