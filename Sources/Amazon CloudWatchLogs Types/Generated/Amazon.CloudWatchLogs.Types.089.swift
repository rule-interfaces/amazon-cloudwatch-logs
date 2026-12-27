public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StopQueryResponse: Hashable, Sendable, JSON.Coded {
        public var success: Bool?

        public init(success: Bool? = nil) {
            self.success = success
        }
    }
}
