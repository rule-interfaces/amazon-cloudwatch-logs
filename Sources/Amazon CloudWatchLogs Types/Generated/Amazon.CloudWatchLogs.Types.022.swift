import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeFieldIndexesResponse: Hashable, Sendable, JSON.Coded {
        @Named("fieldIndexes")
        public var fieldIndexes: [Amazon.CloudWatchLogs.FieldIndex]?
        @Named("nextToken")
        public var nextToken: String?

        public init(fieldIndexes: [Amazon.CloudWatchLogs.FieldIndex]? = nil, nextToken: String? = nil) {
            self.fieldIndexes = fieldIndexes
            self.nextToken = nextToken
        }
    }
}
