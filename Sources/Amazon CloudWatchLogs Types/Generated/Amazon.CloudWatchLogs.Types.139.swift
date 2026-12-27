import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RejectedEntityInfo: Hashable, Sendable, JSON.Coded {
        @Named("errorType")
        public var errorType: Amazon.CloudWatchLogs.RejectedEntityInfo.ErrorType

        public init(errorType: Amazon.CloudWatchLogs.RejectedEntityInfo.ErrorType) {
            self.errorType = errorType
        }
    }
}

extension Amazon.CloudWatchLogs.RejectedEntityInfo.ErrorType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "InvalidEntity": .invalidEntity
            case "InvalidTypeValue": .invalidTypeValue
            case "InvalidKeyAttributes": .invalidKeyAttributes
            case "InvalidAttributes": .invalidAttributes
            case "EntitySizeTooLarge": .entitySizeTooLarge
            case "UnsupportedLogGroupType": .unsupportedLogGroupType
            case "MissingRequiredFields": .missingRequiredFields
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .invalidEntity: "InvalidEntity"
        case .invalidTypeValue: "InvalidTypeValue"
        case .invalidKeyAttributes: "InvalidKeyAttributes"
        case .invalidAttributes: "InvalidAttributes"
        case .entitySizeTooLarge: "EntitySizeTooLarge"
        case .unsupportedLogGroupType: "UnsupportedLogGroupType"
        case .missingRequiredFields: "MissingRequiredFields"
        case .other(let value): value
        }
    }
}

extension Amazon.CloudWatchLogs.RejectedEntityInfo {
    public enum ErrorType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case invalidEntity
        case invalidTypeValue
        case invalidKeyAttributes
        case invalidAttributes
        case entitySizeTooLarge
        case unsupportedLogGroupType
        case missingRequiredFields
        case other(String)
    }
}
