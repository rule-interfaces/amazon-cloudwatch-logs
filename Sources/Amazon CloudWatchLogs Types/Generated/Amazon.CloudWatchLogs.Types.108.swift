import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Import: Hashable, Sendable, JSON.Coded {
        @Named("importId")
        public var importId: String?
        @Named("importSourceArn")
        public var importSourceArn: String?
        @Named("importStatus")
        public var importStatus: Amazon.CloudWatchLogs.Import.ImportStatus?
        @Named("importDestinationArn")
        public var importDestinationArn: String?
        @Named("importStatistics")
        public var importStatistics: Amazon.CloudWatchLogs.ImportStatistics?
        @Named("importFilter")
        public var importFilter: Amazon.CloudWatchLogs.ImportFilter?
        @Named("creationTime")
        public var creationTime: Int64?
        @Named("lastUpdatedTime")
        public var lastUpdatedTime: Int64?
        @Named("errorMessage")
        public var errorMessage: String?

        public init(
            importId: String? = nil,
            importSourceArn: String? = nil,
            importStatus: Amazon.CloudWatchLogs.Import.ImportStatus? = nil,
            importDestinationArn: String? = nil,
            importStatistics: Amazon.CloudWatchLogs.ImportStatistics? = nil,
            importFilter: Amazon.CloudWatchLogs.ImportFilter? = nil,
            creationTime: Int64? = nil,
            lastUpdatedTime: Int64? = nil,
            errorMessage: String? = nil
        ) {
            self.importId = importId
            self.importSourceArn = importSourceArn
            self.importStatus = importStatus
            self.importDestinationArn = importDestinationArn
            self.importStatistics = importStatistics
            self.importFilter = importFilter
            self.creationTime = creationTime
            self.lastUpdatedTime = lastUpdatedTime
            self.errorMessage = errorMessage
        }
    }
}

extension Amazon.CloudWatchLogs.Import.ImportStatus {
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

extension Amazon.CloudWatchLogs.Import {
    public enum ImportStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case cancelled
        case completed
        case failed
        case other(String)
    }
}
