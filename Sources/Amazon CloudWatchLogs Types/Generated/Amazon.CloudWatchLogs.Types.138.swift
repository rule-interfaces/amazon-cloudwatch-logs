import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RejectedLogEventsInfo: Hashable, Sendable, JSON.Coded {
        @Named("tooNewLogEventStartIndex")
        public var tooNewLogEventStartIndex: Int32?
        @Named("tooOldLogEventEndIndex")
        public var tooOldLogEventEndIndex: Int32?
        @Named("expiredLogEventEndIndex")
        public var expiredLogEventEndIndex: Int32?

        public init(tooNewLogEventStartIndex: Int32? = nil, tooOldLogEventEndIndex: Int32? = nil, expiredLogEventEndIndex: Int32? = nil) {
            self.tooNewLogEventStartIndex = tooNewLogEventStartIndex
            self.tooOldLogEventEndIndex = tooOldLogEventEndIndex
            self.expiredLogEventEndIndex = expiredLogEventEndIndex
        }
    }
}
