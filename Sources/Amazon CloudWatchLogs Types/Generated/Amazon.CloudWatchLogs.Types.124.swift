public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogGroupField: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var percent: Int32?

        public init(name: String? = nil, percent: Int32? = nil) {
            self.name = name
            self.percent = percent
        }
    }
}
