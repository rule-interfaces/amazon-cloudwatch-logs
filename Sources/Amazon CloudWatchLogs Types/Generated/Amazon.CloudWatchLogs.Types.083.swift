import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PutResourcePolicyResponse: Hashable, Sendable, JSON.Coded {
        @Named("resourcePolicy")
        public var resourcePolicy: Amazon.CloudWatchLogs.ResourcePolicy?
        @Named("revisionId")
        public var revisionId: String?

        public init(resourcePolicy: Amazon.CloudWatchLogs.ResourcePolicy? = nil, revisionId: String? = nil) {
            self.resourcePolicy = resourcePolicy
            self.revisionId = revisionId
        }
    }
}
