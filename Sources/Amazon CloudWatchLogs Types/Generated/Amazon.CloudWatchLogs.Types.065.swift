public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListTagsForResourceResponse: Hashable, Sendable, JSON.Coded {
        public var tags: [String: String]?

        public init(tags: [String: String]? = nil) {
            self.tags = tags
        }
    }
}
