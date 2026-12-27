import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeResourcePoliciesResponse: Hashable, Sendable, JSON.Coded {
        @Named("resourcePolicies")
        public var resourcePolicies: [Amazon.CloudWatchLogs.ResourcePolicy]?
        @Named("nextToken")
        public var nextToken: String?

        public init(resourcePolicies: [Amazon.CloudWatchLogs.ResourcePolicy]? = nil, nextToken: String? = nil) {
            self.resourcePolicies = resourcePolicies
            self.nextToken = nextToken
        }
    }
}
