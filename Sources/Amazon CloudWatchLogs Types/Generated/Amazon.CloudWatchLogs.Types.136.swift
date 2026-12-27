import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyslogConfiguration: Hashable, Sendable, JSON.Coded {
        @Named("logGroupArn")
        public var logGroupArn: String?
        @Named("sourceType")
        public var sourceType: String?
        @Named("vpcEndpointId")
        public var vpcEndpointId: String?
        @Named("createdAt")
        public var createdAt: Int64?

        public init(logGroupArn: String? = nil, sourceType: String? = nil, vpcEndpointId: String? = nil, createdAt: Int64? = nil) {
            self.logGroupArn = logGroupArn
            self.sourceType = sourceType
            self.vpcEndpointId = vpcEndpointId
            self.createdAt = createdAt
        }
    }
}
