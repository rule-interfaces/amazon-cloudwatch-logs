import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenSearchIntegrationDetails: Hashable, Sendable, JSON.Coded {
        @Named("dataSource")
        public var dataSource: Amazon.CloudWatchLogs.OpenSearchDataSource?
        public var application: Amazon.CloudWatchLogs.OpenSearchApplication?
        public var collection: Amazon.CloudWatchLogs.OpenSearchCollection?
        public var workspace: Amazon.CloudWatchLogs.OpenSearchWorkspace?
        @Named("encryptionPolicy")
        public var encryptionPolicy: Amazon.CloudWatchLogs.OpenSearchEncryptionPolicy?
        @Named("networkPolicy")
        public var networkPolicy: Amazon.CloudWatchLogs.OpenSearchNetworkPolicy?
        @Named("accessPolicy")
        public var accessPolicy: Amazon.CloudWatchLogs.OpenSearchDataAccessPolicy?
        @Named("lifecyclePolicy")
        public var lifecyclePolicy: Amazon.CloudWatchLogs.OpenSearchLifecyclePolicy?

        public init(
            dataSource: Amazon.CloudWatchLogs.OpenSearchDataSource? = nil,
            application: Amazon.CloudWatchLogs.OpenSearchApplication? = nil,
            collection: Amazon.CloudWatchLogs.OpenSearchCollection? = nil,
            workspace: Amazon.CloudWatchLogs.OpenSearchWorkspace? = nil,
            encryptionPolicy: Amazon.CloudWatchLogs.OpenSearchEncryptionPolicy? = nil,
            networkPolicy: Amazon.CloudWatchLogs.OpenSearchNetworkPolicy? = nil,
            accessPolicy: Amazon.CloudWatchLogs.OpenSearchDataAccessPolicy? = nil,
            lifecyclePolicy: Amazon.CloudWatchLogs.OpenSearchLifecyclePolicy? = nil
        ) {
            self.dataSource = dataSource
            self.application = application
            self.collection = collection
            self.workspace = workspace
            self.encryptionPolicy = encryptionPolicy
            self.networkPolicy = networkPolicy
            self.accessPolicy = accessPolicy
            self.lifecyclePolicy = lifecyclePolicy
        }
    }
}
