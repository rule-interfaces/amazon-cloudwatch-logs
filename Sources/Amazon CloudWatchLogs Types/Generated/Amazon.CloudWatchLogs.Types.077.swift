public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InputLogEvent: Hashable, Sendable, JSON.Coded {
        public var timestamp: Int64
        public var message: String

        public init(timestamp: Int64, message: String) {
            self.timestamp = timestamp
            self.message = message
        }
    }
}
