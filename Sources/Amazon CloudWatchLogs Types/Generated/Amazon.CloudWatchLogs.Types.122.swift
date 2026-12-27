import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OutputLogEvent: Hashable, Sendable, JSON.Coded {
        public var timestamp: Int64?
        public var message: String?
        @Named("ingestionTime")
        public var ingestionTime: Int64?

        public init(timestamp: Int64? = nil, message: String? = nil, ingestionTime: Int64? = nil) {
            self.timestamp = timestamp
            self.message = message
            self.ingestionTime = ingestionTime
        }
    }
}
