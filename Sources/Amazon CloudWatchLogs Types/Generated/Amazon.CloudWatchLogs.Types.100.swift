import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountPolicy: Hashable, Sendable, JSON.Coded {
        @Named("policyName")
        public var policyName: String?
        @Named("policyDocument")
        public var policyDocument: String?
        @Named("lastUpdatedTime")
        public var lastUpdatedTime: Int64?
        @Named("policyType")
        public var policyType: Amazon.CloudWatchLogs.AccountPolicy.PolicyType?
        public var scope: String?
        @Named("selectionCriteria")
        public var selectionCriteria: String?
        @Named("accountId")
        public var accountId: String?

        public init(
            policyName: String? = nil,
            policyDocument: String? = nil,
            lastUpdatedTime: Int64? = nil,
            policyType: Amazon.CloudWatchLogs.AccountPolicy.PolicyType? = nil,
            scope: String? = nil,
            selectionCriteria: String? = nil,
            accountId: String? = nil
        ) {
            self.policyName = policyName
            self.policyDocument = policyDocument
            self.lastUpdatedTime = lastUpdatedTime
            self.policyType = policyType
            self.scope = scope
            self.selectionCriteria = selectionCriteria
            self.accountId = accountId
        }
    }
}

extension Amazon.CloudWatchLogs.AccountPolicy.PolicyType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DATA_PROTECTION_POLICY": .dataProtectionPolicy
            case "SUBSCRIPTION_FILTER_POLICY": .subscriptionFilterPolicy
            case "FIELD_INDEX_POLICY": .fieldIndexPolicy
            case "TRANSFORMER_POLICY": .transformerPolicy
            case "METRIC_EXTRACTION_POLICY": .metricExtractionPolicy
            case "RETENTION_POLICY": .retentionPolicy
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .dataProtectionPolicy: "DATA_PROTECTION_POLICY"
        case .subscriptionFilterPolicy: "SUBSCRIPTION_FILTER_POLICY"
        case .fieldIndexPolicy: "FIELD_INDEX_POLICY"
        case .transformerPolicy: "TRANSFORMER_POLICY"
        case .metricExtractionPolicy: "METRIC_EXTRACTION_POLICY"
        case .retentionPolicy: "RETENTION_POLICY"
        case .other(let value): value
        }
    }
}

extension Amazon.CloudWatchLogs.AccountPolicy {
    public enum PolicyType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dataProtectionPolicy
        case subscriptionFilterPolicy
        case fieldIndexPolicy
        case transformerPolicy
        case metricExtractionPolicy
        case retentionPolicy
        case other(String)
    }
}
