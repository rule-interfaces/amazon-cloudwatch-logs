import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetLogAnomalyDetectorResponse: Hashable, Sendable, JSON.Coded {
        @Named("detectorName")
        public var detectorName: String?
        @Named("logGroupArnList")
        public var logGroupArnList: [String]?
        @Named("evaluationFrequency")
        public var evaluationFrequency: Amazon.CloudWatchLogs.GetLogAnomalyDetectorResponse.EvaluationFrequency?
        @Named("filterPattern")
        public var filterPattern: String?
        @Named("anomalyDetectorStatus")
        public var anomalyDetectorStatus: Amazon.CloudWatchLogs.GetLogAnomalyDetectorResponse.AnomalyDetectorStatus?
        @Named("kmsKeyId")
        public var kmsKeyId: String?
        @Named("creationTimeStamp")
        public var creationTimeStamp: Int64?
        @Named("lastModifiedTimeStamp")
        public var lastModifiedTimeStamp: Int64?
        @Named("anomalyVisibilityTime")
        public var anomalyVisibilityTime: Int64?

        public init(
            detectorName: String? = nil,
            logGroupArnList: [String]? = nil,
            evaluationFrequency: Amazon.CloudWatchLogs.GetLogAnomalyDetectorResponse.EvaluationFrequency? = nil,
            filterPattern: String? = nil,
            anomalyDetectorStatus: Amazon.CloudWatchLogs.GetLogAnomalyDetectorResponse.AnomalyDetectorStatus? = nil,
            kmsKeyId: String? = nil,
            creationTimeStamp: Int64? = nil,
            lastModifiedTimeStamp: Int64? = nil,
            anomalyVisibilityTime: Int64? = nil
        ) {
            self.detectorName = detectorName
            self.logGroupArnList = logGroupArnList
            self.evaluationFrequency = evaluationFrequency
            self.filterPattern = filterPattern
            self.anomalyDetectorStatus = anomalyDetectorStatus
            self.kmsKeyId = kmsKeyId
            self.creationTimeStamp = creationTimeStamp
            self.lastModifiedTimeStamp = lastModifiedTimeStamp
            self.anomalyVisibilityTime = anomalyVisibilityTime
        }
    }
}

extension Amazon.CloudWatchLogs.GetLogAnomalyDetectorResponse.EvaluationFrequency {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ONE_MIN": .oneMin
            case "FIVE_MIN": .fiveMin
            case "TEN_MIN": .tenMin
            case "FIFTEEN_MIN": .fifteenMin
            case "THIRTY_MIN": .thirtyMin
            case "ONE_HOUR": .oneHour
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .oneMin: "ONE_MIN"
        case .fiveMin: "FIVE_MIN"
        case .tenMin: "TEN_MIN"
        case .fifteenMin: "FIFTEEN_MIN"
        case .thirtyMin: "THIRTY_MIN"
        case .oneHour: "ONE_HOUR"
        case .other(let value): value
        }
    }
}

extension Amazon.CloudWatchLogs.GetLogAnomalyDetectorResponse.AnomalyDetectorStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "INITIALIZING": .initializing
            case "TRAINING": .training
            case "ANALYZING": .analyzing
            case "FAILED": .failed
            case "DELETED": .deleted
            case "PAUSED": .paused
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .initializing: "INITIALIZING"
        case .training: "TRAINING"
        case .analyzing: "ANALYZING"
        case .failed: "FAILED"
        case .deleted: "DELETED"
        case .paused: "PAUSED"
        case .other(let value): value
        }
    }
}

extension Amazon.CloudWatchLogs.GetLogAnomalyDetectorResponse {
    public enum EvaluationFrequency: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case oneMin
        case fiveMin
        case tenMin
        case fifteenMin
        case thirtyMin
        case oneHour
        case other(String)
    }
}

extension Amazon.CloudWatchLogs.GetLogAnomalyDetectorResponse {
    public enum AnomalyDetectorStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case initializing
        case training
        case analyzing
        case failed
        case deleted
        case paused
        case other(String)
    }
}
