import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchedLogStream: Hashable, Sendable, JSON.Coded {
        @Named("logStreamName")
        public var logStreamName: String?
        @Named("searchedCompletely")
        public var searchedCompletely: Bool?

        public init(logStreamName: String? = nil, searchedCompletely: Bool? = nil) {
            self.logStreamName = logStreamName
            self.searchedCompletely = searchedCompletely
        }
    }
}
