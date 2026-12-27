public import JSON

extension Amazon.CloudWatchLogs {
    public enum HttpAuthentication: Hashable, Sendable, JSON.Coded {
        indirect case apiKey(Amazon.CloudWatchLogs.ApiKeyAuthentication)
        indirect case bearerToken(Amazon.CloudWatchLogs.BearerTokenAuthentication)
        indirect case httpBasic(Amazon.CloudWatchLogs.HttpBasicAuthentication)
        case other(JSON)
    }
}

extension Amazon.CloudWatchLogs.HttpAuthentication {
    public static var coder: Amazon.CloudWatchLogs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if Amazon.CloudWatchLogs.has(json, ["apiKey"]) { return .apiKey(try Amazon.CloudWatchLogs.ApiKeyAuthentication.coder.parse(json: json["apiKey"])) }
                if Amazon.CloudWatchLogs.has(json, ["bearerToken"]) { return .bearerToken(try Amazon.CloudWatchLogs.BearerTokenAuthentication.coder.parse(json: json["bearerToken"])) }
                if Amazon.CloudWatchLogs.has(json, ["httpBasic"]) { return .httpBasic(try Amazon.CloudWatchLogs.HttpBasicAuthentication.coder.parse(json: json["httpBasic"])) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .apiKey(let value): .object([("apiKey", try Amazon.CloudWatchLogs.ApiKeyAuthentication.coder.json(value))])
                case .bearerToken(let value): .object([("bearerToken", try Amazon.CloudWatchLogs.BearerTokenAuthentication.coder.json(value))])
                case .httpBasic(let value): .object([("httpBasic", try Amazon.CloudWatchLogs.HttpBasicAuthentication.coder.json(value))])
                case .other(let value): value
                }
            }
        )
    }
}
