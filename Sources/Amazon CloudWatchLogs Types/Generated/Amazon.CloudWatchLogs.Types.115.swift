import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryDefinition: Hashable, Sendable, JSON.Coded {
        @Named("queryLanguage")
        public var queryLanguage: Amazon.CloudWatchLogs.QueryDefinition.QueryLanguage?
        @Named("queryDefinitionId")
        public var queryDefinitionId: String?
        public var name: String?
        @Named("queryString")
        public var queryString: String?
        @Named("lastModified")
        public var lastModified: Int64?
        @Named("logGroupNames")
        public var logGroupNames: [String]?
        public var parameters: [Amazon.CloudWatchLogs.QueryParameter]?

        public init(
            queryLanguage: Amazon.CloudWatchLogs.QueryDefinition.QueryLanguage? = nil,
            queryDefinitionId: String? = nil,
            name: String? = nil,
            queryString: String? = nil,
            lastModified: Int64? = nil,
            logGroupNames: [String]? = nil,
            parameters: [Amazon.CloudWatchLogs.QueryParameter]? = nil
        ) {
            self.queryLanguage = queryLanguage
            self.queryDefinitionId = queryDefinitionId
            self.name = name
            self.queryString = queryString
            self.lastModified = lastModified
            self.logGroupNames = logGroupNames
            self.parameters = parameters
        }
    }
}

extension Amazon.CloudWatchLogs.QueryDefinition.QueryLanguage {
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

extension Amazon.CloudWatchLogs.QueryDefinition {
    public enum QueryLanguage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cwli
        case sql
        case ppl
        case other(String)
    }
}
