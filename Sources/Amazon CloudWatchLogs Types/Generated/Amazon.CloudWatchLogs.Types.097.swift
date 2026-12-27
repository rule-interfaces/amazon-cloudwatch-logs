import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct S3Configuration: Hashable, Sendable, JSON.Coded {
        @Named("destinationIdentifier")
        public var destinationIdentifier: String
        @Named("roleArn")
        public var roleArn: String
        @Named("ownerAccountId")
        public var ownerAccountId: String?
        @Named("kmsKeyId")
        public var kmsKeyId: String?

        public init(destinationIdentifier: String, roleArn: String, ownerAccountId: String? = nil, kmsKeyId: String? = nil) {
            self.destinationIdentifier = destinationIdentifier
            self.roleArn = roleArn
            self.ownerAccountId = ownerAccountId
            self.kmsKeyId = kmsKeyId
        }
    }
}
