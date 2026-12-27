import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeMetricFiltersResponse: Hashable, Sendable, JSON.Coded {
        @Named("metricFilters")
        public var metricFilters: [Amazon.CloudWatchLogs.MetricFilter]?
        @Named("nextToken")
        public var nextToken: String?

        public init(metricFilters: [Amazon.CloudWatchLogs.MetricFilter]? = nil, nextToken: String? = nil) {
            self.metricFilters = metricFilters
            self.nextToken = nextToken
        }
    }
}
