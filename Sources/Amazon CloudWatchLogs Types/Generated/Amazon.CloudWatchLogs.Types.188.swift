public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SplitStringEntry: Hashable, Sendable, JSON.Coded {
        public var source: String
        public var delimiter: String

        public init(source: String, delimiter: String) {
            self.source = source
            self.delimiter = delimiter
        }
    }
}
