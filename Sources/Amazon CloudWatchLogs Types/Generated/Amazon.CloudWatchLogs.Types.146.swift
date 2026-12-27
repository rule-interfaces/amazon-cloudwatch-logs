public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Grok: Hashable, Sendable, JSON.Coded {
        public var match: String
        public var source: String?

        public init(match: String, source: String? = nil) {
            self.match = match
            self.source = source
        }
    }
}
