import Amazon_CloudWatch_Logs
import HTTP
import HTTP_Router
import Testing

@Suite struct `Amazon.CloudWatchLogs.Failure Tests` {}

extension `Amazon.CloudWatchLogs.Failure Tests` {
    @Test
    func `a request with no response is unreachable`() {
        #expect(Amazon.CloudWatchLogs.Failure.unreachable(HTTP.Router.Error.mismatch) == .unreachable)
    }

    @Test
    func `a response that cannot be read is unreadable`() {
        #expect(Amazon.CloudWatchLogs.Failure.unreadable(.mismatch) == .unreadable)
    }
}
