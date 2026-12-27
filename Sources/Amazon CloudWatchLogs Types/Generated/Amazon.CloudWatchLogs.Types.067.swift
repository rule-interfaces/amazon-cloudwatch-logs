import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PutAccountPolicyResponse: Hashable, Sendable, JSON.Coded {
        @Named("accountPolicy")
        public var accountPolicy: Amazon.CloudWatchLogs.AccountPolicy?
        @Named("dryRunResult")
        public var dryRunResult: Amazon.CloudWatchLogs.DryRunResult?

        public init(accountPolicy: Amazon.CloudWatchLogs.AccountPolicy? = nil, dryRunResult: Amazon.CloudWatchLogs.DryRunResult? = nil) {
            self.accountPolicy = accountPolicy
            self.dryRunResult = dryRunResult
        }
    }
}
