import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DestinationConfiguration: Hashable, Sendable, JSON.Coded {
        @Named("s3Configuration")
        public var s3Configuration: Amazon.CloudWatchLogs.S3Configuration?
        @Named("lookupTableConfiguration")
        public var lookupTableConfiguration: Amazon.CloudWatchLogs.LookupTableConfiguration?

        public init(s3Configuration: Amazon.CloudWatchLogs.S3Configuration? = nil, lookupTableConfiguration: Amazon.CloudWatchLogs.LookupTableConfiguration? = nil) {
            self.s3Configuration = s3Configuration
            self.lookupTableConfiguration = lookupTableConfiguration
        }
    }
}
