public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogEvent: Hashable, Sendable, JSON.Coded {
        public var timestamp: Int64?
        public var message: String?

        public init(timestamp: Int64? = nil, message: String? = nil) {
            self.timestamp = timestamp
            self.message = message
        }
    }
}
