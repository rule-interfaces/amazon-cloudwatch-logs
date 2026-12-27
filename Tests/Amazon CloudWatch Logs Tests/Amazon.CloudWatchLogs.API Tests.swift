import Amazon_CloudWatch_Logs
import Amazon_CloudWatch_Logs_Test_Support
import Byte
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import IETF_RFC_9110
import Synchronization
import Testing

@Suite struct `Amazon.CloudWatchLogs.API Tests` {}

extension `Amazon.CloudWatchLogs.API Tests` {
    static func asked(_ reply: String, _ use: (Amazon.CloudWatchLogs.API) async throws -> Void) async throws -> HTTP.Router.Request {
        // SAFETY: a Mutex, not an actor: it guards one short write and one read of this request, none across an await; no atomic holds it.
        let sent = Mutex<HTTP.Router.Request?>(nil)
        let logs = Amazon.CloudWatchLogs.API(sending: { (request: HTTP.Router.Request) async throws(Never) -> HTTP.Router.Response in
            sent.withLock { $0 = request }
            return HTTP.Router.Response(status: .ok, headers: [], content: bytes(reply))
        })
        try await use(logs)
        return try #require(sent.withLock { $0 })
    }

    @Test
    func `a request is written under Amazon's member names and read back`() async throws {
        let call = Amazon.CloudWatchLogs.API.Call.putLogEvents(
            .init(logGroupName: "demo", logStreamName: "stream", logEvents: [.init(timestamp: 1_700_000_000_000, message: "hello")])
        )
        let request = try Amazon.CloudWatchLogs.API.router.request(for: call)

        #expect(request.method == .post)
        #expect(request.target.reference == "/")
        #expect(request.headers[.contentType].first?.text == "application/x-amz-json-1.1")
        #expect(request.headers[.init(unchecked: "X-Amz-Target")].first?.text == "Logs_20140328.PutLogEvents")
        #expect(
            try members(request.content) == [
                ".logEvents[0].message=\"hello\"", ".logEvents[0].timestamp=1700000000000", ".logEvents[0]{}", ".logEvents[]",
                ".logGroupName=\"demo\"", ".logStreamName=\"stream\"", "{}",
            ]
        )
        #expect(try Amazon.CloudWatchLogs.API.Laws.reads(call))
    }

    @Test
    func `a reply is read under Amazon's member names`() async throws {
        let body =
            "{\"logGroups\":[{\"logGroupName\":\"demo\",\"arn\":\"arn:aws:logs:eu-west-1:123456789012:log-group:demo\",\"storedBytes\":12,"
            + "\"retentionInDays\":7}],\"nextToken\":\"next\"}"

        _ = try await Self.asked(body) { logs in
            let found = try await logs.describeLogGroups(.init(logGroupNamePrefix: "de"))

            #expect(found.nextToken == "next")
            let group = try #require(found.logGroups?.first)
            #expect(group.logGroupName == "demo")
            #expect(group.arn == "arn:aws:logs:eu-west-1:123456789012:log-group:demo")
            #expect(group.storedBytes == 12)
            #expect(group.retentionInDays == 7)
        }
    }

    @Test
    func `a call without output is answered by its status alone`() async throws {
        let request = try await Self.asked("") { logs in try await logs.createLogGroup(.init(logGroupName: "demo")) }

        #expect(try members(request.content) == [".logGroupName=\"demo\"", "{}"])
        #expect(request.headers[.init(unchecked: "X-Amz-Target")].first?.text == "Logs_20140328.CreateLogGroup")
    }

    @Test
    func `each address of a region is the one the model's rules give`() {
        #expect(Amazon.CloudWatchLogs.origin(region: "eu-west-1") == "https://logs.eu-west-1.amazonaws.com")
        #expect(Amazon.CloudWatchLogs.dualStackOrigin(region: "eu-west-1") == "https://logs.eu-west-1.api.aws")
        #expect(Amazon.CloudWatchLogs.fipsOrigin(region: "us-east-1") == "https://logs-fips.us-east-1.amazonaws.com")
        #expect(Amazon.CloudWatchLogs.fipsDualStackOrigin(region: "us-east-1") == "https://logs-fips.us-east-1.api.aws")
    }
}
