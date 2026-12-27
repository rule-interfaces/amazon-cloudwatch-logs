public import JSON

extension Amazon.CloudWatchLogs {
    public enum StartLiveTailResponseStream: Hashable, Sendable, JSON.Coded {
        indirect case sessionStart(Amazon.CloudWatchLogs.LiveTailSessionStart)
        indirect case sessionUpdate(Amazon.CloudWatchLogs.LiveTailSessionUpdate)
        case other(JSON)
    }
}

extension Amazon.CloudWatchLogs.StartLiveTailResponseStream {
    public static var coder: Amazon.CloudWatchLogs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if Amazon.CloudWatchLogs.has(json, ["sessionStart"]) { return .sessionStart(try Amazon.CloudWatchLogs.LiveTailSessionStart.coder.parse(json: json["sessionStart"])) }
                if Amazon.CloudWatchLogs.has(json, ["sessionUpdate"]) { return .sessionUpdate(try Amazon.CloudWatchLogs.LiveTailSessionUpdate.coder.parse(json: json["sessionUpdate"])) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .sessionStart(let value): .object([("sessionStart", try Amazon.CloudWatchLogs.LiveTailSessionStart.coder.json(value))])
                case .sessionUpdate(let value): .object([("sessionUpdate", try Amazon.CloudWatchLogs.LiveTailSessionUpdate.coder.json(value))])
                case .other(let value): value
                }
            }
        )
    }
}
