import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DateTimeConverter: Hashable, Sendable, JSON.Coded {
        public var source: String
        public var target: String
        @Named("matchPatterns")
        public var matchPatterns: [String]
        @Named("targetFormat")
        public var targetFormat: String?
        @Named("sourceTimezone")
        public var sourceTimezone: String?
        @Named("targetTimezone")
        public var targetTimezone: String?
        public var locale: String?

        public init(source: String, target: String, matchPatterns: [String], targetFormat: String? = nil, sourceTimezone: String? = nil, targetTimezone: String? = nil, locale: String? = nil) {
            self.source = source
            self.target = target
            self.matchPatterns = matchPatterns
            self.targetFormat = targetFormat
            self.sourceTimezone = sourceTimezone
            self.targetTimezone = targetTimezone
            self.locale = locale
        }
    }
}
