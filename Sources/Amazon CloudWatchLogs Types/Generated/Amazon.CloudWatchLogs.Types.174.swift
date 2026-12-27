import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExportTaskExecutionInfo: Hashable, Sendable, JSON.Coded {
        @Named("creationTime")
        public var creationTime: Int64?
        @Named("completionTime")
        public var completionTime: Int64?

        public init(creationTime: Int64? = nil, completionTime: Int64? = nil) {
            self.creationTime = creationTime
            self.completionTime = completionTime
        }
    }
}
