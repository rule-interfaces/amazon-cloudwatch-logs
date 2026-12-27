public import JSON

extension Amazon.CloudWatchLogs {
    public enum GetLogObjectResponseStream: Hashable, Sendable, JSON.Coded {
        indirect case fields(Amazon.CloudWatchLogs.FieldsData)
        case other(JSON)
    }
}

extension Amazon.CloudWatchLogs.GetLogObjectResponseStream {
    public static var coder: Amazon.CloudWatchLogs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if Amazon.CloudWatchLogs.has(json, ["fields"]) { return .fields(try Amazon.CloudWatchLogs.FieldsData.coder.parse(json: json["fields"])) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .fields(let value): .object([("fields", try Amazon.CloudWatchLogs.FieldsData.coder.json(value))])
                case .other(let value): value
                }
            }
        )
    }
}
