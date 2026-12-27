public import JSON

extension Amazon.CloudWatchLogs {
    public enum IntegrationDetails: Hashable, Sendable, JSON.Coded {
        indirect case openSearchIntegrationDetails(Amazon.CloudWatchLogs.OpenSearchIntegrationDetails)
        case other(JSON)
    }
}

extension Amazon.CloudWatchLogs.IntegrationDetails {
    public static var coder: Amazon.CloudWatchLogs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if Amazon.CloudWatchLogs.has(json, ["openSearchIntegrationDetails"]) {
                    return .openSearchIntegrationDetails(try Amazon.CloudWatchLogs.OpenSearchIntegrationDetails.coder.parse(json: json["openSearchIntegrationDetails"]))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .openSearchIntegrationDetails(let value): .object([("openSearchIntegrationDetails", try Amazon.CloudWatchLogs.OpenSearchIntegrationDetails.coder.json(value))])
                case .other(let value): value
                }
            }
        )
    }
}
