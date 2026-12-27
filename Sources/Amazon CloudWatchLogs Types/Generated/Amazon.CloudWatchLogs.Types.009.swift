import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateLogAnomalyDetectorResponse: Hashable, Sendable, JSON.Coded {
        @Named("anomalyDetectorArn")
        public var anomalyDetectorArn: String?

        public init(anomalyDetectorArn: String? = nil) {
            self.anomalyDetectorArn = anomalyDetectorArn
        }
    }
}
