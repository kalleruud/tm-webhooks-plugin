[Setting name="Endpoint URL" description="Webhook destination. Capture is disabled while empty." category="Webhook"]
string Setting_EndpointUrl = "";

[Setting name="Authentication token" description="Optional bearer token. The value is never logged." category="Webhook" password]
string Setting_AuthenticationToken = "";

[Setting name="Archive finished runs" category="Ghosts" description="Save original local run files in plugin storage while webhooks are enabled. Turbo needs an Arcade save. Next also saves a game replay."]
bool Setting_ArchiveGhosts = false;

#if TURBO
[Setting name="Include manually saved replays" category="Ghosts" description="Also match new single-ghost replays in Replays/Replays. Replay files can include maps and personal data."]
bool Setting_ManualReplays = false;
#endif

[Setting name="File delivery URL" category="Ghosts" description="Optional HTTPS URL for original files, including embedded identifiers and inputs. Leave empty to keep files local. Uses a separate token."]
string Setting_GhostUrl = "";

[Setting name="File delivery token" category="Ghosts" description="Optional bearer token used only for file delivery." password]
string Setting_GhostToken = "";
