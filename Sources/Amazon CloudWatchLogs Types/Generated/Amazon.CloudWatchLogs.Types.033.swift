import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeSubscriptionFiltersResponse: Hashable, Sendable, JSON.Coded {
        @Named("subscriptionFilters")
        public var subscriptionFilters: [Amazon.CloudWatchLogs.SubscriptionFilter]?
        @Named("nextToken")
        public var nextToken: String?

        public init(subscriptionFilters: [Amazon.CloudWatchLogs.SubscriptionFilter]? = nil, nextToken: String? = nil) {
            self.subscriptionFilters = subscriptionFilters
            self.nextToken = nextToken
        }
    }
}
