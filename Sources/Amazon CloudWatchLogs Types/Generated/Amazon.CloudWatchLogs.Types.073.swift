public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PutDestinationResponse: Hashable, Sendable, JSON.Coded {
        public var destination: Amazon.CloudWatchLogs.Destination?

        public init(destination: Amazon.CloudWatchLogs.Destination? = nil) {
            self.destination = destination
        }
    }
}
