enum Status { case pending, paid } // Enum

protocol Printable {               // Abstract Class
    func summary() -> String
}
extension Printable {
    func printReceipt() { print(summary()) }
}

struct Item {                      // Value Class
    let name: String
    var price: Double
}

struct Order: Printable {          // Composition + Realization
    let id: String
    var status: Status
    var items: [Item]              // Owned value collection
    func summary() -> String { "Order \(id): \(status)" }
}