import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct S3TablesIntegration: Hashable, Sendable, JSON.Coded {
        @Named("datasourceName")
        public var datasourceName: String?
        @Named("datasourceType")
        public var datasourceType: String?

        public init(datasourceName: String? = nil, datasourceType: String? = nil) {
            self.datasourceName = datasourceName
            self.datasourceType = datasourceType
        }
    }
}
