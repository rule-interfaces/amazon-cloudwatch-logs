import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExportTask: Hashable, Sendable, JSON.Coded {
        @Named("taskId")
        public var taskId: String?
        @Named("taskName")
        public var taskName: String?
        @Named("logGroupName")
        public var logGroupName: String?
        public var from: Int64?
        public var to: Int64?
        public var destination: String?
        @Named("destinationPrefix")
        public var destinationPrefix: String?
        public var status: Amazon.CloudWatchLogs.ExportTaskStatus?
        @Named("executionInfo")
        public var executionInfo: Amazon.CloudWatchLogs.ExportTaskExecutionInfo?

        public init(
            taskId: String? = nil,
            taskName: String? = nil,
            logGroupName: String? = nil,
            from: Int64? = nil,
            to: Int64? = nil,
            destination: String? = nil,
            destinationPrefix: String? = nil,
            status: Amazon.CloudWatchLogs.ExportTaskStatus? = nil,
            executionInfo: Amazon.CloudWatchLogs.ExportTaskExecutionInfo? = nil
        ) {
            self.taskId = taskId
            self.taskName = taskName
            self.logGroupName = logGroupName
            self.from = from
            self.to = to
            self.destination = destination
            self.destinationPrefix = destinationPrefix
            self.status = status
            self.executionInfo = executionInfo
        }
    }
}
