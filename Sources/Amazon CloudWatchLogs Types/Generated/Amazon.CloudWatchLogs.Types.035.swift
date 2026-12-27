import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilterLogEventsResponse: Hashable, Sendable, JSON.Coded {
        public var events: [Amazon.CloudWatchLogs.FilteredLogEvent]?
        @Named("searchedLogStreams")
        public var searchedLogStreams: [Amazon.CloudWatchLogs.SearchedLogStream]?
        @Named("nextToken")
        public var nextToken: String?

        public init(events: [Amazon.CloudWatchLogs.FilteredLogEvent]? = nil, searchedLogStreams: [Amazon.CloudWatchLogs.SearchedLogStream]? = nil, nextToken: String? = nil) {
            self.events = events
            self.searchedLogStreams = searchedLogStreams
            self.nextToken = nextToken
        }
    }
}
