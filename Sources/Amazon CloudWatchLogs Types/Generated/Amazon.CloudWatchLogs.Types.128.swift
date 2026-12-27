import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TriggerHistoryRecord: Hashable, Sendable, JSON.Coded {
        @Named("queryId")
        public var queryId: String?
        @Named("executionStatus")
        public var executionStatus: Amazon.CloudWatchLogs.TriggerHistoryRecord.ExecutionStatus?
        @Named("triggeredTimestamp")
        public var triggeredTimestamp: Int64?
        @Named("errorMessage")
        public var errorMessage: String?
        public var destinations: [Amazon.CloudWatchLogs.ScheduledQueryDestination]?

        public init(
            queryId: String? = nil,
            executionStatus: Amazon.CloudWatchLogs.TriggerHistoryRecord.ExecutionStatus? = nil,
            triggeredTimestamp: Int64? = nil,
            errorMessage: String? = nil,
            destinations: [Amazon.CloudWatchLogs.ScheduledQueryDestination]? = nil
        ) {
            self.queryId = queryId
            self.executionStatus = executionStatus
            self.triggeredTimestamp = triggeredTimestamp
            self.errorMessage = errorMessage
            self.destinations = destinations
        }
    }
}

extension Amazon.CloudWatchLogs.TriggerHistoryRecord.ExecutionStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Running": .running
            case "InvalidQuery": .invalidQuery
            case "Complete": .complete
            case "Failed": .failed
            case "Timeout": .timeout
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .running: "Running"
        case .invalidQuery: "InvalidQuery"
        case .complete: "Complete"
        case .failed: "Failed"
        case .timeout: "Timeout"
        case .other(let value): value
        }
    }
}

extension Amazon.CloudWatchLogs.TriggerHistoryRecord {
    public enum ExecutionStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case running
        case invalidQuery
        case complete
        case failed
        case timeout
        case other(String)
    }
}
