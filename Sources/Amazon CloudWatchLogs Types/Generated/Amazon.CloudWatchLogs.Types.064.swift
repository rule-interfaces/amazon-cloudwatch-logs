import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListSyslogConfigurationsResponse: Hashable, Sendable, JSON.Coded {
        @Named("syslogConfigurations")
        public var syslogConfigurations: [Amazon.CloudWatchLogs.SyslogConfiguration]?
        @Named("nextToken")
        public var nextToken: String?

        public init(syslogConfigurations: [Amazon.CloudWatchLogs.SyslogConfiguration]? = nil, nextToken: String? = nil) {
            self.syslogConfigurations = syslogConfigurations
            self.nextToken = nextToken
        }
    }
}
