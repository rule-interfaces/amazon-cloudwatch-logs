public import JSON

extension Amazon.CloudWatchLogs {
    public static func origin(region: String = "us-east-1") -> String {
        var address = ""
        address.reserveCapacity(27 + region.utf8.count)
        address += "https://logs."
        address += region
        address += ".amazonaws.com"
        return address
    }

    public static func dualStackOrigin(region: String = "us-east-1") -> String {
        var address = ""
        address.reserveCapacity(21 + region.utf8.count)
        address += "https://logs."
        address += region
        address += ".api.aws"
        return address
    }

    public static func fipsOrigin(region: String = "us-east-1") -> String {
        var address = ""
        address.reserveCapacity(32 + region.utf8.count)
        address += "https://logs-fips."
        address += region
        address += ".amazonaws.com"
        return address
    }

    public static func fipsDualStackOrigin(region: String = "us-east-1") -> String {
        var address = ""
        address.reserveCapacity(26 + region.utf8.count)
        address += "https://logs-fips."
        address += region
        address += ".api.aws"
        return address
    }
}

extension Amazon.CloudWatchLogs {
    public static func has(_ json: JSON, _ keys: [String]) -> Bool {
        let present = Swift.Set((json.object ?? []).map(\.key))
        return keys.allSatisfy(present.contains)
    }
}

extension Amazon.CloudWatchLogs {
    public struct Alternatives<Output>: Sendable {
        let read: @Sendable (JSON) throws(JSON.Error) -> Output
        let write: @Sendable (Output) throws(JSON.Error) -> JSON

        public init(
            read: @escaping @Sendable (JSON) throws(JSON.Error) -> Output,
            write: @escaping @Sendable (Output) throws(JSON.Error) -> JSON
        ) {
            self.read = read
            self.write = write
        }
    }
}

extension Amazon.CloudWatchLogs.Alternatives: JSON.Coding {
    public typealias Input = JSON.Span.Stream
    public typealias Failure = JSON.Error

    public func parse(_ input: inout JSON.Span.Stream) throws(JSON.Error) -> Output { try read(try JSON.coder.parse(&input)) }

    public func serialize(_ output: borrowing Output, into buffer: inout Buffer) throws(JSON.Error) {
        JSON.Encode.encode(try write(copy output).value, into: &buffer)
    }
}

extension Amazon.CloudWatchLogs {
    // TRACKING: rule-codes/toolchain-issues#148. Swift 6.4.x crashes on a generic enum with an indirect case in a consumed input.
    public struct Indirect<Value: Hashable & Sendable & JSON.Coded>: Hashable, Sendable, JSON.Coded {
        private var storage: [Value]

        public init(_ value: Value) { storage = [value] }
    }
}

extension Amazon.CloudWatchLogs.Indirect {
    public var value: Value {
        get { storage[0] }
        set { storage[0] = newValue }
    }
}

extension Amazon.CloudWatchLogs.Indirect {
    public struct Codec: JSON.Coding, Hashable, Sendable {
        public init() {}
    }

    public static var coder: Codec { Codec() }
}

extension Amazon.CloudWatchLogs.Indirect.Codec {
    public typealias Input = JSON.Span.Stream
    public typealias Output = Amazon.CloudWatchLogs.Indirect<Value>
    public typealias Failure = JSON.Error

    public func parse(_ input: inout JSON.Span.Stream) throws(JSON.Error) -> Amazon.CloudWatchLogs.Indirect<Value> { .init(try Value.coder.parse(&input)) }

    public func serialize(_ output: borrowing Amazon.CloudWatchLogs.Indirect<Value>, into buffer: inout Buffer) throws(JSON.Error) {
        try Value.coder.serialize(output.value, into: &buffer)
    }
}
