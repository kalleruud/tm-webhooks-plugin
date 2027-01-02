// Exercise the production event and file senders with the same settings.
void VerifyDelivery()
{
    check(!CaptureEnabled() && !Setting_UploadGhosts && !Setting_ArchiveGhosts, "capture and uploads default off");
    string base = "https://receiver.invalid/api";
    Setting_EndpointUrl = "https://receiver.invalid/events";
    MigrateWebhookEndpoint();
    check(!CaptureEnabled(), "pause custom endpoints instead of redirecting");
    Setting_EndpointUrl = base + "/webhook/";
    MigrateWebhookEndpoint();
    check(!CaptureEnabled(), "a trailing slash on the old route can be significant");
    Setting_EndpointUrl = base + "/webhook";
    MigrateWebhookEndpoint();
    check(Setting_BaseUrl == base && Setting_EndpointUrl == "", "migrate existing webhook URL once");
    Setting_BaseUrl = "";
    MigrateWebhookEndpoint();
    check(!CaptureEnabled(), "clearing the base stays disabled");
    Setting_BaseUrl = "https://receiver.invalid/?key=value";
    check(!CaptureEnabled(), "do not append a route inside a query");
    Setting_BaseUrl = "https://webhook/";
    check(ReceiverBaseUrl(Setting_BaseUrl) == "https://webhook", "preserve hostname");
    Setting_ArchiveGhosts = true;
    Setting_BaseUrl = "http://127.0.0.1:8766";
    auto local = EventPost(PendingWebhook());
    check(local.Url == "http://127.0.0.1:8766/webhook" && !local.Headers.Exists("Authorization"), "LAN events");
    Setting_UploadGhosts = true;
    RunGhost::SyncSettings();
    CapturedEvent event;
    event.eventId = "lan";
    RunGhost::Archive(RunGhost::Finish(event, "track"), load("replay"), true);
    check(RunGhost::uploads.Length == 0 && IO::FileExists("storage/Ghosts/attempt-lan.Replay.Gbx"), "HTTP stays local");

    Setting_BaseUrl = base + "/";
    Setting_AuthenticationToken = "test-token";
    RunGhost::SyncSettings();
    auto race = EventPost(PendingWebhook());
    event.eventId = "secure";
    RunGhost::Archive(RunGhost::Finish(event, "track"), load("replay"), true);
    RunGhost::Deliver();
    auto file = RunGhost::uploads[0].request;
    check(race.Url == base + "/webhook" && file.Url == base + "/ghost", "preserve base path");
    check(string(race.Headers["Authorization"]) == "Bearer test-token" &&
        string(file.Headers["Authorization"]) == "Bearer test-token", "one token for both requests");
    check(!race.Redirect && !file.Redirect && string(race.Headers["event-id"]) == "abc" &&
        !file.Headers.Exists("event-id"), "event-only headers, no redirects");

    check(string(race.Headers["schema-version"]) == Meta::ExecutingPlugin().Version &&
        !file.Headers.Exists("schema-version"), "only events declare the event schema");

    Setting_BaseUrl = "https://other.invalid/api";
    RunGhost::SyncSettings();
    check(file.cancelled && RunGhost::uploads.Length == 0, "settings change cancels file work");
    Setting_BaseUrl = base;
    Setting_AuthenticationToken = "";
    RunGhost::SyncSettings();
    event.eventId = "deleted";
    RunGhost::Archive(RunGhost::Finish(event, "track"), load("replay"), true);
    IO::files.delete(RunGhost::uploads[0].path);
    event.eventId = "anonymous";
    RunGhost::Archive(RunGhost::Finish(event, "track"), load("replay"), true);
    RunGhost::Deliver();
    check(RunGhost::uploads.Length == 1, "drop missing archive");
    RunGhost::Deliver();
    @file = RunGhost::uploads[0].request;
    check(file.Url == base + "/ghost" && !file.Headers.Exists("Authorization"), "no token on anonymous upload");
    Setting_UploadGhosts = false;
    RunGhost::SyncSettings();
    check(file.cancelled && RunGhost::uploads.Length == 0, "opting out stops uploads");
    RunGhost::Stop();
}
