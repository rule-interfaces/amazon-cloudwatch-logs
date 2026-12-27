import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeExportTasksResponse: Hashable, Sendable, JSON.Coded {
        @Named("exportTasks")
        public var exportTasks: [Amazon.CloudWatchLogs.ExportTask]?
        @Named("nextToken")
        public var nextToken: String?

        public init(exportTasks: [Amazon.CloudWatchLogs.ExportTask]? = nil, nextToken: String? = nil) {
            self.exportTasks = exportTasks
            self.nextToken = nextToken
        }
    }
}
