import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetStorageTierPolicyResponse: Hashable, Sendable, JSON.Coded {
        @Named("storageTier")
        public var storageTier: Amazon.CloudWatchLogs.GetStorageTierPolicyResponse.StorageTier?
        @Named("lastUpdatedTime")
        public var lastUpdatedTime: Int64?

        public init(storageTier: Amazon.CloudWatchLogs.GetStorageTierPolicyResponse.StorageTier? = nil, lastUpdatedTime: Int64? = nil) {
            self.storageTier = storageTier
            self.lastUpdatedTime = lastUpdatedTime
        }
    }
}

extension Amazon.CloudWatchLogs.GetStorageTierPolicyResponse.StorageTier {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STANDARD": .standard
            case "INTELLIGENT_TIERING": .intelligentTiering
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .standard: "STANDARD"
        case .intelligentTiering: "INTELLIGENT_TIERING"
        case .other(let value): value
        }
    }
}

extension Amazon.CloudWatchLogs.GetStorageTierPolicyResponse {
    public enum StorageTier: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case intelligentTiering
        case other(String)
    }
}
