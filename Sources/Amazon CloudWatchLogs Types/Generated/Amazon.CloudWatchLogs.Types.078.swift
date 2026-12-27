import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Entity: Hashable, Sendable, JSON.Coded {
        @Named("keyAttributes")
        public var keyAttributes: [String: String]?
        public var attributes: [String: String]?

        public init(keyAttributes: [String: String]? = nil, attributes: [String: String]? = nil) {
            self.keyAttributes = keyAttributes
            self.attributes = attributes
        }
    }
}
