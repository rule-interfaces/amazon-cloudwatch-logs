import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetLogFieldsResponse: Hashable, Sendable, JSON.Coded {
        @Named("logFields")
        public var logFields: [Amazon.CloudWatchLogs.LogFieldsListItem]?

        public init(logFields: [Amazon.CloudWatchLogs.LogFieldsListItem]? = nil) {
            self.logFields = logFields
        }
    }
}
