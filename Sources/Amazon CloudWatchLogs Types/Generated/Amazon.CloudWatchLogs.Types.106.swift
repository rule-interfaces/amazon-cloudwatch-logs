import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FieldIndex: Hashable, Sendable, JSON.Coded {
        @Named("logGroupIdentifier")
        public var logGroupIdentifier: String?
        @Named("fieldIndexName")
        public var fieldIndexName: String?
        @Named("lastScanTime")
        public var lastScanTime: Int64?
        @Named("firstEventTime")
        public var firstEventTime: Int64?
        @Named("lastEventTime")
        public var lastEventTime: Int64?
        public var type: Amazon.CloudWatchLogs.FieldIndex.TypeValue?
        @Named("indexCategory")
        public var indexCategory: Amazon.CloudWatchLogs.FieldIndex.IndexCategory?

        public init(
            logGroupIdentifier: String? = nil,
            fieldIndexName: String? = nil,
            lastScanTime: Int64? = nil,
            firstEventTime: Int64? = nil,
            lastEventTime: Int64? = nil,
            type: Amazon.CloudWatchLogs.FieldIndex.TypeValue? = nil,
            indexCategory: Amazon.CloudWatchLogs.FieldIndex.IndexCategory? = nil
        ) {
            self.logGroupIdentifier = logGroupIdentifier
            self.fieldIndexName = fieldIndexName
            self.lastScanTime = lastScanTime
            self.firstEventTime = firstEventTime
            self.lastEventTime = lastEventTime
            self.type = type
            self.indexCategory = indexCategory
        }
    }
}

extension Amazon.CloudWatchLogs.FieldIndex.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FACET": .facet
            case "FIELD_INDEX": .fieldIndex
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .facet: "FACET"
        case .fieldIndex: "FIELD_INDEX"
        case .other(let value): value
        }
    }
}

extension Amazon.CloudWatchLogs.FieldIndex.IndexCategory {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DEFAULT": .`default`
            case "CUSTOM": .custom
            case "AUTO": .auto
            case "INACTIVE": .inactive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`default`: "DEFAULT"
        case .custom: "CUSTOM"
        case .auto: "AUTO"
        case .inactive: "INACTIVE"
        case .other(let value): value
        }
    }
}

extension Amazon.CloudWatchLogs.FieldIndex {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case facet
        case fieldIndex
        case other(String)
    }
}

extension Amazon.CloudWatchLogs.FieldIndex {
    public enum IndexCategory: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `default`
        case custom
        case auto
        case inactive
        case other(String)
    }
}
