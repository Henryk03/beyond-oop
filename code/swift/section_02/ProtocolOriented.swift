protocol Movable {
    var speed: Int { get }
    func move()
}

extension Movable {
    func move() { 
        print("Moving at \(speed)")
    }
}

struct Drone: Movable {
    let speed: Int
}

let d = Drone(speed: 40)
d.move() // Uses default protocol behavior