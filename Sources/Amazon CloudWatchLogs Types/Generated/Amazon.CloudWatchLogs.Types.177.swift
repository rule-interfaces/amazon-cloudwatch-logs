import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScheduledQueryDestination: Hashable, Sendable, JSON.Coded {
        @Named("destinationType")
        public var destinationType: Amazon.CloudWatchLogs.ScheduledQueryDestination.DestinationType?
        @Named("destinationIdentifier")
        public var destinationIdentifier: String?
        public var status: Amazon.CloudWatchLogs.ScheduledQueryDestination.Status?
        @Named("processedIdentifier")
        public var processedIdentifier: String?
        @Named("errorMessage")
        public var errorMessage: String?

        public init(
            destinationType: Amazon.CloudWatchLogs.ScheduledQueryDestination.DestinationType? = nil,
            destinationIdentifier: String? = nil,
            status: Amazon.CloudWatchLogs.ScheduledQueryDestination.Status? = nil,
            processedIdentifier: String? = nil,
            errorMessage: String? = nil
        ) {
            self.destinationType = destinationType
            self.destinationIdentifier = destinationIdentifier
            self.status = status
            self.processedIdentifier = processedIdentifier
            self.errorMessage = errorMessage
        }
    }
}

extension Amazon.CloudWatchLogs.ScheduledQueryDestination.DestinationType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "S3": .s3
            case "LOOKUP_TABLE": .lookupTable
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .s3: "S3"
        case .lookupTable: "LOOKUP_TABLE"
        case .other(let value): value
        }
    }
}

extension Amazon.CloudWatchLogs.ScheduledQueryDestination.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "IN_PROGRESS": .inProgress
            case "CLIENT_ERROR": .clientError
            case "FAILED": .failed
            case "COMPLETE": .complete
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inProgress: "IN_PROGRESS"
        case .clientError: "CLIENT_ERROR"
        case .failed: "FAILED"
        case .complete: "COMPLETE"
        case .other(let value): value
        }
    }
}

extension Amazon.CloudWatchLogs.ScheduledQueryDestination {
    public enum DestinationType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case s3
        case lookupTable
        case other(String)
    }
}

extension Amazon.CloudWatchLogs.ScheduledQueryDestination {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case clientError
        case failed
        case complete
        case other(String)
    }
}
