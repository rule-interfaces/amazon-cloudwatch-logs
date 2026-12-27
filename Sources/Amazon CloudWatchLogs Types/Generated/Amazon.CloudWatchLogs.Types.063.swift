import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListSourcesForS3TableIntegrationResponse: Hashable, Sendable, JSON.Coded {
        public var sources: [Amazon.CloudWatchLogs.S3TableIntegrationSource]?
        @Named("nextToken")
        public var nextToken: String?

        public init(sources: [Amazon.CloudWatchLogs.S3TableIntegrationSource]? = nil, nextToken: String? = nil) {
            self.sources = sources
            self.nextToken = nextToken
        }
    }
}
