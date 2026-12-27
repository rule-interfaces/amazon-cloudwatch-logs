import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeQueryDefinitionsResponse: Hashable, Sendable, JSON.Coded {
        @Named("queryDefinitions")
        public var queryDefinitions: [Amazon.CloudWatchLogs.QueryDefinition]?
        @Named("nextToken")
        public var nextToken: String?

        public init(queryDefinitions: [Amazon.CloudWatchLogs.QueryDefinition]? = nil, nextToken: String? = nil) {
            self.queryDefinitions = queryDefinitions
            self.nextToken = nextToken
        }
    }
}
