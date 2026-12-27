public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TypeConverterEntry: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var type: Amazon.CloudWatchLogs.TypeConverterEntry.TypeValue

        public init(key: String, type: Amazon.CloudWatchLogs.TypeConverterEntry.TypeValue) {
            self.key = key
            self.type = type
        }
    }
}

extension Amazon.CloudWatchLogs.TypeConverterEntry.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "boolean": .boolean
            case "integer": .integer
            case "double": .double
            case "string": .string
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .boolean: "boolean"
        case .integer: "integer"
        case .double: "double"
        case .string: "string"
        case .other(let value): value
        }
    }
}

extension Amazon.CloudWatchLogs.TypeConverterEntry {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case boolean
        case integer
        case double
        case string
        case other(String)
    }
}
