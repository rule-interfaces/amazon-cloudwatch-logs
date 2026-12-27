import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListLogGroupsForQueryResponse: Hashable, Sendable, JSON.Coded {
        @Named("logGroupIdentifiers")
        public var logGroupIdentifiers: [String]?
        @Named("nextToken")
        public var nextToken: String?

        public init(logGroupIdentifiers: [String]? = nil, nextToken: String? = nil) {
            self.logGroupIdentifiers = logGroupIdentifiers
            self.nextToken = nextToken
        }
    }
}
