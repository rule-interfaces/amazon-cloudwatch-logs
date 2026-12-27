import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenSearchEncryptionPolicy: Hashable, Sendable, JSON.Coded {
        @Named("policyName")
        public var policyName: String?
        public var status: Amazon.CloudWatchLogs.OpenSearchResourceStatus?

        public init(policyName: String? = nil, status: Amazon.CloudWatchLogs.OpenSearchResourceStatus? = nil) {
            self.policyName = policyName
            self.status = status
        }
    }
}
