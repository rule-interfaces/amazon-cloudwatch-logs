import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeliverySourceConfigurationSchema: Hashable, Sendable, JSON.Coded {
        @Named("keyName")
        public var keyName: String
        @Named("valueType")
        public var valueType: Amazon.CloudWatchLogs.DeliverySourceConfigurationSchema.ValueType
        @Named("defaultValue")
        public var defaultValue: String
        @Named("supportedValues")
        public var supportedValues: [String]?
        @Named("minValue")
        public var minValue: Double?
        @Named("maxValue")
        public var maxValue: Double?

        public init(
            keyName: String,
            valueType: Amazon.CloudWatchLogs.DeliverySourceConfigurationSchema.ValueType,
            defaultValue: String,
            supportedValues: [String]? = nil,
            minValue: Double? = nil,
            maxValue: Double? = nil
        ) {
            self.keyName = keyName
            self.valueType = valueType
            self.defaultValue = defaultValue
            self.supportedValues = supportedValues
            self.minValue = minValue
            self.maxValue = maxValue
        }
    }
}

extension Amazon.CloudWatchLogs.DeliverySourceConfigurationSchema.ValueType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "string": .string
            case "boolean": .boolean
            case "int": .int
            case "double": .double
            case "long": .long
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .string: "string"
        case .boolean: "boolean"
        case .int: "int"
        case .double: "double"
        case .long: "long"
        case .other(let value): value
        }
    }
}

extension Amazon.CloudWatchLogs.DeliverySourceConfigurationSchema {
    public enum ValueType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case string
        case boolean
        case int
        case double
        case long
        case other(String)
    }
}
