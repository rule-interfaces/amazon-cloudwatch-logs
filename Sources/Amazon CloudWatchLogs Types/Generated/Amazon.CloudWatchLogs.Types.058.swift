import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListLogAnomalyDetectorsResponse: Hashable, Sendable, JSON.Coded {
        @Named("anomalyDetectors")
        public var anomalyDetectors: [Amazon.CloudWatchLogs.AnomalyDetector]?
        @Named("nextToken")
        public var nextToken: String?

        public init(anomalyDetectors: [Amazon.CloudWatchLogs.AnomalyDetector]? = nil, nextToken: String? = nil) {
            self.anomalyDetectors = anomalyDetectors
            self.nextToken = nextToken
        }
    }
}
