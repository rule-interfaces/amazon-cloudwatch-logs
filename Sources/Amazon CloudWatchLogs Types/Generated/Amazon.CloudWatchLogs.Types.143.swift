import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CSV: Hashable, Sendable, JSON.Coded {
        @Named("quoteCharacter")
        public var quoteCharacter: String?
        public var delimiter: String?
        public var columns: [String]?
        public var source: String?
        public var destination: String?

        public init(quoteCharacter: String? = nil, delimiter: String? = nil, columns: [String]? = nil, source: String? = nil, destination: String? = nil) {
            self.quoteCharacter = quoteCharacter
            self.delimiter = delimiter
            self.columns = columns
            self.source = source
            self.destination = destination
        }
    }
}
