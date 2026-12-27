import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryParameter: Hashable, Sendable, JSON.Coded {
        public var name: String
        @Named("defaultValue")
        public var defaultValue: String?
        public var description: String?

        public init(name: String, defaultValue: String? = nil, description: String? = nil) {
            self.name = name
            self.defaultValue = defaultValue
            self.description = description
        }
    }
}
