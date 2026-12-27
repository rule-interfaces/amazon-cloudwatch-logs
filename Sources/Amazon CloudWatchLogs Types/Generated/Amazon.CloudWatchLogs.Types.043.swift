import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetLogEventsResponse: Hashable, Sendable, JSON.Coded {
        public var events: [Amazon.CloudWatchLogs.OutputLogEvent]?
        @Named("nextForwardToken")
        public var nextForwardToken: String?
        @Named("nextBackwardToken")
        public var nextBackwardToken: String?

        public init(events: [Amazon.CloudWatchLogs.OutputLogEvent]? = nil, nextForwardToken: String? = nil, nextBackwardToken: String? = nil) {
            self.events = events
            self.nextForwardToken = nextForwardToken
            self.nextBackwardToken = nextBackwardToken
        }
    }
}
