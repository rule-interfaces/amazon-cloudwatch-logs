public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubstituteString: Hashable, Sendable, JSON.Coded {
        public var entries: [Amazon.CloudWatchLogs.SubstituteStringEntry]

        public init(entries: [Amazon.CloudWatchLogs.SubstituteStringEntry]) {
            self.entries = entries
        }
    }
}
