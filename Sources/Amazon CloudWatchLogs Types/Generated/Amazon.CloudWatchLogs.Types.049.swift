import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetQueryResultsResponse: Hashable, Sendable, JSON.Coded {
        @Named("queryLanguage")
        public var queryLanguage: Amazon.CloudWatchLogs.GetQueryResultsResponse.QueryLanguage?
        public var results: [[Amazon.CloudWatchLogs.ResultField]]?
        public var statistics: Amazon.CloudWatchLogs.QueryStatistics?
        public var status: Amazon.CloudWatchLogs.GetQueryResultsResponse.Status?
        @Named("encryptionKey")
        public var encryptionKey: String?
        @Named("nextToken")
        public var nextToken: String?

        public init(
            queryLanguage: Amazon.CloudWatchLogs.GetQueryResultsResponse.QueryLanguage? = nil,
            results: [[Amazon.CloudWatchLogs.ResultField]]? = nil,
            statistics: Amazon.CloudWatchLogs.QueryStatistics? = nil,
            status: Amazon.CloudWatchLogs.GetQueryResultsResponse.Status? = nil,
            encryptionKey: String? = nil,
            nextToken: String? = nil
        ) {
            self.queryLanguage = queryLanguage
            self.results = results
            self.statistics = statistics
            self.status = status
            self.encryptionKey = encryptionKey
            self.nextToken = nextToken
        }
    }
}

extension Amazon.CloudWatchLogs.GetQueryResultsResponse.QueryLanguage {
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

extension Amazon.CloudWatchLogs.GetQueryResultsResponse.Status {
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

extension Amazon.CloudWatchLogs.GetQueryResultsResponse {
    public enum QueryLanguage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cwli
        case sql
        case ppl
        case other(String)
    }
}

extension Amazon.CloudWatchLogs.GetQueryResultsResponse {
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
