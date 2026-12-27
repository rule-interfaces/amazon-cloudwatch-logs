import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RenameKeyEntry: Hashable, Sendable, JSON.Coded {
        public var key: String
        @Named("renameTo")
        public var renameTo: String
        @Named("overwriteIfExists")
        public var overwriteIfExists: Bool?

        public init(key: String, renameTo: String, overwriteIfExists: Bool? = nil) {
            self.key = key
            self.renameTo = renameTo
            self.overwriteIfExists = overwriteIfExists
        }
    }
}
