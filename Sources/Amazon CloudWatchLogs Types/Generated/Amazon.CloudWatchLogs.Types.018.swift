import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeDeliveryDestinationsResponse: Hashable, Sendable, JSON.Coded {
        @Named("deliveryDestinations")
        public var deliveryDestinations: [Amazon.CloudWatchLogs.DeliveryDestination]?
        @Named("nextToken")
        public var nextToken: String?

        public init(deliveryDestinations: [Amazon.CloudWatchLogs.DeliveryDestination]? = nil, nextToken: String? = nil) {
            self.deliveryDestinations = deliveryDestinations
            self.nextToken = nextToken
        }
    }
}
