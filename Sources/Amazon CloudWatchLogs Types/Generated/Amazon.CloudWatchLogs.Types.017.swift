import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeDeliveriesResponse: Hashable, Sendable, JSON.Coded {
        public var deliveries: [Amazon.CloudWatchLogs.Delivery]?
        @Named("nextToken")
        public var nextToken: String?

        public init(deliveries: [Amazon.CloudWatchLogs.Delivery]? = nil, nextToken: String? = nil) {
            self.deliveries = deliveries
            self.nextToken = nextToken
        }
    }
}
