import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeliveryDestination: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var arn: String?
        @Named("deliveryDestinationType")
        public var deliveryDestinationType: Amazon.CloudWatchLogs.DeliveryDestination.DeliveryDestinationType?
        @Named("outputFormat")
        public var outputFormat: Amazon.CloudWatchLogs.DeliveryDestination.OutputFormat?
        @Named("deliveryDestinationConfiguration")
        public var deliveryDestinationConfiguration: Amazon.CloudWatchLogs.DeliveryDestinationConfiguration?
        @Named("roleArn")
        public var roleArn: String?
        public var tags: [String: String]?

        public init(
            name: String? = nil,
            arn: String? = nil,
            deliveryDestinationType: Amazon.CloudWatchLogs.DeliveryDestination.DeliveryDestinationType? = nil,
            outputFormat: Amazon.CloudWatchLogs.DeliveryDestination.OutputFormat? = nil,
            deliveryDestinationConfiguration: Amazon.CloudWatchLogs.DeliveryDestinationConfiguration? = nil,
            roleArn: String? = nil,
            tags: [String: String]? = nil
        ) {
            self.name = name
            self.arn = arn
            self.deliveryDestinationType = deliveryDestinationType
            self.outputFormat = outputFormat
            self.deliveryDestinationConfiguration = deliveryDestinationConfiguration
            self.roleArn = roleArn
            self.tags = tags
        }
    }
}

extension Amazon.CloudWatchLogs.DeliveryDestination.DeliveryDestinationType {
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

extension Amazon.CloudWatchLogs.DeliveryDestination.OutputFormat {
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

extension Amazon.CloudWatchLogs.DeliveryDestination {
    public enum DeliveryDestinationType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case s3
        case cwl
        case fh
        case xray
        case other(String)
    }
}

extension Amazon.CloudWatchLogs.DeliveryDestination {
    public enum OutputFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case json
        case plain
        case w3c
        case raw
        case parquet
        case other(String)
    }
}
