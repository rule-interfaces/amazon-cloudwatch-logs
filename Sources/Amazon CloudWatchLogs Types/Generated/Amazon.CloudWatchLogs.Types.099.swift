import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DryRunResult: Hashable, Sendable, JSON.Coded {
        @Named("totalMatchedLogGroups")
        public var totalMatchedLogGroups: Int32?
        @Named("increasedRetentionLogGroupCount")
        public var increasedRetentionLogGroupCount: Int32?
        @Named("decreasedRetentionLogGroupCount")
        public var decreasedRetentionLogGroupCount: Int32?
        @Named("unchangedRetentionLogGroupCount")
        public var unchangedRetentionLogGroupCount: Int32?
        @Named("failedAnalysisCount")
        public var failedAnalysisCount: Int32?
        @Named("topLogGroupsImpacted")
        public var topLogGroupsImpacted: [Amazon.CloudWatchLogs.LogGroupImpact]?

        public init(
            totalMatchedLogGroups: Int32? = nil,
            increasedRetentionLogGroupCount: Int32? = nil,
            decreasedRetentionLogGroupCount: Int32? = nil,
            unchangedRetentionLogGroupCount: Int32? = nil,
            failedAnalysisCount: Int32? = nil,
            topLogGroupsImpacted: [Amazon.CloudWatchLogs.LogGroupImpact]? = nil
        ) {
            self.totalMatchedLogGroups = totalMatchedLogGroups
            self.increasedRetentionLogGroupCount = increasedRetentionLogGroupCount
            self.decreasedRetentionLogGroupCount = decreasedRetentionLogGroupCount
            self.unchangedRetentionLogGroupCount = unchangedRetentionLogGroupCount
            self.failedAnalysisCount = failedAnalysisCount
            self.topLogGroupsImpacted = topLogGroupsImpacted
        }
    }
}
