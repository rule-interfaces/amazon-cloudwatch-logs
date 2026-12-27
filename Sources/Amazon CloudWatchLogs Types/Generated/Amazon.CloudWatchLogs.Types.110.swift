import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogGroup: Hashable, Sendable, JSON.Coded {
        @Named("logGroupName")
        public var logGroupName: String?
        @Named("creationTime")
        public var creationTime: Int64?
        @Named("retentionInDays")
        public var retentionInDays: Int32?
        @Named("metricFilterCount")
        public var metricFilterCount: Int32?
        public var arn: String?
        @Named("storedBytes")
        public var storedBytes: Int64?
        @Named("kmsKeyId")
        public var kmsKeyId: String?
        @Named("dataProtectionStatus")
        public var dataProtectionStatus: Amazon.CloudWatchLogs.LogGroup.DataProtectionStatus?
        @Named("inheritedProperties")
        public var inheritedProperties: [String]?
        @Named("logGroupClass")
        public var logGroupClass: Amazon.CloudWatchLogs.LogGroup.LogGroupClass?
        @Named("logGroupArn")
        public var logGroupArn: String?
        @Named("deletionProtectionEnabled")
        public var deletionProtectionEnabled: Bool?
        @Named("bearerTokenAuthenticationEnabled")
        public var bearerTokenAuthenticationEnabled: Bool?
        @Named("retentionPolicyName")
        public var retentionPolicyName: String?

        public init(
            logGroupName: String? = nil,
            creationTime: Int64? = nil,
            retentionInDays: Int32? = nil,
            metricFilterCount: Int32? = nil,
            arn: String? = nil,
            storedBytes: Int64? = nil,
            kmsKeyId: String? = nil,
            dataProtectionStatus: Amazon.CloudWatchLogs.LogGroup.DataProtectionStatus? = nil,
            inheritedProperties: [String]? = nil,
            logGroupClass: Amazon.CloudWatchLogs.LogGroup.LogGroupClass? = nil,
            logGroupArn: String? = nil,
            deletionProtectionEnabled: Bool? = nil,
            bearerTokenAuthenticationEnabled: Bool? = nil,
            retentionPolicyName: String? = nil
        ) {
            self.logGroupName = logGroupName
            self.creationTime = creationTime
            self.retentionInDays = retentionInDays
            self.metricFilterCount = metricFilterCount
            self.arn = arn
            self.storedBytes = storedBytes
            self.kmsKeyId = kmsKeyId
            self.dataProtectionStatus = dataProtectionStatus
            self.inheritedProperties = inheritedProperties
            self.logGroupClass = logGroupClass
            self.logGroupArn = logGroupArn
            self.deletionProtectionEnabled = deletionProtectionEnabled
            self.bearerTokenAuthenticationEnabled = bearerTokenAuthenticationEnabled
            self.retentionPolicyName = retentionPolicyName
        }
    }
}

extension Amazon.CloudWatchLogs.LogGroup.DataProtectionStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACTIVATED": .activated
            case "DELETED": .deleted
            case "ARCHIVED": .archived
            case "DISABLED": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .activated: "ACTIVATED"
        case .deleted: "DELETED"
        case .archived: "ARCHIVED"
        case .disabled: "DISABLED"
        case .other(let value): value
        }
    }
}

extension Amazon.CloudWatchLogs.LogGroup.LogGroupClass {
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

extension Amazon.CloudWatchLogs.LogGroup {
    public enum DataProtectionStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case activated
        case deleted
        case archived
        case disabled
        case other(String)
    }
}

extension Amazon.CloudWatchLogs.LogGroup {
    public enum LogGroupClass: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case infrequentAccess
        case delivery
        case essentials
        case other(String)
    }
}
