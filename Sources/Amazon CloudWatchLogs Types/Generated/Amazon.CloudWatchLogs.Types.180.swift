import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PatternToken: Hashable, Sendable, JSON.Coded {
        @Named("dynamicTokenPosition")
        public var dynamicTokenPosition: Int32?
        @Named("isDynamic")
        public var isDynamic: Bool?
        @Named("tokenString")
        public var tokenString: String?
        public var enumerations: [String: Int64]?
        @Named("inferredTokenName")
        public var inferredTokenName: String?

        public init(dynamicTokenPosition: Int32? = nil, isDynamic: Bool? = nil, tokenString: String? = nil, enumerations: [String: Int64]? = nil, inferredTokenName: String? = nil) {
            self.dynamicTokenPosition = dynamicTokenPosition
            self.isDynamic = isDynamic
            self.tokenString = tokenString
            self.enumerations = enumerations
            self.inferredTokenName = inferredTokenName
        }
    }
}
