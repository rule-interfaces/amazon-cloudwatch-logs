import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PutIntegrationResponse: Hashable, Sendable, JSON.Coded {
        @Named("integrationName")
        public var integrationName: String?
        @Named("integrationStatus")
        public var integrationStatus: Amazon.CloudWatchLogs.PutIntegrationResponse.IntegrationStatus?

        public init(integrationName: String? = nil, integrationStatus: Amazon.CloudWatchLogs.PutIntegrationResponse.IntegrationStatus? = nil) {
            self.integrationName = integrationName
            self.integrationStatus = integrationStatus
        }
    }
}

extension Amazon.CloudWatchLogs.PutIntegrationResponse.IntegrationStatus {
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

extension Amazon.CloudWatchLogs.PutIntegrationResponse {
    public enum IntegrationStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case provisioning
        case active
        case failed
        case other(String)
    }
}
