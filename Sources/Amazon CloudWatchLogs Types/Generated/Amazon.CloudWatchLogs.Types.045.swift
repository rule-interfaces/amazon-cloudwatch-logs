import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetLogGroupFieldsResponse: Hashable, Sendable, JSON.Coded {
        @Named("logGroupFields")
        public var logGroupFields: [Amazon.CloudWatchLogs.LogGroupField]?

        public init(logGroupFields: [Amazon.CloudWatchLogs.LogGroupField]? = nil) {
            self.logGroupFields = logGroupFields
        }
    }
}
