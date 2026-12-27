public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveTailSessionMetadata: Hashable, Sendable, JSON.Coded {
        public var sampled: Bool?

        public init(sampled: Bool? = nil) {
            self.sampled = sampled
        }
    }
}
