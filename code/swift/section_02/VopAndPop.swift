protocol Drawable { func draw() }
protocol Resizable { mutating func scale() }

struct Circle: Drawable, Resizable {
    var r: Double
    func draw() { print("Circle") }
    mutating func scale() { r *= 2 }
}

struct Text: Drawable {
    let label: String
    func draw() { print(label) }
}

func renderAll<T: Drawable>(_ list: [T]) {
    list.forEach { $0.draw() }
}