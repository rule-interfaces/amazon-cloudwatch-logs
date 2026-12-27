import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PutDataProtectionPolicyResponse: Hashable, Sendable, JSON.Coded {
        @Named("logGroupIdentifier")
        public var logGroupIdentifier: String?
        @Named("policyDocument")
        public var policyDocument: String?
        @Named("lastUpdatedTime")
        public var lastUpdatedTime: Int64?

        public init(logGroupIdentifier: String? = nil, policyDocument: String? = nil, lastUpdatedTime: Int64? = nil) {
            self.logGroupIdentifier = logGroupIdentifier
            self.policyDocument = policyDocument
            self.lastUpdatedTime = lastUpdatedTime
        }
    }
}
