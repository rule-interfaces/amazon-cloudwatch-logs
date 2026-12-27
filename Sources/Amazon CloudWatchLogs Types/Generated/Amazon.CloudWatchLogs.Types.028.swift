import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeLookupTablesResponse: Hashable, Sendable, JSON.Coded {
        @Named("lookupTables")
        public var lookupTables: [Amazon.CloudWatchLogs.LookupTable]?
        @Named("nextToken")
        public var nextToken: String?

        public init(lookupTables: [Amazon.CloudWatchLogs.LookupTable]? = nil, nextToken: String? = nil) {
            self.lookupTables = lookupTables
            self.nextToken = nextToken
        }
    }
}
