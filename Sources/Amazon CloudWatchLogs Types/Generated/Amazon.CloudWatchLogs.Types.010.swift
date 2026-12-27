import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateLookupTableResponse: Hashable, Sendable, JSON.Coded {
        @Named("lookupTableArn")
        public var lookupTableArn: String?
        @Named("createdAt")
        public var createdAt: Int64?

        public init(lookupTableArn: String? = nil, createdAt: Int64? = nil) {
            self.lookupTableArn = lookupTableArn
            self.createdAt = createdAt
        }
    }
}
