import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct S3DeliveryConfiguration: Hashable, Sendable, JSON.Coded {
        @Named("suffixPath")
        public var suffixPath: String?
        @Named("enableHiveCompatiblePath")
        public var enableHiveCompatiblePath: Bool?

        public init(suffixPath: String? = nil, enableHiveCompatiblePath: Bool? = nil) {
            self.suffixPath = suffixPath
            self.enableHiveCompatiblePath = enableHiveCompatiblePath
        }
    }
}
