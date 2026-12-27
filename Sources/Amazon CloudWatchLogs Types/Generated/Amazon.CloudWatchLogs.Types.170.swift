public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RecordField: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var mandatory: Bool?

        public init(name: String? = nil, mandatory: Bool? = nil) {
            self.name = name
            self.mandatory = mandatory
        }
    }
}
