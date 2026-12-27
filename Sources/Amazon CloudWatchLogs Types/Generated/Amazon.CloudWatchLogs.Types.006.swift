import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateExportTaskResponse: Hashable, Sendable, JSON.Coded {
        @Named("taskId")
        public var taskId: String?

        public init(taskId: String? = nil) {
            self.taskId = taskId
        }
    }
}
