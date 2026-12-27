import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StartQueryResponse: Hashable, Sendable, JSON.Coded {
        @Named("queryId")
        public var queryId: String?

        public init(queryId: String? = nil) {
            self.queryId = queryId
        }
    }
}
