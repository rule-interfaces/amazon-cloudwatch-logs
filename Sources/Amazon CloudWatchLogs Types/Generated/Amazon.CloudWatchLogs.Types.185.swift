import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CopyValueEntry: Hashable, Sendable, JSON.Coded {
        public var source: String
        public var target: String
        @Named("overwriteIfExists")
        public var overwriteIfExists: Bool?

        public init(source: String, target: String, overwriteIfExists: Bool? = nil) {
            self.source = source
            self.target = target
            self.overwriteIfExists = overwriteIfExists
        }
    }
}
