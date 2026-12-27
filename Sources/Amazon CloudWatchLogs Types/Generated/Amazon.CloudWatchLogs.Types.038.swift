import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetDeliveryDestinationResponse: Hashable, Sendable, JSON.Coded {
        @Named("deliveryDestination")
        public var deliveryDestination: Amazon.CloudWatchLogs.DeliveryDestination?

        public init(deliveryDestination: Amazon.CloudWatchLogs.DeliveryDestination? = nil) {
            self.deliveryDestination = deliveryDestination
        }
    }
}
