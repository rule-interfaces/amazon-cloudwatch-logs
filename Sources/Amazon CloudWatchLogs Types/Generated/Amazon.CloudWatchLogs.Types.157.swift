public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ParseWAF: Hashable, Sendable, JSON.Coded {
        public var source: String?

        public init(source: String? = nil) {
            self.source = source
        }
    }
}
