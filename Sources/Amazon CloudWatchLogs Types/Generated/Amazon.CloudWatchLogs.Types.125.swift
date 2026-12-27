public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FieldsData: Hashable, Sendable, JSON.Coded {
        public var data: IETF.RFC.`4648`.Base64.Bytes?

        public init(data: IETF.RFC.`4648`.Base64.Bytes? = nil) {
            self.data = data
        }
    }
}
