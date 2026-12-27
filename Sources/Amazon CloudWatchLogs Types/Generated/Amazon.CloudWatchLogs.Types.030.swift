import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeQueriesResponse: Hashable, Sendable, JSON.Coded {
        public var queries: [Amazon.CloudWatchLogs.QueryInfo]?
        @Named("nextToken")
        public var nextToken: String?

        public init(queries: [Amazon.CloudWatchLogs.QueryInfo]? = nil, nextToken: String? = nil) {
            self.queries = queries
            self.nextToken = nextToken
        }
    }
}
