import Amazon_CloudWatch_Logs
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import IETF_RFC_9110
import Testing

@Suite struct `Amazon.CloudWatchLogs.Failure.Refusal Tests` {}

extension `Amazon.CloudWatchLogs.Failure.Refusal Tests` {
    static func thrown(_ status: IETF.RFC.`9110`.Status, _ body: String, _ headers: [(String, String)] = []) async -> Amazon.CloudWatchLogs.Failure? {
        let logs = Amazon.CloudWatchLogs.API(sending: { _ in
            var response = HTTP.Router.Response(status: status, headers: [], content: bytes(body))
            for (name, value) in headers { response.headers.append(HTTP.Field(name: .init(unchecked: name), value: .init(unchecked: value))) }
            return response
        })
        do throws(Amazon.CloudWatchLogs.Failure) {
            _ = try await logs.describeLogGroups(.init())
            return nil
        } catch {
            return error
        }
    }

    static let missing = "The specified log group does not exist."

    @Test(arguments: ["Message", "message"])
    func `a refusal holds Amazon's code, its message and the request's id`(member: String) async {
        let body = "{\"__type\":\"ResourceNotFoundException\",\"\(member)\":\"\(Self.missing)\"}"

        #expect(
            await Self.thrown(.badRequest, body, [("x-amzn-RequestId", "c6104cbe")])
                == .refused(.badRequest, reason: .init(code: "ResourceNotFoundException", message: Self.missing, request: "c6104cbe"))
        )
    }

    @Test
    func `the code is the error's name, without its namespace or its address`() async {
        let code = Amazon.CloudWatchLogs.Failure.refused(.badRequest, reason: .init(code: "ThrottlingException"))

        #expect(await Self.thrown(.badRequest, "{\"__type\":\"com.amazonaws.logs#ThrottlingException\"}") == code)
        #expect(await Self.thrown(.badRequest, "", [("x-amzn-ErrorType", "ThrottlingException:http://internal.amazon.com/")]) == code)
    }

    @Test(arguments: ["", "<html>busy</html>", "busy"])
    func `a refusal that is not Amazon's document keeps its status alone`(body: String) async {
        #expect(await Self.thrown(.serviceUnavailable, body) == .refused(.serviceUnavailable, reason: nil))
    }

    @Test
    func `a refusal is written as it is read`() throws {
        let refused = Amazon.CloudWatchLogs.Failure.refused(.badRequest, reason: .init(code: "InvalidParameterException", message: "No.", request: "c6104cbe"))
        var response = HTTP.Router.Response(status: .ok, headers: [], content: nil)
        try Amazon.CloudWatchLogs.Failure.refusal.serialize(refused, into: &response)

        #expect(response.status == .badRequest)
        #expect(try Amazon.CloudWatchLogs.Failure.refusal.parse(&response) == refused)
    }
}
