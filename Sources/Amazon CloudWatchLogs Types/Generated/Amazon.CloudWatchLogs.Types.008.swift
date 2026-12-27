import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateImportTaskResponse: Hashable, Sendable, JSON.Coded {
        @Named("importId")
        public var importId: String?
        @Named("importDestinationArn")
        public var importDestinationArn: String?
        @Named("creationTime")
        public var creationTime: Int64?

        public init(importId: String? = nil, importDestinationArn: String? = nil, creationTime: Int64? = nil) {
            self.importId = importId
            self.importDestinationArn = importDestinationArn
            self.creationTime = creationTime
        }
    }
}
