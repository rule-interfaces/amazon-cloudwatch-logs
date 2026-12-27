import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenSearchApplication: Hashable, Sendable, JSON.Coded {
        @Named("applicationEndpoint")
        public var applicationEndpoint: String?
        @Named("applicationArn")
        public var applicationArn: String?
        @Named("applicationId")
        public var applicationId: String?
        public var status: Amazon.CloudWatchLogs.OpenSearchResourceStatus?

        public init(applicationEndpoint: String? = nil, applicationArn: String? = nil, applicationId: String? = nil, status: Amazon.CloudWatchLogs.OpenSearchResourceStatus? = nil) {
            self.applicationEndpoint = applicationEndpoint
            self.applicationArn = applicationArn
            self.applicationId = applicationId
            self.status = status
        }
    }
}
