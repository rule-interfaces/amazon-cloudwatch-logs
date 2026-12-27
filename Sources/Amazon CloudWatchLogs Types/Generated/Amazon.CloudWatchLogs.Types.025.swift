import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeIndexPoliciesResponse: Hashable, Sendable, JSON.Coded {
        @Named("indexPolicies")
        public var indexPolicies: [Amazon.CloudWatchLogs.IndexPolicy]?
        @Named("nextToken")
        public var nextToken: String?

        public init(indexPolicies: [Amazon.CloudWatchLogs.IndexPolicy]? = nil, nextToken: String? = nil) {
            self.indexPolicies = indexPolicies
            self.nextToken = nextToken
        }
    }
}
