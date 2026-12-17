protocol PriceRule {
    func apply(_ p: Double) -> Double
}
struct Discount: PriceRule {
    func apply(_ p: Double) -> Double {
        p - 10
    }
}
struct Tax: PriceRule {
    func apply(_ p: Double) -> Double {
        p * 1.22
    }
}

let rules: [PriceRule] = [Discount(), Tax()]
let total = rules.reduce(100) { 
    $1.apply($0)
}