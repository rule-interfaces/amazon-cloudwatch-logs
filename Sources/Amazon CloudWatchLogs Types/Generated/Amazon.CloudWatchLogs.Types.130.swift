import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Anomaly: Hashable, Sendable, JSON.Coded {
        @Named("anomalyId")
        public var anomalyId: String
        @Named("patternId")
        public var patternId: String
        @Named("anomalyDetectorArn")
        public var anomalyDetectorArn: String
        @Named("patternString")
        public var patternString: String
        @Named("firstSeen")
        public var firstSeen: Int64
        @Named("lastSeen")
        public var lastSeen: Int64
        public var description: String
        public var active: Bool
        public var state: Amazon.CloudWatchLogs.Anomaly.State
        public var histogram: [String: Int64]
        @Named("logSamples")
        public var logSamples: [Amazon.CloudWatchLogs.LogEvent]
        @Named("patternTokens")
        public var patternTokens: [Amazon.CloudWatchLogs.PatternToken]
        @Named("logGroupArnList")
        public var logGroupArnList: [String]
        @Named("patternRegex")
        public var patternRegex: String?
        public var priority: String?
        public var suppressed: Bool?
        @Named("suppressedDate")
        public var suppressedDate: Int64?
        @Named("suppressedUntil")
        public var suppressedUntil: Int64?
        @Named("isPatternLevelSuppression")
        public var isPatternLevelSuppression: Bool?

        public init(
            anomalyId: String,
            patternId: String,
            anomalyDetectorArn: String,
            patternString: String,
            firstSeen: Int64,
            lastSeen: Int64,
            description: String,
            active: Bool,
            state: Amazon.CloudWatchLogs.Anomaly.State,
            histogram: [String: Int64],
            logSamples: [Amazon.CloudWatchLogs.LogEvent],
            patternTokens: [Amazon.CloudWatchLogs.PatternToken],
            logGroupArnList: [String],
            patternRegex: String? = nil,
            priority: String? = nil,
            suppressed: Bool? = nil,
            suppressedDate: Int64? = nil,
            suppressedUntil: Int64? = nil,
            isPatternLevelSuppression: Bool? = nil
        ) {
            self.anomalyId = anomalyId
            self.patternId = patternId
            self.anomalyDetectorArn = anomalyDetectorArn
            self.patternString = patternString
            self.firstSeen = firstSeen
            self.lastSeen = lastSeen
            self.description = description
            self.active = active
            self.state = state
            self.histogram = histogram
            self.logSamples = logSamples
            self.patternTokens = patternTokens
            self.logGroupArnList = logGroupArnList
            self.patternRegex = patternRegex
            self.priority = priority
            self.suppressed = suppressed
            self.suppressedDate = suppressedDate
            self.suppressedUntil = suppressedUntil
            self.isPatternLevelSuppression = isPatternLevelSuppression
        }
    }
}

extension Amazon.CloudWatchLogs.Anomaly.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Active": .active
            case "Suppressed": .suppressed
            case "Baseline": .baseline
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "Active"
        case .suppressed: "Suppressed"
        case .baseline: "Baseline"
        case .other(let value): value
        }
    }
}

extension Amazon.CloudWatchLogs.Anomaly {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case suppressed
        case baseline
        case other(String)
    }
}
