public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddKeys: Hashable, Sendable, JSON.Coded {
        public var entries: [Amazon.CloudWatchLogs.AddKeyEntry]

        public init(entries: [Amazon.CloudWatchLogs.AddKeyEntry]) {
            self.entries = entries
        }
    }
}
