import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteAccountPolicyResponse: Hashable, Sendable, JSON.Coded {
        @Named("dryRunResult")
        public var dryRunResult: Amazon.CloudWatchLogs.DryRunResult?

        public init(dryRunResult: Amazon.CloudWatchLogs.DryRunResult? = nil) {
            self.dryRunResult = dryRunResult
        }
    }
}
