import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenSearchResourceConfig: Hashable, Sendable, JSON.Coded {
        @Named("dataSourceRoleArn")
        public var dataSourceRoleArn: String
        @Named("dashboardViewerPrincipals")
        public var dashboardViewerPrincipals: [String]
        @Named("retentionDays")
        public var retentionDays: Int32
        @Named("kmsKeyArn")
        public var kmsKeyArn: String?
        @Named("applicationArn")
        public var applicationArn: String?

        public init(dataSourceRoleArn: String, dashboardViewerPrincipals: [String], retentionDays: Int32, kmsKeyArn: String? = nil, applicationArn: String? = nil) {
            self.dataSourceRoleArn = dataSourceRoleArn
            self.dashboardViewerPrincipals = dashboardViewerPrincipals
            self.retentionDays = retentionDays
            self.kmsKeyArn = kmsKeyArn
            self.applicationArn = applicationArn
        }
    }
}
