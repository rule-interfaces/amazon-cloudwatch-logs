import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryStatistics: Hashable, Sendable, JSON.Coded {
        @Named("recordsMatched")
        public var recordsMatched: Double?
        @Named("recordsScanned")
        public var recordsScanned: Double?
        @Named("estimatedRecordsSkipped")
        public var estimatedRecordsSkipped: Double?
        @Named("bytesScanned")
        public var bytesScanned: Double?
        @Named("estimatedBytesSkipped")
        public var estimatedBytesSkipped: Double?
        @Named("logGroupsScanned")
        public var logGroupsScanned: Double?
        @Named("resultCount")
        public var resultCount: Double?

        public init(
            recordsMatched: Double? = nil,
            recordsScanned: Double? = nil,
            estimatedRecordsSkipped: Double? = nil,
            bytesScanned: Double? = nil,
            estimatedBytesSkipped: Double? = nil,
            logGroupsScanned: Double? = nil,
            resultCount: Double? = nil
        ) {
            self.recordsMatched = recordsMatched
            self.recordsScanned = recordsScanned
            self.estimatedRecordsSkipped = estimatedRecordsSkipped
            self.bytesScanned = bytesScanned
            self.estimatedBytesSkipped = estimatedBytesSkipped
            self.logGroupsScanned = logGroupsScanned
            self.resultCount = resultCount
        }
    }
}
