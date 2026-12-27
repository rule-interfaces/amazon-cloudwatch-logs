import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LookupTableConfiguration: Hashable, Sendable, JSON.Coded {
        @Named("tableName")
        public var tableName: String
        @Named("roleArn")
        public var roleArn: String
        public var description: String?
        @Named("kmsKeyId")
        public var kmsKeyId: String?
        public var tags: [String: String]?

        public init(tableName: String, roleArn: String, description: String? = nil, kmsKeyId: String? = nil, tags: [String: String]? = nil) {
            self.tableName = tableName
            self.roleArn = roleArn
            self.description = description
            self.kmsKeyId = kmsKeyId
            self.tags = tags
        }
    }
}
