import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListAggregateLogGroupSummariesResponse: Hashable, Sendable, JSON.Coded {
        @Named("aggregateLogGroupSummaries")
        public var aggregateLogGroupSummaries: [Amazon.CloudWatchLogs.AggregateLogGroupSummary]?
        @Named("nextToken")
        public var nextToken: String?

        public init(aggregateLogGroupSummaries: [Amazon.CloudWatchLogs.AggregateLogGroupSummary]? = nil, nextToken: String? = nil) {
            self.aggregateLogGroupSummaries = aggregateLogGroupSummaries
            self.nextToken = nextToken
        }
    }
}
