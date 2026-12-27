public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TestMetricFilterResponse: Hashable, Sendable, JSON.Coded {
        public var matches: [Amazon.CloudWatchLogs.MetricFilterMatchRecord]?

        public init(matches: [Amazon.CloudWatchLogs.MetricFilterMatchRecord]? = nil) {
            self.matches = matches
        }
    }
}
