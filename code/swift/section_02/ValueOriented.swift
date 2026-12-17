enum Direction { 
    case north, east, south, west 
}

struct Player {
    var x: Int
    var facing: Direction
}

var p1 = Player(x: 0, facing: .north)
var p2 = p1      // Independent logical value
p2.x = 10
p2.facing = .east

let origin = p1  // Immutable ('let')
origin.x = 5     // Compile-time error