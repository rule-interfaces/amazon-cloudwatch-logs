public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubstituteStringEntry: Hashable, Sendable, JSON.Coded {
        public var source: String
        public var from: String
        public var to: String

        public init(source: String, from: String, to: String) {
            self.source = source
            self.from = from
            self.to = to
        }
    }
}
