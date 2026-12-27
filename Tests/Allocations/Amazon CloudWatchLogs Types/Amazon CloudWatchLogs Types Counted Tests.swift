#if (os(macOS) || os(Linux)) && !DEBUG
    import Amazon_CloudWatchLogs_Types
    import Benchmark
    import Byte
    import Coder
    import JSON
    import HTTP
    import HTTP_Router
    import HTTP_Router_Interface
    import IETF_RFC_9110
    import Testing

    extension Allocations {
        @Test
        func `Failure of a call`() {
            Self.record("Amazon.CloudWatchLogs.Failure.unreachable(_:)", expected: 0) {
                Benchmark.consume(Amazon.CloudWatchLogs.Failure.unreachable(HTTP.Router.Error.mismatch))
            }
            Self.record("Amazon.CloudWatchLogs.Failure.unreadable(_:)", expected: 0) {
                Benchmark.consume(Amazon.CloudWatchLogs.Failure.unreadable(.mismatch))
            }
        }

        @Test
        func `Refusal without a document`() {
            let refusal = Amazon.CloudWatchLogs.Failure.refusal
            let refused = Amazon.CloudWatchLogs.Failure.refused(.badRequest, reason: nil)
            Self.record("Amazon.CloudWatchLogs.Failure.Refusal.parse(_:)", expected: 0) {
                var response = HTTP.Router.Response(status: .badRequest)
                do throws(HTTP.Router.Error) { Benchmark.consume(try refusal.parse(&response)) } catch {}
            }
            Self.record("Amazon.CloudWatchLogs.Failure.Refusal.serialize(_:into:)", expected: 0) {
                var response = HTTP.Router.Response(status: .ok)
                do throws(HTTP.Router.Error) { try refusal.serialize(refused, into: &response) } catch {}
                Benchmark.consume(response)
            }
        }

        @Test
        func `Addresses of a region`() {
            Self.record("Amazon.CloudWatchLogs.origin(region:)", expected: 3) { Benchmark.consume(Amazon.CloudWatchLogs.origin()) }
            Self.record("Amazon.CloudWatchLogs.dualStackOrigin(region:)", expected: 2) { Benchmark.consume(Amazon.CloudWatchLogs.dualStackOrigin()) }
            Self.record("Amazon.CloudWatchLogs.fipsOrigin(region:)", expected: 3) { Benchmark.consume(Amazon.CloudWatchLogs.fipsOrigin()) }
            Self.record("Amazon.CloudWatchLogs.fipsDualStackOrigin(region:)", expected: 3) { Benchmark.consume(Amazon.CloudWatchLogs.fipsDualStackOrigin()) }
        }

        @Test
        func `Coders written by hand`() {
            let metadata = Amazon.CloudWatchLogs.LiveTailSessionMetadata()
            Self.record("Amazon.CloudWatchLogs.Indirect.init(_:)", expected: 1) { Benchmark.consume(Amazon.CloudWatchLogs.Indirect(metadata)) }
            let text: [Byte] = "{}".utf8.map(Byte.init(bitPattern:))
            Self.record("Amazon.CloudWatchLogs.Indirect.Codec.parse(_:)", expected: 1) { Self.parse(text, with: Amazon.CloudWatchLogs.Indirect<Amazon.CloudWatchLogs.LiveTailSessionMetadata>.coder) }
            Self.record("Amazon.CloudWatchLogs.Alternatives.parse(_:)", expected: 0) { Self.parse(text, with: Amazon.CloudWatchLogs.StartLiveTailResponseStream.coder) }
        }

        static func parse<Coder: JSON.Coding>(_ text: [Byte], with coder: Coder) where Coder.Input == JSON.Span.Stream, Coder.Failure == JSON.Error {
            do throws(JSON.Error) { Benchmark.consume(try coder.parse(text.span)) } catch {}
        }
    }
#endif
