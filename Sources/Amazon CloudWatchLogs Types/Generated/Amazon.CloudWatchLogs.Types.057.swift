import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListIntegrationsResponse: Hashable, Sendable, JSON.Coded {
        @Named("integrationSummaries")
        public var integrationSummaries: [Amazon.CloudWatchLogs.IntegrationSummary]?

        public init(integrationSummaries: [Amazon.CloudWatchLogs.IntegrationSummary]? = nil) {
            self.integrationSummaries = integrationSummaries
        }
    }
}
