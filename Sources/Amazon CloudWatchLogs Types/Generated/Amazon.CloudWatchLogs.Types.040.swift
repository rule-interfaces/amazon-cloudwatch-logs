import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetDeliverySourceResponse: Hashable, Sendable, JSON.Coded {
        @Named("deliverySource")
        public var deliverySource: Amazon.CloudWatchLogs.DeliverySource?

        public init(deliverySource: Amazon.CloudWatchLogs.DeliverySource? = nil) {
            self.deliverySource = deliverySource
        }
    }
}
