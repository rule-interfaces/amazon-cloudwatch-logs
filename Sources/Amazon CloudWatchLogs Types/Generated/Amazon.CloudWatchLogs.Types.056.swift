import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListAnomaliesResponse: Hashable, Sendable, JSON.Coded {
        public var anomalies: [Amazon.CloudWatchLogs.Anomaly]?
        @Named("nextToken")
        public var nextToken: String?

        public init(anomalies: [Amazon.CloudWatchLogs.Anomaly]? = nil, nextToken: String? = nil) {
            self.anomalies = anomalies
            self.nextToken = nextToken
        }
    }
}
