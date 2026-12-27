import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourcePolicy: Hashable, Sendable, JSON.Coded {
        @Named("policyName")
        public var policyName: String?
        @Named("policyDocument")
        public var policyDocument: String?
        @Named("lastUpdatedTime")
        public var lastUpdatedTime: Int64?
        @Named("policyScope")
        public var policyScope: Amazon.CloudWatchLogs.ResourcePolicy.PolicyScope?
        @Named("resourceArn")
        public var resourceArn: String?
        @Named("revisionId")
        public var revisionId: String?

        public init(
            policyName: String? = nil,
            policyDocument: String? = nil,
            lastUpdatedTime: Int64? = nil,
            policyScope: Amazon.CloudWatchLogs.ResourcePolicy.PolicyScope? = nil,
            resourceArn: String? = nil,
            revisionId: String? = nil
        ) {
            self.policyName = policyName
            self.policyDocument = policyDocument
            self.lastUpdatedTime = lastUpdatedTime
            self.policyScope = policyScope
            self.resourceArn = resourceArn
            self.revisionId = revisionId
        }
    }
}

extension Amazon.CloudWatchLogs.ResourcePolicy.PolicyScope {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACCOUNT": .account
            case "RESOURCE": .resource
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .account: "ACCOUNT"
        case .resource: "RESOURCE"
        case .other(let value): value
        }
    }
}

extension Amazon.CloudWatchLogs.ResourcePolicy {
    public enum PolicyScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case account
        case resource
        case other(String)
    }
}
