protocol SpaceObject {}
struct Asteroid: SpaceObject {}
struct Starship: SpaceObject {}

func collide<A: SpaceObject,
             B: SpaceObject>(
    _ a: A, _ b: B
) { print("Generic hit") }

func collide(_ a: Asteroid,
             _ b: Starship) {
    print("Shield damage!")
}

let a = Asteroid()
let s = Starship()
collide(a, s) // Shield damage!