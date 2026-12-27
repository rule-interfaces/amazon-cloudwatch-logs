import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateLookupTableResponse: Hashable, Sendable, JSON.Coded {
        @Named("lookupTableArn")
        public var lookupTableArn: String?
        @Named("lastUpdatedTime")
        public var lastUpdatedTime: Int64?

        public init(lookupTableArn: String? = nil, lastUpdatedTime: Int64? = nil) {
            self.lookupTableArn = lookupTableArn
            self.lastUpdatedTime = lastUpdatedTime
        }
    }
}
