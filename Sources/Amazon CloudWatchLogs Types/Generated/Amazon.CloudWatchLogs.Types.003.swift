import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CancelImportTaskResponse: Hashable, Sendable, JSON.Coded {
        @Named("importId")
        public var importId: String?
        @Named("importStatistics")
        public var importStatistics: Amazon.CloudWatchLogs.ImportStatistics?
        @Named("importStatus")
        public var importStatus: Amazon.CloudWatchLogs.CancelImportTaskResponse.ImportStatus?
        @Named("creationTime")
        public var creationTime: Int64?
        @Named("lastUpdatedTime")
        public var lastUpdatedTime: Int64?

        public init(
            importId: String? = nil,
            importStatistics: Amazon.CloudWatchLogs.ImportStatistics? = nil,
            importStatus: Amazon.CloudWatchLogs.CancelImportTaskResponse.ImportStatus? = nil,
            creationTime: Int64? = nil,
            lastUpdatedTime: Int64? = nil
        ) {
            self.importId = importId
            self.importStatistics = importStatistics
            self.importStatus = importStatus
            self.creationTime = creationTime
            self.lastUpdatedTime = lastUpdatedTime
        }
    }
}

extension Amazon.CloudWatchLogs.CancelImportTaskResponse.ImportStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "IN_PROGRESS": .inProgress
            case "CANCELLED": .cancelled
            case "COMPLETED": .completed
            case "FAILED": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inProgress: "IN_PROGRESS"
        case .cancelled: "CANCELLED"
        case .completed: "COMPLETED"
        case .failed: "FAILED"
        case .other(let value): value
        }
    }
}

extension Amazon.CloudWatchLogs.CancelImportTaskResponse {
    public enum ImportStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case cancelled
        case completed
        case failed
        case other(String)
    }
}
