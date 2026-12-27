public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RenameKeys: Hashable, Sendable, JSON.Coded {
        public var entries: [Amazon.CloudWatchLogs.RenameKeyEntry]

        public init(entries: [Amazon.CloudWatchLogs.RenameKeyEntry]) {
            self.entries = entries
        }
    }
}
