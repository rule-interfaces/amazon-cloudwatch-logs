import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ParseToOCSF: Hashable, Sendable, JSON.Coded {
        @Named("eventSource")
        public var eventSource: Amazon.CloudWatchLogs.ParseToOCSF.EventSource
        @Named("ocsfVersion")
        public var ocsfVersion: Amazon.CloudWatchLogs.ParseToOCSF.OcsfVersion
        public var source: String?
        @Named("mappingVersion")
        public var mappingVersion: String?

        public init(eventSource: Amazon.CloudWatchLogs.ParseToOCSF.EventSource, ocsfVersion: Amazon.CloudWatchLogs.ParseToOCSF.OcsfVersion, source: String? = nil, mappingVersion: String? = nil) {
            self.eventSource = eventSource
            self.ocsfVersion = ocsfVersion
            self.source = source
            self.mappingVersion = mappingVersion
        }
    }
}

extension Amazon.CloudWatchLogs.ParseToOCSF.EventSource {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CloudTrail": .cloudTrail
            case "Route53Resolver": .route53Resolver
            case "VPCFlow": .vpcFlow
            case "EKSAudit": .eksAudit
            case "AWSWAF": .awswaf
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cloudTrail: "CloudTrail"
        case .route53Resolver: "Route53Resolver"
        case .vpcFlow: "VPCFlow"
        case .eksAudit: "EKSAudit"
        case .awswaf: "AWSWAF"
        case .other(let value): value
        }
    }
}

extension Amazon.CloudWatchLogs.ParseToOCSF.OcsfVersion {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "V1.1": .v11
            case "V1.5": .v15
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .v11: "V1.1"
        case .v15: "V1.5"
        case .other(let value): value
        }
    }
}

extension Amazon.CloudWatchLogs.ParseToOCSF {
    public enum EventSource: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cloudTrail
        case route53Resolver
        case vpcFlow
        case eksAudit
        case awswaf
        case other(String)
    }
}

extension Amazon.CloudWatchLogs.ParseToOCSF {
    public enum OcsfVersion: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case v11
        case v15
        case other(String)
    }
}
