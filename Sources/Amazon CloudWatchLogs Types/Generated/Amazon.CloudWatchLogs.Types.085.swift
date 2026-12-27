import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OtlpDestinationConfiguration: Hashable, Sendable, JSON.Coded {
        public var authentication: Amazon.CloudWatchLogs.HttpAuthentication
        public var endpoint: String?
        @Named("logsEndpoint")
        public var logsEndpoint: String?
        @Named("tracesEndpoint")
        public var tracesEndpoint: String?
        @Named("maxPayloadSizeInBytes")
        public var maxPayloadSizeInBytes: Int32?
        public var headers: [String: String]?

        public init(
            authentication: Amazon.CloudWatchLogs.HttpAuthentication,
            endpoint: String? = nil,
            logsEndpoint: String? = nil,
            tracesEndpoint: String? = nil,
            maxPayloadSizeInBytes: Int32? = nil,
            headers: [String: String]? = nil
        ) {
            self.authentication = authentication
            self.endpoint = endpoint
            self.logsEndpoint = logsEndpoint
            self.tracesEndpoint = tracesEndpoint
            self.maxPayloadSizeInBytes = maxPayloadSizeInBytes
            self.headers = headers
        }
    }
}
