public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ParseJSON: Hashable, Sendable, JSON.Coded {
        public var source: String?
        public var destination: String?

        public init(source: String? = nil, destination: String? = nil) {
            self.source = source
            self.destination = destination
        }
    }
}
