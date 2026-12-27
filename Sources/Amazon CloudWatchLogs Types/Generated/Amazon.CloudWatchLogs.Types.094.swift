import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateScheduledQueryResponse: Hashable, Sendable, JSON.Coded {
        @Named("scheduledQueryArn")
        public var scheduledQueryArn: String?
        public var name: String?
        public var description: String?
        @Named("queryLanguage")
        public var queryLanguage: Amazon.CloudWatchLogs.UpdateScheduledQueryResponse.QueryLanguage?
        @Named("queryString")
        public var queryString: String?
        @Named("logGroupIdentifiers")
        public var logGroupIdentifiers: [String]?
        @Named("scheduleExpression")
        public var scheduleExpression: String?
        public var timezone: String?
        @Named("startTimeOffset")
        public var startTimeOffset: Int64?
        @Named("endTimeOffset")
        public var endTimeOffset: Int64?
        @Named("destinationConfiguration")
        public var destinationConfiguration: Amazon.CloudWatchLogs.DestinationConfiguration?
        public var state: Amazon.CloudWatchLogs.UpdateScheduledQueryResponse.State?
        @Named("scheduleType")
        public var scheduleType: Amazon.CloudWatchLogs.UpdateScheduledQueryResponse.ScheduleType?
        @Named("lastTriggeredTime")
        public var lastTriggeredTime: Int64?
        @Named("lastExecutionStatus")
        public var lastExecutionStatus: Amazon.CloudWatchLogs.UpdateScheduledQueryResponse.LastExecutionStatus?
        @Named("scheduleStartTime")
        public var scheduleStartTime: Int64?
        @Named("scheduleEndTime")
        public var scheduleEndTime: Int64?
        @Named("executionRoleArn")
        public var executionRoleArn: String?
        @Named("creationTime")
        public var creationTime: Int64?
        @Named("lastUpdatedTime")
        public var lastUpdatedTime: Int64?

        public init(
            scheduledQueryArn: String? = nil,
            name: String? = nil,
            description: String? = nil,
            queryLanguage: Amazon.CloudWatchLogs.UpdateScheduledQueryResponse.QueryLanguage? = nil,
            queryString: String? = nil,
            logGroupIdentifiers: [String]? = nil,
            scheduleExpression: String? = nil,
            timezone: String? = nil,
            startTimeOffset: Int64? = nil,
            endTimeOffset: Int64? = nil,
            destinationConfiguration: Amazon.CloudWatchLogs.DestinationConfiguration? = nil,
            state: Amazon.CloudWatchLogs.UpdateScheduledQueryResponse.State? = nil,
            scheduleType: Amazon.CloudWatchLogs.UpdateScheduledQueryResponse.ScheduleType? = nil,
            lastTriggeredTime: Int64? = nil,
            lastExecutionStatus: Amazon.CloudWatchLogs.UpdateScheduledQueryResponse.LastExecutionStatus? = nil,
            scheduleStartTime: Int64? = nil,
            scheduleEndTime: Int64? = nil,
            executionRoleArn: String? = nil,
            creationTime: Int64? = nil,
            lastUpdatedTime: Int64? = nil
        ) {
            self.scheduledQueryArn = scheduledQueryArn
            self.name = name
            self.description = description
            self.queryLanguage = queryLanguage
            self.queryString = queryString
            self.logGroupIdentifiers = logGroupIdentifiers
            self.scheduleExpression = scheduleExpression
            self.timezone = timezone
            self.startTimeOffset = startTimeOffset
            self.endTimeOffset = endTimeOffset
            self.destinationConfiguration = destinationConfiguration
            self.state = state
            self.scheduleType = scheduleType
            self.lastTriggeredTime = lastTriggeredTime
            self.lastExecutionStatus = lastExecutionStatus
            self.scheduleStartTime = scheduleStartTime
            self.scheduleEndTime = scheduleEndTime
            self.executionRoleArn = executionRoleArn
            self.creationTime = creationTime
            self.lastUpdatedTime = lastUpdatedTime
        }
    }
}

extension Amazon.CloudWatchLogs.UpdateScheduledQueryResponse.QueryLanguage {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CWLI": .cwli
            case "SQL": .sql
            case "PPL": .ppl
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cwli: "CWLI"
        case .sql: "SQL"
        case .ppl: "PPL"
        case .other(let value): value
        }
    }
}

extension Amazon.CloudWatchLogs.UpdateScheduledQueryResponse.State {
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

extension Amazon.CloudWatchLogs.UpdateScheduledQueryResponse.ScheduleType {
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

extension Amazon.CloudWatchLogs.UpdateScheduledQueryResponse.LastExecutionStatus {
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

extension Amazon.CloudWatchLogs.UpdateScheduledQueryResponse {
    public enum QueryLanguage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cwli
        case sql
        case ppl
        case other(String)
    }
}

extension Amazon.CloudWatchLogs.UpdateScheduledQueryResponse {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case other(String)
    }
}

extension Amazon.CloudWatchLogs.UpdateScheduledQueryResponse {
    public enum ScheduleType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case customerManaged
        case awsManaged
        case other(String)
    }
}

extension Amazon.CloudWatchLogs.UpdateScheduledQueryResponse {
    public enum LastExecutionStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case running
        case invalidQuery
        case complete
        case failed
        case timeout
        case other(String)
    }
}
