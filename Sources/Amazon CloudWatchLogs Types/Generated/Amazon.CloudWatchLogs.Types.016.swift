import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeConfigurationTemplatesResponse: Hashable, Sendable, JSON.Coded {
        @Named("configurationTemplates")
        public var configurationTemplates: [Amazon.CloudWatchLogs.ConfigurationTemplate]?
        @Named("nextToken")
        public var nextToken: String?

        public init(configurationTemplates: [Amazon.CloudWatchLogs.ConfigurationTemplate]? = nil, nextToken: String? = nil) {
            self.configurationTemplates = configurationTemplates
            self.nextToken = nextToken
        }
    }
}
