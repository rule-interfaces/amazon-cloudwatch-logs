import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenSearchResourceStatus: Hashable, Sendable, JSON.Coded {
        public var status: Amazon.CloudWatchLogs.OpenSearchResourceStatus.Status?
        @Named("statusMessage")
        public var statusMessage: String?

        public init(status: Amazon.CloudWatchLogs.OpenSearchResourceStatus.Status? = nil, statusMessage: String? = nil) {
            self.status = status
            self.statusMessage = statusMessage
        }
    }
}

extension Amazon.CloudWatchLogs.OpenSearchResourceStatus.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACTIVE": .active
            case "NOT_FOUND": .notFound
            case "ERROR": .error
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "ACTIVE"
        case .notFound: "NOT_FOUND"
        case .error: "ERROR"
        case .other(let value): value
        }
    }
}

extension Amazon.CloudWatchLogs.OpenSearchResourceStatus {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case notFound
        case error
        case other(String)
    }
}
