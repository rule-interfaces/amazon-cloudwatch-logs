import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeDestinationsResponse: Hashable, Sendable, JSON.Coded {
        public var destinations: [Amazon.CloudWatchLogs.Destination]?
        @Named("nextToken")
        public var nextToken: String?

        public init(destinations: [Amazon.CloudWatchLogs.Destination]? = nil, nextToken: String? = nil) {
            self.destinations = destinations
            self.nextToken = nextToken
        }
    }
}
