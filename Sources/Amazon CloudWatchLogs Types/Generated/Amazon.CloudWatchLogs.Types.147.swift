import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListToMap: Hashable, Sendable, JSON.Coded {
        public var source: String
        public var key: String
        @Named("valueKey")
        public var valueKey: String?
        public var target: String?
        public var flatten: Bool?
        @Named("flattenedElement")
        public var flattenedElement: Amazon.CloudWatchLogs.ListToMap.FlattenedElement?

        public init(source: String, key: String, valueKey: String? = nil, target: String? = nil, flatten: Bool? = nil, flattenedElement: Amazon.CloudWatchLogs.ListToMap.FlattenedElement? = nil) {
            self.source = source
            self.key = key
            self.valueKey = valueKey
            self.target = target
            self.flatten = flatten
            self.flattenedElement = flattenedElement
        }
    }
}

extension Amazon.CloudWatchLogs.ListToMap.FlattenedElement {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "first": .first
            case "last": .last
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .first: "first"
        case .last: "last"
        case .other(let value): value
        }
    }
}

extension Amazon.CloudWatchLogs.ListToMap {
    public enum FlattenedElement: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case first
        case last
        case other(String)
    }
}
