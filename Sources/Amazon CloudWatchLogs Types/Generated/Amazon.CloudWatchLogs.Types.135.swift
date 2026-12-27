import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct S3TableIntegrationSource: Hashable, Sendable, JSON.Coded {
        public var identifier: String?
        @Named("dataSource")
        public var dataSource: Amazon.CloudWatchLogs.DataSource?
        public var status: Amazon.CloudWatchLogs.S3TableIntegrationSource.Status?
        @Named("statusReason")
        public var statusReason: String?
        @Named("createdTimeStamp")
        public var createdTimeStamp: Int64?
        @Named("parentSourceIdentifier")
        public var parentSourceIdentifier: String?

        public init(
            identifier: String? = nil,
            dataSource: Amazon.CloudWatchLogs.DataSource? = nil,
            status: Amazon.CloudWatchLogs.S3TableIntegrationSource.Status? = nil,
            statusReason: String? = nil,
            createdTimeStamp: Int64? = nil,
            parentSourceIdentifier: String? = nil
        ) {
            self.identifier = identifier
            self.dataSource = dataSource
            self.status = status
            self.statusReason = statusReason
            self.createdTimeStamp = createdTimeStamp
            self.parentSourceIdentifier = parentSourceIdentifier
        }
    }
}

extension Amazon.CloudWatchLogs.S3TableIntegrationSource.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACTIVE": .active
            case "UNHEALTHY": .unhealthy
            case "FAILED": .failed
            case "DATA_SOURCE_DELETE_IN_PROGRESS": .dataSourceDeleteInProgress
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "ACTIVE"
        case .unhealthy: "UNHEALTHY"
        case .failed: "FAILED"
        case .dataSourceDeleteInProgress: "DATA_SOURCE_DELETE_IN_PROGRESS"
        case .other(let value): value
        }
    }
}

extension Amazon.CloudWatchLogs.S3TableIntegrationSource {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case unhealthy
        case failed
        case dataSourceDeleteInProgress
        case other(String)
    }
}
