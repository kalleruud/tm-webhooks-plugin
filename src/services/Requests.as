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

Net::HttpRequest@ EventPost(PendingWebhook@ event)
{
    auto request = ReceiverPost("/webhook", event.payload);
    request.Headers["event-type"] = event.eventType;
    request.Headers["event-id"] = event.eventId;
    request.Headers["event-sequence"] = tostring(event.eventSequence);
    request.Headers["schema-version"] = Meta::ExecutingPlugin().Version;
    return request;
}
