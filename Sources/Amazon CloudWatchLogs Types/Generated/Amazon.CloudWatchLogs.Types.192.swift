import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveTailSessionLogEvent: Hashable, Sendable, JSON.Coded {
        @Named("logStreamName")
        public var logStreamName: String?
        @Named("logGroupIdentifier")
        public var logGroupIdentifier: String?
        public var message: String?
        public var timestamp: Int64?
        @Named("ingestionTime")
        public var ingestionTime: Int64?

        public init(logStreamName: String? = nil, logGroupIdentifier: String? = nil, message: String? = nil, timestamp: Int64? = nil, ingestionTime: Int64? = nil) {
            self.logStreamName = logStreamName
            self.logGroupIdentifier = logGroupIdentifier
            self.message = message
            self.timestamp = timestamp
            self.ingestionTime = ingestionTime
        }
    }
}
