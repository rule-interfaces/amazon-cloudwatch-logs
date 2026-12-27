import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ParseKeyValue: Hashable, Sendable, JSON.Coded {
        public var source: String?
        public var destination: String?
        @Named("fieldDelimiter")
        public var fieldDelimiter: String?
        @Named("keyValueDelimiter")
        public var keyValueDelimiter: String?
        @Named("keyPrefix")
        public var keyPrefix: String?
        @Named("nonMatchValue")
        public var nonMatchValue: String?
        @Named("overwriteIfExists")
        public var overwriteIfExists: Bool?

        public init(
            source: String? = nil,
            destination: String? = nil,
            fieldDelimiter: String? = nil,
            keyValueDelimiter: String? = nil,
            keyPrefix: String? = nil,
            nonMatchValue: String? = nil,
            overwriteIfExists: Bool? = nil
        ) {
            self.source = source
            self.destination = destination
            self.fieldDelimiter = fieldDelimiter
            self.keyValueDelimiter = keyValueDelimiter
            self.keyPrefix = keyPrefix
            self.nonMatchValue = nonMatchValue
            self.overwriteIfExists = overwriteIfExists
        }
    }
}
