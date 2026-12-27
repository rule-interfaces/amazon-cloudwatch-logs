import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiKeyAuthentication: Hashable, Sendable, JSON.Coded {
        @Named("headerName")
        public var headerName: String
        @Named("secretArn")
        public var secretArn: String

        public init(headerName: String, secretArn: String) {
            self.headerName = headerName
            self.secretArn = secretArn
        }
    }
}
