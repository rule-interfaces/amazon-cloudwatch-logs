import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetIntegrationResponse: Hashable, Sendable, JSON.Coded {
        @Named("integrationName")
        public var integrationName: String?
        @Named("integrationType")
        public var integrationType: String?
        @Named("integrationStatus")
        public var integrationStatus: Amazon.CloudWatchLogs.GetIntegrationResponse.IntegrationStatus?
        @Named("integrationDetails")
        public var integrationDetails: Amazon.CloudWatchLogs.IntegrationDetails?

        public init(
            integrationName: String? = nil,
            integrationType: String? = nil,
            integrationStatus: Amazon.CloudWatchLogs.GetIntegrationResponse.IntegrationStatus? = nil,
            integrationDetails: Amazon.CloudWatchLogs.IntegrationDetails? = nil
        ) {
            self.integrationName = integrationName
            self.integrationType = integrationType
            self.integrationStatus = integrationStatus
            self.integrationDetails = integrationDetails
        }
    }
}

extension Amazon.CloudWatchLogs.GetIntegrationResponse.IntegrationStatus {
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

extension Amazon.CloudWatchLogs.GetIntegrationResponse {
    public enum IntegrationStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case provisioning
        case active
        case failed
        case other(String)
    }
}
