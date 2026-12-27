import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeAccountPoliciesResponse: Hashable, Sendable, JSON.Coded {
        @Named("accountPolicies")
        public var accountPolicies: [Amazon.CloudWatchLogs.AccountPolicy]?
        @Named("nextToken")
        public var nextToken: String?

        public init(accountPolicies: [Amazon.CloudWatchLogs.AccountPolicy]? = nil, nextToken: String? = nil) {
            self.accountPolicies = accountPolicies
            self.nextToken = nextToken
        }
    }
}
