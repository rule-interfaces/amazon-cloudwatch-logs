public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TagFilter: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var values: [String]?

        public init(key: String, values: [String]? = nil) {
            self.key = key
            self.values = values
        }
    }
}
