import Byte
import JSON

func flat(_ json: JSON, at path: String = "") -> [String] {
    if let object = json.object { return ["\(path){}"] + object.flatMap { flat($0.value, at: "\(path).\($0.key)") } }
    if let array = json.array { return ["\(path)[]"] + array.enumerated().flatMap { flat($0.element, at: "\(path)[\($0.offset)]") } }
    return ["\(path)=" + (json.value.string.map { "\"\($0)\"" } ?? "\(json.value)")]
}

func members(_ content: [Byte]?) throws -> [String] {
    let content = content ?? []
    return flat(try JSON.coder.parse(content.span)).sorted()
}
