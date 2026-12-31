#if (os(macOS) || os(Linux)) && !DEBUG
    import Amazon_CloudWatchLogs_Types
    import Benchmark
    import Byte
    import JSON
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            do {
                let bytes = [Byte](utf8: "1")
                let coder = Amazon.CloudWatchLogs.Alternatives<Swift.Int64>(read: { _ in 1 }, write: { _ in JSON.null })
                Self.record("Amazon.CloudWatchLogs.Alternatives.parse(_:)", expected: 0) {
                    let span = bytes.span
                    var events = JSON.Span.Stream(span)
                    do { Benchmark.consume(try coder.parse(&events)) } catch {}
                }
            }
            do {
                let coder = Amazon.CloudWatchLogs.Alternatives<Swift.Int64>(read: { _ in 1 }, write: { _ in JSON.null })
                let value = Swift.Int64(1)
                var buffer = Amazon.CloudWatchLogs.Alternatives<Swift.Int64>.Buffer()
                buffer.reserveCapacity(64)
                Self.record("Amazon.CloudWatchLogs.Alternatives.serialize(_:into:)", expected: 0) { do { Benchmark.consume(try coder.serialize(value, into: &buffer)) } catch {} }
            }
            Self.record("Amazon.CloudWatchLogs.Indirect.init(_:)", expected: 1) { Benchmark.consume(Amazon.CloudWatchLogs.Indirect<Swift.Int64>(1)) }
            do {
                let bytes = [Byte](utf8: "1")
                Self.record("Amazon.CloudWatchLogs.Indirect.Codec.parse(_:)", expected: 1) {
                    let span = bytes.span
                    var events = JSON.Span.Stream(span)
                    do { Benchmark.consume(try Amazon.CloudWatchLogs.Indirect<Swift.Int64>.coder.parse(&events)) } catch {}
                }
            }
            do {
                let coder = Amazon.CloudWatchLogs.Indirect<Swift.Int64>.coder
                let value = Amazon.CloudWatchLogs.Indirect<Swift.Int64>(1)
                var buffer = Amazon.CloudWatchLogs.Indirect<Swift.Int64>.Codec.Buffer()
                buffer.reserveCapacity(64)
                Self.record("Amazon.CloudWatchLogs.Indirect.Codec.serialize(_:into:)", expected: 0) { do { Benchmark.consume(try coder.serialize(value, into: &buffer)) } catch {} }
            }
        }
    }
#endif
