public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CopyValue: Hashable, Sendable, JSON.Coded {
        public var entries: [Amazon.CloudWatchLogs.CopyValueEntry]

        public init(entries: [Amazon.CloudWatchLogs.CopyValueEntry]) {
            self.entries = entries
        }
    }
}
