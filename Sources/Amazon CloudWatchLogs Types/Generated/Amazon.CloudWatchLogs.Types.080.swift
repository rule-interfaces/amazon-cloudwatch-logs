import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetricTransformation: Hashable, Sendable, JSON.Coded {
        @Named("metricName")
        public var metricName: String
        @Named("metricNamespace")
        public var metricNamespace: String
        @Named("metricValue")
        public var metricValue: String
        @Named("defaultValue")
        public var defaultValue: Double?
        public var dimensions: [String: String]?
        public var unit: Amazon.CloudWatchLogs.MetricTransformation.Unit?

        public init(
            metricName: String,
            metricNamespace: String,
            metricValue: String,
            defaultValue: Double? = nil,
            dimensions: [String: String]? = nil,
            unit: Amazon.CloudWatchLogs.MetricTransformation.Unit? = nil
        ) {
            self.metricName = metricName
            self.metricNamespace = metricNamespace
            self.metricValue = metricValue
            self.defaultValue = defaultValue
            self.dimensions = dimensions
            self.unit = unit
        }
    }
}

extension Amazon.CloudWatchLogs.MetricTransformation.Unit {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Seconds": .seconds
            case "Microseconds": .microseconds
            case "Milliseconds": .milliseconds
            case "Bytes": .bytes
            case "Kilobytes": .kilobytes
            case "Megabytes": .megabytes
            case "Gigabytes": .gigabytes
            case "Terabytes": .terabytes
            case "Bits": .bits
            case "Kilobits": .kilobits
            case "Megabits": .megabits
            case "Gigabits": .gigabits
            case "Terabits": .terabits
            case "Percent": .percent
            case "Count": .count
            case "Bytes/Second": .bytesSecond
            case "Kilobytes/Second": .kilobytesSecond
            case "Megabytes/Second": .megabytesSecond
            case "Gigabytes/Second": .gigabytesSecond
            case "Terabytes/Second": .terabytesSecond
            case "Bits/Second": .bitsSecond
            case "Kilobits/Second": .kilobitsSecond
            case "Megabits/Second": .megabitsSecond
            case "Gigabits/Second": .gigabitsSecond
            case "Terabits/Second": .terabitsSecond
            case "Count/Second": .countSecond
            case "None": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .seconds: "Seconds"
        case .microseconds: "Microseconds"
        case .milliseconds: "Milliseconds"
        case .bytes: "Bytes"
        case .kilobytes: "Kilobytes"
        case .megabytes: "Megabytes"
        case .gigabytes: "Gigabytes"
        case .terabytes: "Terabytes"
        case .bits: "Bits"
        case .kilobits: "Kilobits"
        case .megabits: "Megabits"
        case .gigabits: "Gigabits"
        case .terabits: "Terabits"
        case .percent: "Percent"
        case .count: "Count"
        case .bytesSecond: "Bytes/Second"
        case .kilobytesSecond: "Kilobytes/Second"
        case .megabytesSecond: "Megabytes/Second"
        case .gigabytesSecond: "Gigabytes/Second"
        case .terabytesSecond: "Terabytes/Second"
        case .bitsSecond: "Bits/Second"
        case .kilobitsSecond: "Kilobits/Second"
        case .megabitsSecond: "Megabits/Second"
        case .gigabitsSecond: "Gigabits/Second"
        case .terabitsSecond: "Terabits/Second"
        case .countSecond: "Count/Second"
        case .none: "None"
        case .other(let value): value
        }
    }
}

extension Amazon.CloudWatchLogs.MetricTransformation {
    public enum Unit: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case seconds
        case microseconds
        case milliseconds
        case bytes
        case kilobytes
        case megabytes
        case gigabytes
        case terabytes
        case bits
        case kilobits
        case megabits
        case gigabits
        case terabits
        case percent
        case count
        case bytesSecond
        case kilobytesSecond
        case megabytesSecond
        case gigabytesSecond
        case terabytesSecond
        case bitsSecond
        case kilobitsSecond
        case megabitsSecond
        case gigabitsSecond
        case terabitsSecond
        case countSecond
        case none
        case other(String)
    }
}
