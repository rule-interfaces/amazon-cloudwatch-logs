import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogGroupSummary: Hashable, Sendable, JSON.Coded {
        @Named("logGroupName")
        public var logGroupName: String?
        @Named("logGroupArn")
        public var logGroupArn: String?
        @Named("logGroupClass")
        public var logGroupClass: Amazon.CloudWatchLogs.LogGroupSummary.LogGroupClass?

        public init(logGroupName: String? = nil, logGroupArn: String? = nil, logGroupClass: Amazon.CloudWatchLogs.LogGroupSummary.LogGroupClass? = nil) {
            self.logGroupName = logGroupName
            self.logGroupArn = logGroupArn
            self.logGroupClass = logGroupClass
        }
    }
}

extension Amazon.CloudWatchLogs.LogGroupSummary.LogGroupClass {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STANDARD": .standard
            case "INFREQUENT_ACCESS": .infrequentAccess
            case "DELIVERY": .delivery
            case "ESSENTIALS": .essentials
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .standard: "STANDARD"
        case .infrequentAccess: "INFREQUENT_ACCESS"
        case .delivery: "DELIVERY"
        case .essentials: "ESSENTIALS"
        case .other(let value): value
        }
    }
}

extension Amazon.CloudWatchLogs.LogGroupSummary {
    public enum LogGroupClass: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case infrequentAccess
        case delivery
        case essentials
        case other(String)
    }
}
