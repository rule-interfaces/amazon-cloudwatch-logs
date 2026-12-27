import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetTransformerResponse: Hashable, Sendable, JSON.Coded {
        @Named("logGroupIdentifier")
        public var logGroupIdentifier: String?
        @Named("creationTime")
        public var creationTime: Int64?
        @Named("lastModifiedTime")
        public var lastModifiedTime: Int64?
        @Named("transformerConfig")
        public var transformerConfig: [Amazon.CloudWatchLogs.Processor]?

        public init(logGroupIdentifier: String? = nil, creationTime: Int64? = nil, lastModifiedTime: Int64? = nil, transformerConfig: [Amazon.CloudWatchLogs.Processor]? = nil) {
            self.logGroupIdentifier = logGroupIdentifier
            self.creationTime = creationTime
            self.lastModifiedTime = lastModifiedTime
            self.transformerConfig = transformerConfig
        }
    }
}
