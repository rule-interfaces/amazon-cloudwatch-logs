public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExportTaskStatus: Hashable, Sendable, JSON.Coded {
        public var code: Amazon.CloudWatchLogs.ExportTaskStatus.Code?
        public var message: String?

        public init(code: Amazon.CloudWatchLogs.ExportTaskStatus.Code? = nil, message: String? = nil) {
            self.code = code
            self.message = message
        }
    }
}

extension Amazon.CloudWatchLogs.ExportTaskStatus.Code {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CANCELLED": .cancelled
            case "COMPLETED": .completed
            case "FAILED": .failed
            case "PENDING": .pending
            case "PENDING_CANCEL": .pendingCancel
            case "RUNNING": .running
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cancelled: "CANCELLED"
        case .completed: "COMPLETED"
        case .failed: "FAILED"
        case .pending: "PENDING"
        case .pendingCancel: "PENDING_CANCEL"
        case .running: "RUNNING"
        case .other(let value): value
        }
    }
}

extension Amazon.CloudWatchLogs.ExportTaskStatus {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cancelled
        case completed
        case failed
        case pending
        case pendingCancel
        case running
        case other(String)
    }
}
