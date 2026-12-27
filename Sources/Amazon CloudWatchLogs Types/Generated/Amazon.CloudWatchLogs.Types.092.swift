import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SuppressionPeriod: Hashable, Sendable, JSON.Coded {
        public var value: Int32?
        @Named("suppressionUnit")
        public var suppressionUnit: Amazon.CloudWatchLogs.SuppressionPeriod.SuppressionUnit?

        public init(value: Int32? = nil, suppressionUnit: Amazon.CloudWatchLogs.SuppressionPeriod.SuppressionUnit? = nil) {
            self.value = value
            self.suppressionUnit = suppressionUnit
        }
    }
}

extension Amazon.CloudWatchLogs.SuppressionPeriod.SuppressionUnit {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SECONDS": .seconds
            case "MINUTES": .minutes
            case "HOURS": .hours
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .seconds: "SECONDS"
        case .minutes: "MINUTES"
        case .hours: "HOURS"
        case .other(let value): value
        }
    }
}

extension Amazon.CloudWatchLogs.SuppressionPeriod {
    public enum SuppressionUnit: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case seconds
        case minutes
        case hours
        case other(String)
    }
}
