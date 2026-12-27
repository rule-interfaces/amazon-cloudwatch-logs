public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateDeliveryResponse: Hashable, Sendable, JSON.Coded {
        public var delivery: Amazon.CloudWatchLogs.Delivery?

        public init(delivery: Amazon.CloudWatchLogs.Delivery? = nil) {
            self.delivery = delivery
        }
    }
}
