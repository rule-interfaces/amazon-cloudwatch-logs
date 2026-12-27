import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImportStatistics: Hashable, Sendable, JSON.Coded {
        @Named("bytesImported")
        public var bytesImported: Int64?

        public init(bytesImported: Int64? = nil) {
            self.bytesImported = bytesImported
        }
    }
}
