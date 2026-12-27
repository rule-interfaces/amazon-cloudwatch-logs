import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndexPolicy: Hashable, Sendable, JSON.Coded {
        @Named("logGroupIdentifier")
        public var logGroupIdentifier: String?
        @Named("lastUpdateTime")
        public var lastUpdateTime: Int64?
        @Named("policyDocument")
        public var policyDocument: String?
        @Named("policyName")
        public var policyName: String?
        public var source: Amazon.CloudWatchLogs.IndexPolicy.Source?

        public init(
            logGroupIdentifier: String? = nil,
            lastUpdateTime: Int64? = nil,
            policyDocument: String? = nil,
            policyName: String? = nil,
            source: Amazon.CloudWatchLogs.IndexPolicy.Source? = nil
        ) {
            self.logGroupIdentifier = logGroupIdentifier
            self.lastUpdateTime = lastUpdateTime
            self.policyDocument = policyDocument
            self.policyName = policyName
            self.source = source
        }
    }
}

extension Amazon.CloudWatchLogs.IndexPolicy.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACCOUNT": .account
            case "LOG_GROUP": .logGroup
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .account: "ACCOUNT"
        case .logGroup: "LOG_GROUP"
        case .other(let value): value
        }
    }
}

extension Amazon.CloudWatchLogs.IndexPolicy {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case account
        case logGroup
        case other(String)
    }
}
