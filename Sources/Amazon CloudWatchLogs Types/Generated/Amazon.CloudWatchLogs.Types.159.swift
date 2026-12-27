public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SplitString: Hashable, Sendable, JSON.Coded {
        public var entries: [Amazon.CloudWatchLogs.SplitStringEntry]

        public init(entries: [Amazon.CloudWatchLogs.SplitStringEntry]) {
            self.entries = entries
        }
    }
}
