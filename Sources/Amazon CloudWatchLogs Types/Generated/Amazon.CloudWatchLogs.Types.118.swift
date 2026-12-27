import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilteredLogEvent: Hashable, Sendable, JSON.Coded {
        @Named("logStreamName")
        public var logStreamName: String?
        public var timestamp: Int64?
        public var message: String?
        @Named("ingestionTime")
        public var ingestionTime: Int64?
        @Named("eventId")
        public var eventId: String?

        public init(logStreamName: String? = nil, timestamp: Int64? = nil, message: String? = nil, ingestionTime: Int64? = nil, eventId: String? = nil) {
            self.logStreamName = logStreamName
            self.timestamp = timestamp
            self.message = message
            self.ingestionTime = ingestionTime
            self.eventId = eventId
        }
    }
}
