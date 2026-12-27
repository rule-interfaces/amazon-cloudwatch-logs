import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BearerTokenAuthentication: Hashable, Sendable, JSON.Coded {
        @Named("secretArn")
        public var secretArn: String

        public init(secretArn: String) {
            self.secretArn = secretArn
        }
    }
}
