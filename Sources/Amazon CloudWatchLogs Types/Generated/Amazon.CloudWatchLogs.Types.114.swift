import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryInfo: Hashable, Sendable, JSON.Coded {
        @Named("queryLanguage")
        public var queryLanguage: Amazon.CloudWatchLogs.QueryInfo.QueryLanguage?
        @Named("queryId")
        public var queryId: String?
        @Named("queryString")
        public var queryString: String?
        public var status: Amazon.CloudWatchLogs.QueryInfo.Status?
        @Named("createTime")
        public var createTime: Int64?
        @Named("logGroupName")
        public var logGroupName: String?
        @Named("queryDuration")
        public var queryDuration: Int64?
        @Named("bytesScanned")
        public var bytesScanned: Double?
        @Named("userIdentity")
        public var userIdentity: String?

        public init(
            queryLanguage: Amazon.CloudWatchLogs.QueryInfo.QueryLanguage? = nil,
            queryId: String? = nil,
            queryString: String? = nil,
            status: Amazon.CloudWatchLogs.QueryInfo.Status? = nil,
            createTime: Int64? = nil,
            logGroupName: String? = nil,
            queryDuration: Int64? = nil,
            bytesScanned: Double? = nil,
            userIdentity: String? = nil
        ) {
            self.queryLanguage = queryLanguage
            self.queryId = queryId
            self.queryString = queryString
            self.status = status
            self.createTime = createTime
            self.logGroupName = logGroupName
            self.queryDuration = queryDuration
            self.bytesScanned = bytesScanned
            self.userIdentity = userIdentity
        }
    }
}

extension Amazon.CloudWatchLogs.QueryInfo.QueryLanguage {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CWLI": .cwli
            case "SQL": .sql
            case "PPL": .ppl
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cwli: "CWLI"
        case .sql: "SQL"
        case .ppl: "PPL"
        case .other(let value): value
        }
    }
}

extension Amazon.CloudWatchLogs.QueryInfo.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Scheduled": .scheduled
            case "Running": .running
            case "Complete": .complete
            case "Failed": .failed
            case "Cancelled": .cancelled
            case "Timeout": .timeout
            case "Unknown": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .scheduled: "Scheduled"
        case .running: "Running"
        case .complete: "Complete"
        case .failed: "Failed"
        case .cancelled: "Cancelled"
        case .timeout: "Timeout"
        case .unknown: "Unknown"
        case .other(let value): value
        }
    }
}

extension Amazon.CloudWatchLogs.QueryInfo {
    public enum QueryLanguage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cwli
        case sql
        case ppl
        case other(String)
    }
}

extension Amazon.CloudWatchLogs.QueryInfo {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case scheduled
        case running
        case complete
        case failed
        case cancelled
        case timeout
        case unknown
        case other(String)
    }
}
