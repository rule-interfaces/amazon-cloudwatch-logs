import Amazon_CloudWatch_Logs
import Amazon_CloudWatch_Logs_Test_Support
import Testing

@Suite struct `Amazon.CloudWatchLogs.API.Laws Tests` {}

extension `Amazon.CloudWatchLogs.API.Laws Tests` {
    @Test
    func `a user names a call type and makes the call through the public import`() async throws {
        let request = Amazon.CloudWatchLogs.API.Request.GetLogEvents(logStreamName: "stream", logGroupName: "demo")
        let call: Amazon.CloudWatchLogs.API.Call = .getLogEvents(request)
        let sent = try Amazon.CloudWatchLogs.API.router.request(for: call).content
        let logs = Amazon.CloudWatchLogs.API(sending: { (asked: HTTP.Router.Request) async throws(Never) -> HTTP.Router.Response in
            guard asked.content == sent else { return HTTP.Router.Response(status: .notFound) }
            return HTTP.Router.Response(status: .ok, headers: [], content: "{\"nextForwardToken\":\"f\"}".utf8.map(Byte.init(bitPattern:)))
        })

        #expect(try Amazon.CloudWatchLogs.API.Laws.reads(call))
        #expect(try await logs.getLogEvents(request).nextForwardToken == "f")
    }
}
