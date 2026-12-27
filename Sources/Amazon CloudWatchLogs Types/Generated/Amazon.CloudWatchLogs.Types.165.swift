import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveTailSessionUpdate: Hashable, Sendable, JSON.Coded {
        @Named("sessionMetadata")
        public var sessionMetadata: Amazon.CloudWatchLogs.LiveTailSessionMetadata?
        @Named("sessionResults")
        public var sessionResults: [Amazon.CloudWatchLogs.LiveTailSessionLogEvent]?

        public init(sessionMetadata: Amazon.CloudWatchLogs.LiveTailSessionMetadata? = nil, sessionResults: [Amazon.CloudWatchLogs.LiveTailSessionLogEvent]? = nil) {
            self.sessionMetadata = sessionMetadata
            self.sessionResults = sessionResults
        }
    }
}
