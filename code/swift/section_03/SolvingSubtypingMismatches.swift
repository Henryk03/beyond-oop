protocol Readable {
    func read() -> String }

protocol Writable {
    mutating func write(_ s: String) }

struct ReadOnly: Readable {
    func read() -> String { "data" } }
    
struct TextFile: Readable, Writable {
    var text = ""
    func read() -> String { text }
    mutating func write(_ s: String) {
        text += s }
}
func save<T: Writable>(_ f: inout T) {
    f.write("OK")
}