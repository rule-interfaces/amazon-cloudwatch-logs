import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenSearchCollection: Hashable, Sendable, JSON.Coded {
        @Named("collectionEndpoint")
        public var collectionEndpoint: String?
        @Named("collectionArn")
        public var collectionArn: String?
        public var status: Amazon.CloudWatchLogs.OpenSearchResourceStatus?

        public init(collectionEndpoint: String? = nil, collectionArn: String? = nil, status: Amazon.CloudWatchLogs.OpenSearchResourceStatus? = nil) {
            self.collectionEndpoint = collectionEndpoint
            self.collectionArn = collectionArn
            self.status = status
        }
    }
}
