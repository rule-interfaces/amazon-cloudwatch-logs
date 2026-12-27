import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregateLogGroupSummary: Hashable, Sendable, JSON.Coded {
        @Named("logGroupCount")
        public var logGroupCount: Int32?
        @Named("groupingIdentifiers")
        public var groupingIdentifiers: [Amazon.CloudWatchLogs.GroupingIdentifier]?

        public init(logGroupCount: Int32? = nil, groupingIdentifiers: [Amazon.CloudWatchLogs.GroupingIdentifier]? = nil) {
            self.logGroupCount = logGroupCount
            self.groupingIdentifiers = groupingIdentifiers
        }
    }
}
