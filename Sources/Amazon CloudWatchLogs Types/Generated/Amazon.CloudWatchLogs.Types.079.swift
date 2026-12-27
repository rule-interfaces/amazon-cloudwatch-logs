import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PutLogEventsResponse: Hashable, Sendable, JSON.Coded {
        @Named("nextSequenceToken")
        public var nextSequenceToken: String?
        @Named("rejectedLogEventsInfo")
        public var rejectedLogEventsInfo: Amazon.CloudWatchLogs.RejectedLogEventsInfo?
        @Named("rejectedEntityInfo")
        public var rejectedEntityInfo: Amazon.CloudWatchLogs.RejectedEntityInfo?

        public init(nextSequenceToken: String? = nil, rejectedLogEventsInfo: Amazon.CloudWatchLogs.RejectedLogEventsInfo? = nil, rejectedEntityInfo: Amazon.CloudWatchLogs.RejectedEntityInfo? = nil) {
            self.nextSequenceToken = nextSequenceToken
            self.rejectedLogEventsInfo = rejectedLogEventsInfo
            self.rejectedEntityInfo = rejectedEntityInfo
        }
    }
}
