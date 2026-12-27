import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubscriptionFilter: Hashable, Sendable, JSON.Coded {
        @Named("filterName")
        public var filterName: String?
        @Named("logGroupName")
        public var logGroupName: String?
        @Named("filterPattern")
        public var filterPattern: String?
        @Named("destinationArn")
        public var destinationArn: String?
        @Named("roleArn")
        public var roleArn: String?
        public var distribution: Amazon.CloudWatchLogs.SubscriptionFilter.Distribution?
        @Named("applyOnTransformedLogs")
        public var applyOnTransformedLogs: Bool?
        @Named("creationTime")
        public var creationTime: Int64?
        @Named("fieldSelectionCriteria")
        public var fieldSelectionCriteria: String?
        @Named("emitSystemFields")
        public var emitSystemFields: [String]?
        @Named("otlpDestination")
        public var otlpDestination: Amazon.CloudWatchLogs.OtlpDestinationConfiguration?

        public init(
            filterName: String? = nil,
            logGroupName: String? = nil,
            filterPattern: String? = nil,
            destinationArn: String? = nil,
            roleArn: String? = nil,
            distribution: Amazon.CloudWatchLogs.SubscriptionFilter.Distribution? = nil,
            applyOnTransformedLogs: Bool? = nil,
            creationTime: Int64? = nil,
            fieldSelectionCriteria: String? = nil,
            emitSystemFields: [String]? = nil,
            otlpDestination: Amazon.CloudWatchLogs.OtlpDestinationConfiguration? = nil
        ) {
            self.filterName = filterName
            self.logGroupName = logGroupName
            self.filterPattern = filterPattern
            self.destinationArn = destinationArn
            self.roleArn = roleArn
            self.distribution = distribution
            self.applyOnTransformedLogs = applyOnTransformedLogs
            self.creationTime = creationTime
            self.fieldSelectionCriteria = fieldSelectionCriteria
            self.emitSystemFields = emitSystemFields
            self.otlpDestination = otlpDestination
        }
    }
}

extension Amazon.CloudWatchLogs.SubscriptionFilter.Distribution {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Random": .random
            case "ByLogStream": .byLogStream
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .random: "Random"
        case .byLogStream: "ByLogStream"
        case .other(let value): value
        }
    }
}

extension Amazon.CloudWatchLogs.SubscriptionFilter {
    public enum Distribution: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case random
        case byLogStream
        case other(String)
    }
}
