import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenSearchDataSource: Hashable, Sendable, JSON.Coded {
        @Named("dataSourceName")
        public var dataSourceName: String?
        public var status: Amazon.CloudWatchLogs.OpenSearchResourceStatus?

        public init(dataSourceName: String? = nil, status: Amazon.CloudWatchLogs.OpenSearchResourceStatus? = nil) {
            self.dataSourceName = dataSourceName
            self.status = status
        }
    }
}
