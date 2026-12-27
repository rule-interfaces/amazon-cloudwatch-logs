import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetLookupTableResponse: Hashable, Sendable, JSON.Coded {
        @Named("lookupTableArn")
        public var lookupTableArn: String?
        @Named("lookupTableName")
        public var lookupTableName: String?
        public var description: String?
        @Named("tableBody")
        public var tableBody: String?
        @Named("sizeBytes")
        public var sizeBytes: Int64?
        @Named("lastUpdatedTime")
        public var lastUpdatedTime: Int64?
        @Named("kmsKeyId")
        public var kmsKeyId: String?

        public init(
            lookupTableArn: String? = nil,
            lookupTableName: String? = nil,
            description: String? = nil,
            tableBody: String? = nil,
            sizeBytes: Int64? = nil,
            lastUpdatedTime: Int64? = nil,
            kmsKeyId: String? = nil
        ) {
            self.lookupTableArn = lookupTableArn
            self.lookupTableName = lookupTableName
            self.description = description
            self.tableBody = tableBody
            self.sizeBytes = sizeBytes
            self.lastUpdatedTime = lastUpdatedTime
            self.kmsKeyId = kmsKeyId
        }
    }
}
