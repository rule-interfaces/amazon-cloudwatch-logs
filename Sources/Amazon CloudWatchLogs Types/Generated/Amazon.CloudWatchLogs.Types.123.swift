import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogFieldsListItem: Hashable, Sendable, JSON.Coded {
        @Named("logFieldName")
        public var logFieldName: String?
        @Named("logFieldType")
        public var logFieldType: Amazon.CloudWatchLogs.LogFieldType?

        public init(logFieldName: String? = nil, logFieldType: Amazon.CloudWatchLogs.LogFieldType? = nil) {
            self.logFieldName = logFieldName
            self.logFieldType = logFieldType
        }
    }
}
