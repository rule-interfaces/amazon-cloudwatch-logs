import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntegrationSummary: Hashable, Sendable, JSON.Coded {
        @Named("integrationName")
        public var integrationName: String?
        @Named("integrationType")
        public var integrationType: String?
        @Named("integrationStatus")
        public var integrationStatus: Amazon.CloudWatchLogs.IntegrationSummary.IntegrationStatus?

        public init(integrationName: String? = nil, integrationType: String? = nil, integrationStatus: Amazon.CloudWatchLogs.IntegrationSummary.IntegrationStatus? = nil) {
            self.integrationName = integrationName
            self.integrationType = integrationType
            self.integrationStatus = integrationStatus
        }
    }
}

extension Amazon.CloudWatchLogs.IntegrationSummary.IntegrationStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PROVISIONING": .provisioning
            case "ACTIVE": .active
            case "FAILED": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .provisioning: "PROVISIONING"
        case .active: "ACTIVE"
        case .failed: "FAILED"
        case .other(let value): value
        }
    }
}

extension Amazon.CloudWatchLogs.IntegrationSummary {
    public enum IntegrationStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case provisioning
        case active
        case failed
        case other(String)
    }
}
