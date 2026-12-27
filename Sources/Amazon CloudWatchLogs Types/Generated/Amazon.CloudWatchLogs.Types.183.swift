import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HttpBasicAuthentication: Hashable, Sendable, JSON.Coded {
        public var username: String
        @Named("secretArn")
        public var secretArn: String

        public init(username: String, secretArn: String) {
            self.username = username
            self.secretArn = secretArn
        }
    }
}
