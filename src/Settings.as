[Setting name="Base URL" description="Receiver base, e.g. https://example.org/api. Events go to /webhook and optional files to /ghost. Leave empty to disable capture." category="Webhook"]
string Setting_BaseUrl = "";

// Legacy full URL, read only for upgrades.
[Setting hidden]
string Setting_EndpointUrl = "";

[Setting name="Authentication token" description="Optional bearer token shared by events and file uploads. The value is never logged." category="Webhook" password]
string Setting_AuthenticationToken = "";

[Setting name="Archive finished runs" category="Ghosts" description="Save original local run files in plugin storage while webhooks are enabled. Turbo needs an Arcade save. Next also saves a game replay."]
bool Setting_ArchiveGhosts = false;

#if TURBO
[Setting name="Include manually saved replays" category="Ghosts" description="Also match new single-ghost replays in Replays/Replays. Replay files can include maps and personal data."]
bool Setting_ManualReplays = false;
#endif

[Setting name="Upload archived files" category="Ghosts" description="Send new archives to /ghost over HTTPS with the webhook token. Files may include player identifiers, inputs and map data. Leave off to keep files local."]
bool Setting_UploadGhosts = false;

string ReceiverBaseUrl(string url)
{
    uint start = url.StartsWith("https://") ? 8 : (url.StartsWith("http://") ? 7 : 0);
    if (start == 0 || url.Length <= start || url.SubStr(start, 1) == "/") return "";
    if (url.Contains("?") || url.Contains("#")) return "";
    while (url.EndsWith("/")) url = url.SubStr(0, url.Length - 1);
    return url;
}

void MigrateWebhookEndpoint()
{
    if (Setting_EndpointUrl.Length == 0) return;
    if (Setting_BaseUrl.Length == 0) {
        string old = Setting_EndpointUrl;
        string base = old.EndsWith("/webhook") ? ReceiverBaseUrl(old.SubStr(0, old.LastIndexOf("/"))) : "";
        if (base.Length == 0 || base + "/webhook" != old) {
            warn("[config] Custom webhook endpoint paused. Set Webhook > Base URL and check the authentication token.");
            return;
        }
        Setting_BaseUrl = base;
    }
    // Clearing the new setting later must never reactivate an old endpoint.
    Setting_EndpointUrl = "";
}

bool CaptureEnabled() { return ReceiverBaseUrl(Setting_BaseUrl).Length > 0; }

Net::HttpRequest@ ReceiverPost(const string &in path, const string &in payload)
{
    auto request = Net::HttpRequest();
    request.Url = ReceiverBaseUrl(Setting_BaseUrl) + path;
    request.Redirect = false;
    request.Method = Net::HttpMethod::Post;
    request.Headers["Content-Type"] = "application/json; charset=utf-8";
    if (Setting_AuthenticationToken.Length > 0)
        request.Headers["Authorization"] = "Bearer " + Setting_AuthenticationToken;
    request.Body = payload;
    return request;
}
