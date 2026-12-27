public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MoveKeys: Hashable, Sendable, JSON.Coded {
        public var entries: [Amazon.CloudWatchLogs.MoveKeyEntry]

        public init(entries: [Amazon.CloudWatchLogs.MoveKeyEntry]) {
            self.entries = entries
        }
    }
}
