public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TypeConverter: Hashable, Sendable, JSON.Coded {
        public var entries: [Amazon.CloudWatchLogs.TypeConverterEntry]

        public init(entries: [Amazon.CloudWatchLogs.TypeConverterEntry]) {
            self.entries = entries
        }
    }
}
