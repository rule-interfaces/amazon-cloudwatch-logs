import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogGroupImpact: Hashable, Sendable, JSON.Coded {
        @Named("logGroupName")
        public var logGroupName: String?
        @Named("currentRetention")
        public var currentRetention: String?
        @Named("proposedRetention")
        public var proposedRetention: String?
        @Named("storedBytes")
        public var storedBytes: Int64?

        public init(logGroupName: String? = nil, currentRetention: String? = nil, proposedRetention: String? = nil, storedBytes: Int64? = nil) {
            self.logGroupName = logGroupName
            self.currentRetention = currentRetention
            self.proposedRetention = proposedRetention
            self.storedBytes = storedBytes
        }
    }
}
