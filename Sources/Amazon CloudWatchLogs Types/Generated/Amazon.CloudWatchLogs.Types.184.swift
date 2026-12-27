import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddKeyEntry: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var value: String
        @Named("overwriteIfExists")
        public var overwriteIfExists: Bool?

        public init(key: String, value: String, overwriteIfExists: Bool? = nil) {
            self.key = key
            self.value = value
            self.overwriteIfExists = overwriteIfExists
        }
    }
}
