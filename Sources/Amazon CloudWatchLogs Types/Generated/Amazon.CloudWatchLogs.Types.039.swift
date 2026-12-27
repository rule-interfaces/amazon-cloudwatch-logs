public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetDeliveryDestinationPolicyResponse: Hashable, Sendable, JSON.Coded {
        public var policy: Amazon.CloudWatchLogs.Policy?

        public init(policy: Amazon.CloudWatchLogs.Policy? = nil) {
            self.policy = policy
        }
    }
}
