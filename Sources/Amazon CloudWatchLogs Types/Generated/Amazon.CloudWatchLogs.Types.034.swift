public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DisassociateSourceFromS3TableIntegrationResponse: Hashable, Sendable, JSON.Coded {
        public var identifier: String?

        public init(identifier: String? = nil) {
            self.identifier = identifier
        }
    }
}
