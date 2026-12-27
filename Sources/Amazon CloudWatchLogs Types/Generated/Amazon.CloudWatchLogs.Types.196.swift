import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenSearchWorkspace: Hashable, Sendable, JSON.Coded {
        @Named("workspaceId")
        public var workspaceId: String?
        public var status: Amazon.CloudWatchLogs.OpenSearchResourceStatus?

        public init(workspaceId: String? = nil, status: Amazon.CloudWatchLogs.OpenSearchResourceStatus? = nil) {
            self.workspaceId = workspaceId
            self.status = status
        }
    }
}
