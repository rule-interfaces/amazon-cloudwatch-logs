import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeLogGroupsResponse: Hashable, Sendable, JSON.Coded {
        @Named("logGroups")
        public var logGroups: [Amazon.CloudWatchLogs.LogGroup]?
        @Named("nextToken")
        public var nextToken: String?

        public init(logGroups: [Amazon.CloudWatchLogs.LogGroup]? = nil, nextToken: String? = nil) {
            self.logGroups = logGroups
            self.nextToken = nextToken
        }
    }
}
