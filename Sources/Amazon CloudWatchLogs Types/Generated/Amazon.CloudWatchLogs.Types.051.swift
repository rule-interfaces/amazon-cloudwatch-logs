import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetScheduledQueryHistoryResponse: Hashable, Sendable, JSON.Coded {
        public var name: String?
        @Named("scheduledQueryArn")
        public var scheduledQueryArn: String?
        @Named("triggerHistory")
        public var triggerHistory: [Amazon.CloudWatchLogs.TriggerHistoryRecord]?
        @Named("nextToken")
        public var nextToken: String?

        public init(name: String? = nil, scheduledQueryArn: String? = nil, triggerHistory: [Amazon.CloudWatchLogs.TriggerHistoryRecord]? = nil, nextToken: String? = nil) {
            self.name = name
            self.scheduledQueryArn = scheduledQueryArn
            self.triggerHistory = triggerHistory
            self.nextToken = nextToken
        }
    }
}
