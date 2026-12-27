import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveTailSessionStart: Hashable, Sendable, JSON.Coded {
        @Named("requestId")
        public var requestId: String?
        @Named("sessionId")
        public var sessionId: String?
        @Named("logGroupIdentifiers")
        public var logGroupIdentifiers: [String]?
        @Named("logStreamNames")
        public var logStreamNames: [String]?
        @Named("logStreamNamePrefixes")
        public var logStreamNamePrefixes: [String]?
        @Named("logEventFilterPattern")
        public var logEventFilterPattern: String?

        public init(
            requestId: String? = nil,
            sessionId: String? = nil,
            logGroupIdentifiers: [String]? = nil,
            logStreamNames: [String]? = nil,
            logStreamNamePrefixes: [String]? = nil,
            logEventFilterPattern: String? = nil
        ) {
            self.requestId = requestId
            self.sessionId = sessionId
            self.logGroupIdentifiers = logGroupIdentifiers
            self.logStreamNames = logStreamNames
            self.logStreamNamePrefixes = logStreamNamePrefixes
            self.logEventFilterPattern = logEventFilterPattern
        }
    }
}
