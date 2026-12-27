import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Policy: Hashable, Sendable, JSON.Coded {
        @Named("deliveryDestinationPolicy")
        public var deliveryDestinationPolicy: String?

        public init(deliveryDestinationPolicy: String? = nil) {
            self.deliveryDestinationPolicy = deliveryDestinationPolicy
        }
    }
}
