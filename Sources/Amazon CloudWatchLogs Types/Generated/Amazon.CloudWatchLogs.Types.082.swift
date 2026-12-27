import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PutQueryDefinitionResponse: Hashable, Sendable, JSON.Coded {
        @Named("queryDefinitionId")
        public var queryDefinitionId: String?

        public init(queryDefinitionId: String? = nil) {
            self.queryDefinitionId = queryDefinitionId
        }
    }
}
