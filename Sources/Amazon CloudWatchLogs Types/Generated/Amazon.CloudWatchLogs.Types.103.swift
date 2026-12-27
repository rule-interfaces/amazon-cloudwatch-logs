import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeliverySource: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var arn: String?
        @Named("resourceArns")
        public var resourceArns: [String]?
        public var service: String?
        @Named("logType")
        public var logType: String?
        public var tags: [String: String]?
        @Named("deliverySourceConfiguration")
        public var deliverySourceConfiguration: [String: String]?
        public var status: Amazon.CloudWatchLogs.DeliverySource.Status?
        @Named("statusReason")
        public var statusReason: String?

        public init(
            name: String? = nil,
            arn: String? = nil,
            resourceArns: [String]? = nil,
            service: String? = nil,
            logType: String? = nil,
            tags: [String: String]? = nil,
            deliverySourceConfiguration: [String: String]? = nil,
            status: Amazon.CloudWatchLogs.DeliverySource.Status? = nil,
            statusReason: String? = nil
        ) {
            self.name = name
            self.arn = arn
            self.resourceArns = resourceArns
            self.service = service
            self.logType = logType
            self.tags = tags
            self.deliverySourceConfiguration = deliverySourceConfiguration
            self.status = status
            self.statusReason = statusReason
        }
    }
}

extension Amazon.CloudWatchLogs.DeliverySource.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACTIVE": .active
            case "INACTIVE": .inactive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "ACTIVE"
        case .inactive: "INACTIVE"
        case .other(let value): value
        }
    }
}

extension Amazon.CloudWatchLogs.DeliverySource {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case other(String)
    }
}
