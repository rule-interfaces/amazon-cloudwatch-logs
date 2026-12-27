import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogStream: Hashable, Sendable, JSON.Coded {
        @Named("logStreamName")
        public var logStreamName: String?
        @Named("creationTime")
        public var creationTime: Int64?
        @Named("firstEventTimestamp")
        public var firstEventTimestamp: Int64?
        @Named("lastEventTimestamp")
        public var lastEventTimestamp: Int64?
        @Named("lastIngestionTime")
        public var lastIngestionTime: Int64?
        @Named("uploadSequenceToken")
        public var uploadSequenceToken: String?
        public var arn: String?
        @Named("storedBytes")
        public var storedBytes: Int64?

        public init(
            logStreamName: String? = nil,
            creationTime: Int64? = nil,
            firstEventTimestamp: Int64? = nil,
            lastEventTimestamp: Int64? = nil,
            lastIngestionTime: Int64? = nil,
            uploadSequenceToken: String? = nil,
            arn: String? = nil,
            storedBytes: Int64? = nil
        ) {
            self.logStreamName = logStreamName
            self.creationTime = creationTime
            self.firstEventTimestamp = firstEventTimestamp
            self.lastEventTimestamp = lastEventTimestamp
            self.lastIngestionTime = lastIngestionTime
            self.uploadSequenceToken = uploadSequenceToken
            self.arn = arn
            self.storedBytes = storedBytes
        }
    }
}
