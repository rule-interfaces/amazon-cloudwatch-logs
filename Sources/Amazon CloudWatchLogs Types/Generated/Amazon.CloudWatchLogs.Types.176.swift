public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogFieldType: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var element: Amazon.CloudWatchLogs.Indirect<Amazon.CloudWatchLogs.LogFieldType>?
        public var fields: [Amazon.CloudWatchLogs.LogFieldsListItem]?

        public init(type: String? = nil, element: Amazon.CloudWatchLogs.Indirect<Amazon.CloudWatchLogs.LogFieldType>? = nil, fields: [Amazon.CloudWatchLogs.LogFieldsListItem]? = nil) {
            self.type = type
            self.element = element
            self.fields = fields
        }
    }
}
