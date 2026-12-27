import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delivery: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var arn: String?
        @Named("deliverySourceName")
        public var deliverySourceName: String?
        @Named("deliveryDestinationArn")
        public var deliveryDestinationArn: String?
        @Named("deliveryDestinationType")
        public var deliveryDestinationType: Amazon.CloudWatchLogs.Delivery.DeliveryDestinationType?
        @Named("recordFields")
        public var recordFields: [String]?
        @Named("fieldDelimiter")
        public var fieldDelimiter: String?
        @Named("s3DeliveryConfiguration")
        public var s3DeliveryConfiguration: Amazon.CloudWatchLogs.S3DeliveryConfiguration?
        public var tags: [String: String]?

        public init(
            id: String? = nil,
            arn: String? = nil,
            deliverySourceName: String? = nil,
            deliveryDestinationArn: String? = nil,
            deliveryDestinationType: Amazon.CloudWatchLogs.Delivery.DeliveryDestinationType? = nil,
            recordFields: [String]? = nil,
            fieldDelimiter: String? = nil,
            s3DeliveryConfiguration: Amazon.CloudWatchLogs.S3DeliveryConfiguration? = nil,
            tags: [String: String]? = nil
        ) {
            self.id = id
            self.arn = arn
            self.deliverySourceName = deliverySourceName
            self.deliveryDestinationArn = deliveryDestinationArn
            self.deliveryDestinationType = deliveryDestinationType
            self.recordFields = recordFields
            self.fieldDelimiter = fieldDelimiter
            self.s3DeliveryConfiguration = s3DeliveryConfiguration
            self.tags = tags
        }
    }
}

extension Amazon.CloudWatchLogs.Delivery.DeliveryDestinationType {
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

extension Amazon.CloudWatchLogs.Delivery {
    public enum DeliveryDestinationType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case s3
        case cwl
        case fh
        case xray
        case other(String)
    }
}
