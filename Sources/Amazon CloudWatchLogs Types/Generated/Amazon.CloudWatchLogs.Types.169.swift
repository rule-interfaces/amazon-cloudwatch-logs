import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConfigurationTemplateDeliveryConfigValues: Hashable, Sendable, JSON.Coded {
        @Named("recordFields")
        public var recordFields: [String]?
        @Named("fieldDelimiter")
        public var fieldDelimiter: String?
        @Named("s3DeliveryConfiguration")
        public var s3DeliveryConfiguration: Amazon.CloudWatchLogs.S3DeliveryConfiguration?

        public init(recordFields: [String]? = nil, fieldDelimiter: String? = nil, s3DeliveryConfiguration: Amazon.CloudWatchLogs.S3DeliveryConfiguration? = nil) {
            self.recordFields = recordFields
            self.fieldDelimiter = fieldDelimiter
            self.s3DeliveryConfiguration = s3DeliveryConfiguration
        }
    }
}
