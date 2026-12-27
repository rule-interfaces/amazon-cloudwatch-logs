import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConfigurationTemplate: Hashable, Sendable, JSON.Coded {
        public var service: String?
        @Named("logType")
        public var logType: String?
        @Named("resourceType")
        public var resourceType: String?
        @Named("deliveryDestinationType")
        public var deliveryDestinationType: Amazon.CloudWatchLogs.ConfigurationTemplate.DeliveryDestinationType?
        @Named("defaultDeliveryConfigValues")
        public var defaultDeliveryConfigValues: Amazon.CloudWatchLogs.ConfigurationTemplateDeliveryConfigValues?
        @Named("allowedFields")
        public var allowedFields: [Amazon.CloudWatchLogs.RecordField]?
        @Named("allowedOutputFormats")
        public var allowedOutputFormats: [Amazon.CloudWatchLogs.ConfigurationTemplate.AllowedOutputFormats]?
        @Named("allowedActionForAllowVendedLogsDeliveryForResource")
        public var allowedActionForAllowVendedLogsDeliveryForResource: String?
        @Named("allowedFieldDelimiters")
        public var allowedFieldDelimiters: [String]?
        @Named("allowedSuffixPathFields")
        public var allowedSuffixPathFields: [String]?
        @Named("deliverySourceConfiguration")
        public var deliverySourceConfiguration: [Amazon.CloudWatchLogs.DeliverySourceConfigurationSchema]?
        @Named("s3TablesIntegration")
        public var s3TablesIntegration: Amazon.CloudWatchLogs.S3TablesIntegration?

        public init(
            service: String? = nil,
            logType: String? = nil,
            resourceType: String? = nil,
            deliveryDestinationType: Amazon.CloudWatchLogs.ConfigurationTemplate.DeliveryDestinationType? = nil,
            defaultDeliveryConfigValues: Amazon.CloudWatchLogs.ConfigurationTemplateDeliveryConfigValues? = nil,
            allowedFields: [Amazon.CloudWatchLogs.RecordField]? = nil,
            allowedOutputFormats: [Amazon.CloudWatchLogs.ConfigurationTemplate.AllowedOutputFormats]? = nil,
            allowedActionForAllowVendedLogsDeliveryForResource: String? = nil,
            allowedFieldDelimiters: [String]? = nil,
            allowedSuffixPathFields: [String]? = nil,
            deliverySourceConfiguration: [Amazon.CloudWatchLogs.DeliverySourceConfigurationSchema]? = nil,
            s3TablesIntegration: Amazon.CloudWatchLogs.S3TablesIntegration? = nil
        ) {
            self.service = service
            self.logType = logType
            self.resourceType = resourceType
            self.deliveryDestinationType = deliveryDestinationType
            self.defaultDeliveryConfigValues = defaultDeliveryConfigValues
            self.allowedFields = allowedFields
            self.allowedOutputFormats = allowedOutputFormats
            self.allowedActionForAllowVendedLogsDeliveryForResource = allowedActionForAllowVendedLogsDeliveryForResource
            self.allowedFieldDelimiters = allowedFieldDelimiters
            self.allowedSuffixPathFields = allowedSuffixPathFields
            self.deliverySourceConfiguration = deliverySourceConfiguration
            self.s3TablesIntegration = s3TablesIntegration
        }
    }
}

extension Amazon.CloudWatchLogs.ConfigurationTemplate.DeliveryDestinationType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "S3": .s3
            case "CWL": .cwl
            case "FH": .fh
            case "XRAY": .xray
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .s3: "S3"
        case .cwl: "CWL"
        case .fh: "FH"
        case .xray: "XRAY"
        case .other(let value): value
        }
    }
}

extension Amazon.CloudWatchLogs.ConfigurationTemplate.AllowedOutputFormats {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "json": .json
            case "plain": .plain
            case "w3c": .w3c
            case "raw": .raw
            case "parquet": .parquet
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .json: "json"
        case .plain: "plain"
        case .w3c: "w3c"
        case .raw: "raw"
        case .parquet: "parquet"
        case .other(let value): value
        }
    }
}

extension Amazon.CloudWatchLogs.ConfigurationTemplate {
    public enum DeliveryDestinationType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case s3
        case cwl
        case fh
        case xray
        case other(String)
    }
}

extension Amazon.CloudWatchLogs.ConfigurationTemplate {
    public enum AllowedOutputFormats: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case json
        case plain
        case w3c
        case raw
        case parquet
        case other(String)
    }
}
