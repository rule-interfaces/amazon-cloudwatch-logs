import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScheduledQuerySummary: Hashable, Sendable, JSON.Coded {
        @Named("scheduledQueryArn")
        public var scheduledQueryArn: String?
        public var name: String?
        public var state: Amazon.CloudWatchLogs.ScheduledQuerySummary.State?
        @Named("scheduleType")
        public var scheduleType: Amazon.CloudWatchLogs.ScheduledQuerySummary.ScheduleType?
        @Named("lastTriggeredTime")
        public var lastTriggeredTime: Int64?
        @Named("lastExecutionStatus")
        public var lastExecutionStatus: Amazon.CloudWatchLogs.ScheduledQuerySummary.LastExecutionStatus?
        @Named("scheduleExpression")
        public var scheduleExpression: String?
        public var timezone: String?
        @Named("destinationConfiguration")
        public var destinationConfiguration: Amazon.CloudWatchLogs.DestinationConfiguration?
        @Named("creationTime")
        public var creationTime: Int64?
        @Named("lastUpdatedTime")
        public var lastUpdatedTime: Int64?

        public init(
            scheduledQueryArn: String? = nil,
            name: String? = nil,
            state: Amazon.CloudWatchLogs.ScheduledQuerySummary.State? = nil,
            scheduleType: Amazon.CloudWatchLogs.ScheduledQuerySummary.ScheduleType? = nil,
            lastTriggeredTime: Int64? = nil,
            lastExecutionStatus: Amazon.CloudWatchLogs.ScheduledQuerySummary.LastExecutionStatus? = nil,
            scheduleExpression: String? = nil,
            timezone: String? = nil,
            destinationConfiguration: Amazon.CloudWatchLogs.DestinationConfiguration? = nil,
            creationTime: Int64? = nil,
            lastUpdatedTime: Int64? = nil
        ) {
            self.scheduledQueryArn = scheduledQueryArn
            self.name = name
            self.state = state
            self.scheduleType = scheduleType
            self.lastTriggeredTime = lastTriggeredTime
            self.lastExecutionStatus = lastExecutionStatus
            self.scheduleExpression = scheduleExpression
            self.timezone = timezone
            self.destinationConfiguration = destinationConfiguration
            self.creationTime = creationTime
            self.lastUpdatedTime = lastUpdatedTime
        }
    }
}

extension Amazon.CloudWatchLogs.ScheduledQuerySummary.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ENABLED": .enabled
            case "DISABLED": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enabled: "ENABLED"
        case .disabled: "DISABLED"
        case .other(let value): value
        }
    }
}

extension Amazon.CloudWatchLogs.ScheduledQuerySummary.ScheduleType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CUSTOMER_MANAGED": .customerManaged
            case "AWS_MANAGED": .awsManaged
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .customerManaged: "CUSTOMER_MANAGED"
        case .awsManaged: "AWS_MANAGED"
        case .other(let value): value
        }
    }
}

extension Amazon.CloudWatchLogs.ScheduledQuerySummary.LastExecutionStatus {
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

extension Amazon.CloudWatchLogs.ScheduledQuerySummary {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case other(String)
    }
}

extension Amazon.CloudWatchLogs.ScheduledQuerySummary {
    public enum ScheduleType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case customerManaged
        case awsManaged
        case other(String)
    }
}

extension Amazon.CloudWatchLogs.ScheduledQuerySummary {
    public enum LastExecutionStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case running
        case invalidQuery
        case complete
        case failed
        case timeout
        case other(String)
    }
}
