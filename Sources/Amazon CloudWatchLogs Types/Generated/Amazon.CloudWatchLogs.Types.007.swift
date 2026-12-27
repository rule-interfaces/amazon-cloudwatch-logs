import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImportFilter: Hashable, Sendable, JSON.Coded {
        @Named("startEventTime")
        public var startEventTime: Int64?
        @Named("endEventTime")
        public var endEventTime: Int64?

        public init(startEventTime: Int64? = nil, endEventTime: Int64? = nil) {
            self.startEventTime = startEventTime
            self.endEventTime = endEventTime
        }
    }
}
