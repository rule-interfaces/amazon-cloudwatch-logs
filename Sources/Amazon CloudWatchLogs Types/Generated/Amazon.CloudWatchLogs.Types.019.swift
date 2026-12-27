import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeDeliverySourcesResponse: Hashable, Sendable, JSON.Coded {
        @Named("deliverySources")
        public var deliverySources: [Amazon.CloudWatchLogs.DeliverySource]?
        @Named("nextToken")
        public var nextToken: String?

        public init(deliverySources: [Amazon.CloudWatchLogs.DeliverySource]? = nil, nextToken: String? = nil) {
            self.deliverySources = deliverySources
            self.nextToken = nextToken
        }
    }
}
