import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetricFilterMatchRecord: Hashable, Sendable, JSON.Coded {
        @Named("eventNumber")
        public var eventNumber: Int64?
        @Named("eventMessage")
        public var eventMessage: String?
        @Named("extractedValues")
        public var extractedValues: [String: String]?

        public init(eventNumber: Int64? = nil, eventMessage: String? = nil, extractedValues: [String: String]? = nil) {
            self.eventNumber = eventNumber
            self.eventMessage = eventMessage
            self.extractedValues = extractedValues
        }
    }
}
