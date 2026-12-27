import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeImportTaskBatchesResponse: Hashable, Sendable, JSON.Coded {
        @Named("importSourceArn")
        public var importSourceArn: String?
        @Named("importId")
        public var importId: String?
        @Named("importBatches")
        public var importBatches: [Amazon.CloudWatchLogs.ImportBatch]?
        @Named("nextToken")
        public var nextToken: String?

        public init(importSourceArn: String? = nil, importId: String? = nil, importBatches: [Amazon.CloudWatchLogs.ImportBatch]? = nil, nextToken: String? = nil) {
            self.importSourceArn = importSourceArn
            self.importId = importId
            self.importBatches = importBatches
            self.nextToken = nextToken
        }
    }
}
