import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateScheduledQueryResponse: Hashable, Sendable, JSON.Coded {
        @Named("scheduledQueryArn")
        public var scheduledQueryArn: String?
        public var state: Amazon.CloudWatchLogs.CreateScheduledQueryResponse.State?

        public init(scheduledQueryArn: String? = nil, state: Amazon.CloudWatchLogs.CreateScheduledQueryResponse.State? = nil) {
            self.scheduledQueryArn = scheduledQueryArn
            self.state = state
        }
    }
}

extension Amazon.CloudWatchLogs.CreateScheduledQueryResponse.State {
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

extension Amazon.CloudWatchLogs.CreateScheduledQueryResponse {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case other(String)
    }
}
