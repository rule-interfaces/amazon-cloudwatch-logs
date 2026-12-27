import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PutIndexPolicyResponse: Hashable, Sendable, JSON.Coded {
        @Named("indexPolicy")
        public var indexPolicy: Amazon.CloudWatchLogs.IndexPolicy?

        public init(indexPolicy: Amazon.CloudWatchLogs.IndexPolicy? = nil) {
            self.indexPolicy = indexPolicy
        }
    }
}
