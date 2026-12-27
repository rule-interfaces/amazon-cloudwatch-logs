import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Destination: Hashable, Sendable, JSON.Coded {
        @Named("destinationName")
        public var destinationName: String?
        @Named("targetArn")
        public var targetArn: String?
        @Named("roleArn")
        public var roleArn: String?
        @Named("accessPolicy")
        public var accessPolicy: String?
        public var arn: String?
        @Named("creationTime")
        public var creationTime: Int64?

        public init(destinationName: String? = nil, targetArn: String? = nil, roleArn: String? = nil, accessPolicy: String? = nil, arn: String? = nil, creationTime: Int64? = nil) {
            self.destinationName = destinationName
            self.targetArn = targetArn
            self.roleArn = roleArn
            self.accessPolicy = accessPolicy
            self.arn = arn
            self.creationTime = creationTime
        }
    }
}
