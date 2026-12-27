import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeImportTasksResponse: Hashable, Sendable, JSON.Coded {
        public var imports: [Amazon.CloudWatchLogs.Import]?
        @Named("nextToken")
        public var nextToken: String?

        public init(imports: [Amazon.CloudWatchLogs.Import]? = nil, nextToken: String? = nil) {
            self.imports = imports
            self.nextToken = nextToken
        }
    }
}
