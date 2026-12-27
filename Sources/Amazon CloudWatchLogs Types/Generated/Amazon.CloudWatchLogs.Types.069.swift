import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeliveryDestinationConfiguration: Hashable, Sendable, JSON.Coded {
        @Named("destinationResourceArn")
        public var destinationResourceArn: String

        public init(destinationResourceArn: String) {
            self.destinationResourceArn = destinationResourceArn
        }
    }
}
