import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpperCaseString: Hashable, Sendable, JSON.Coded {
        @Named("withKeys")
        public var withKeys: [String]

        public init(withKeys: [String]) {
            self.withKeys = withKeys
        }
    }
}
