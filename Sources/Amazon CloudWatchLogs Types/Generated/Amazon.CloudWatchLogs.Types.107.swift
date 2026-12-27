import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImportBatch: Hashable, Sendable, JSON.Coded {
        @Named("batchId")
        public var batchId: String
        public var status: Amazon.CloudWatchLogs.ImportBatch.Status
        @Named("errorMessage")
        public var errorMessage: String?

        public init(batchId: String, status: Amazon.CloudWatchLogs.ImportBatch.Status, errorMessage: String? = nil) {
            self.batchId = batchId
            self.status = status
            self.errorMessage = errorMessage
        }
    }
}

extension Amazon.CloudWatchLogs.ImportBatch.Status {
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

extension Amazon.CloudWatchLogs.ImportBatch {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case cancelled
        case completed
        case failed
        case other(String)
    }
}
