class SpaceObject {}
class Starship extends SpaceObject {}

class Asteroid extends SpaceObject {
    void collide(SpaceObject o) { 
        /* generic hit */ 
    }
    void collide(Starship s) {
        /* shield damage */ 
    }
}

Asteroid a = new Asteroid();
SpaceObject s = new Starship();

a.collide(s);   // Calls collide(SpaceObject)