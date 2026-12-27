public import JSON

extension Amazon.CloudWatchLogs {
    public enum ResourceConfig: Hashable, Sendable, JSON.Coded {
        indirect case openSearchResourceConfig(Amazon.CloudWatchLogs.OpenSearchResourceConfig)
        case other(JSON)
    }
}

extension Amazon.CloudWatchLogs.ResourceConfig {
    public static var coder: Amazon.CloudWatchLogs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if Amazon.CloudWatchLogs.has(json, ["openSearchResourceConfig"]) {
                    return .openSearchResourceConfig(try Amazon.CloudWatchLogs.OpenSearchResourceConfig.coder.parse(json: json["openSearchResourceConfig"]))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .openSearchResourceConfig(let value): .object([("openSearchResourceConfig", try Amazon.CloudWatchLogs.OpenSearchResourceConfig.coder.json(value))])
                case .other(let value): value
                }
            }
        )
    }
}
