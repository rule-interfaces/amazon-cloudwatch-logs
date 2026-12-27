import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TestTransformerResponse: Hashable, Sendable, JSON.Coded {
        @Named("transformedLogs")
        public var transformedLogs: [Amazon.CloudWatchLogs.TransformedLogRecord]?

        public init(transformedLogs: [Amazon.CloudWatchLogs.TransformedLogRecord]? = nil) {
            self.transformedLogs = transformedLogs
        }
    }
}
