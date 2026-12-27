#if HTTPClient
    import Amazon_CloudWatch_Logs
    import Amazon_CloudWatch_Logs_HTTP_Client
    import Amazon_Event_Stream
    import Amazon_Signature
    import Byte
    import HTTP
    import HTTP_Client
    import HTTP_Client_Interface
    import HTTP_Router
    import HTTP_Router_Interface
    import IETF_RFC_9110
    import Synchronization
    import Testing

    @Suite struct `Amazon.CloudWatchLogs Tests` {}

    extension `Amazon.CloudWatchLogs Tests` {
        static var credential: Amazon.Signature.Credential {
            .init(id: "AKIDEXAMPLE", secret: "wJalrXUtnFEMI/K7MDENG+bPxRfiCYEXAMPLEKEY", token: "session")
        }

        static func logs(over network: HTTP.Client) -> Amazon.CloudWatchLogs.API {
            .init(over: Amazon.CloudWatchLogs.client(credential: credential, region: "eu-west-1", now: { 1_440_938_160 }, over: network))
        }

        static func message(_ type: String, _ name: String, _ payload: String) throws -> [Byte] {
            let kind = type == "exception" ? ":exception-type" : ":event-type"
            return try Amazon.EventStream.Message(
                headers: [.init(":message-type", .text(type)), .init(kind, .text(name)), .init(":content-type", .text("application/json"))],
                payload: bytes(payload)
            ).bytes()
        }

        static func streaming(_ chunks: [[Byte]], record: @escaping @Sendable (HTTP.Router.Request) -> Void) -> HTTP.Client {
            HTTP.Client(
                streaming: .answered { request in
                    record(request)
                    return IETF.RFC.`9110`.Message.Response<HTTP.Client.Body>(
                        status: .ok,
                        headers: [HTTP.Field(name: .contentType, value: .init(unchecked: "application/vnd.amazon.eventstream"))],
                        content: HTTP.Client.Body(chunks: chunks)
                    )
                }
            )
        }

        @Test
        func `a call goes to its region's address, signed for that region and for CloudWatch Logs`() async throws {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            let asked = Mutex<[HTTP.Router.Request]>([])
            let network = HTTP.Client.answered { request in
                asked.withLock { $0.append(request) }
                return HTTP.Router.Response(status: .ok, headers: [], content: bytes("{\"logGroups\":[]}"))
            }

            _ = try await Self.logs(over: network).describeLogGroups(.init(logGroupNamePrefix: "demo"))
            let request = try #require(asked.withLock { $0.first })

            #expect(request.method == .post)
            #expect(request.target.reference == "https://logs.eu-west-1.amazonaws.com/")
            #expect(request.headers[.contentType].first?.text == "application/x-amz-json-1.1")
            #expect(request.headers[.init(unchecked: "x-amz-target")].first?.text == "Logs_20140328.DescribeLogGroups")
            #expect(request.headers[.init(unchecked: "x-amz-date")].first?.text == "20150830T123600Z")
            #expect(request.headers[.init(unchecked: "x-amz-security-token")].first?.text == "session")
            let authorization = try #require(request.headers[.authorization].first?.text)
            #expect(authorization.hasPrefix("AWS4-HMAC-SHA256 Credential=AKIDEXAMPLE/20150830/eu-west-1/logs/aws4_request, "))
            #expect(text(request.content) == "{\"logGroupNamePrefix\":\"demo\"}")
        }

        @Test
        func `a live tail goes to the stream host and gives each event as it arrives`() async throws {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            let asked = Mutex<[HTTP.Router.Request]>([])
            let chunks = [
                try Self.message("event", "initial-response", "{}"),
                try Self.message("event", "sessionStart", "{\"sessionId\":\"one\"}"),
                try Self.message("event", "sessionUpdate", "{\"sessionResults\":[{\"message\":\"hello\"}]}"),
            ]
            let logs = Self.logs(over: Self.streaming(chunks) { request in asked.withLock { $0.append(request) } })

            var events: [Amazon.CloudWatchLogs.StartLiveTailResponseStream] = []
            for try await event in try await logs.startLiveTail(.init(logGroupIdentifiers: ["demo"])) { events.append(event) }

            #expect(events == [.sessionStart(.init(sessionId: "one")), .sessionUpdate(.init(sessionResults: [.init(message: "hello")]))])
            let request = try #require(asked.withLock { $0.first })
            #expect(request.target.reference == "https://stream-logs.eu-west-1.amazonaws.com/")
            #expect(request.headers[.init(unchecked: "x-amz-target")].first?.text == "Logs_20140328.StartLiveTail")
            let authorization = try #require(request.headers[.authorization].first?.text)
            #expect(authorization.hasPrefix("AWS4-HMAC-SHA256 Credential=AKIDEXAMPLE/20150830/eu-west-1/logs/aws4_request, "))
        }

        @Test
        func `an exception within a live tail is thrown after the events before it`() async throws {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            let asked = Mutex<[HTTP.Router.Request]>([])
            let chunks = [
                try Self.message("event", "sessionStart", "{\"sessionId\":\"one\"}"),
                try Self.message("exception", "SessionTimeoutException", "{\"message\":\"Too long.\"}"),
            ]
            let logs = Self.logs(over: Self.streaming(chunks) { request in asked.withLock { $0.append(request) } })

            var count = 0
            var thrown: Amazon.CloudWatchLogs.Failure?
            do throws(Amazon.CloudWatchLogs.Failure) {
                for try await _ in try await logs.startLiveTail(.init(logGroupIdentifiers: ["demo"])) { count += 1 }
            } catch {
                thrown = error
            }

            #expect(count == 1)
            guard case .refused(_, let reason) = thrown else {
                Issue.record("no refusal")
                return
            }
            #expect(reason?.code == "SessionTimeoutException")
            #expect(reason?.message == "Too long.")
        }

        @Test
        func `a large log object is streamed from the stream host`() async throws {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            let asked = Mutex<[HTTP.Router.Request]>([])
            let logs = Self.logs(over: Self.streaming([try Self.message("event", "fields", "{\"data\":\"Zm8=\"}")]) { request in asked.withLock { $0.append(request) } })

            var events: [Amazon.CloudWatchLogs.GetLogObjectResponseStream] = []
            for try await event in try await logs.getLogObject(.init(logObjectPointer: "pointer")) { events.append(event) }

            #expect(events == [.fields(.init(data: .init(bytes: bytes("fo"))))])
            #expect(asked.withLock { $0.first }?.target.reference == "https://stream-logs.eu-west-1.amazonaws.com/")
        }
    }
#endif
