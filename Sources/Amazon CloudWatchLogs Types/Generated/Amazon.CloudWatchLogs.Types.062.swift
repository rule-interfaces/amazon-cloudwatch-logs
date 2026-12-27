import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListScheduledQueriesResponse: Hashable, Sendable, JSON.Coded {
        @Named("nextToken")
        public var nextToken: String?
        @Named("scheduledQueries")
        public var scheduledQueries: [Amazon.CloudWatchLogs.ScheduledQuerySummary]?

        public init(nextToken: String? = nil, scheduledQueries: [Amazon.CloudWatchLogs.ScheduledQuerySummary]? = nil) {
            self.nextToken = nextToken
            self.scheduledQueries = scheduledQueries
        }
    }
}
