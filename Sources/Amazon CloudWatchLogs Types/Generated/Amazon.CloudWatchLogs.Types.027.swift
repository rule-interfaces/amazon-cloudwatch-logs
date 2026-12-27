import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeLogStreamsResponse: Hashable, Sendable, JSON.Coded {
        @Named("logStreams")
        public var logStreams: [Amazon.CloudWatchLogs.LogStream]?
        @Named("nextToken")
        public var nextToken: String?

        public init(logStreams: [Amazon.CloudWatchLogs.LogStream]? = nil, nextToken: String? = nil) {
            self.logStreams = logStreams
            self.nextToken = nextToken
        }
    }
}
