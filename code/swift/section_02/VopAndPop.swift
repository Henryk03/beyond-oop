protocol Trackable { func log() }
enum Kind { case login, error(Int) }

struct Event: Trackable {
    let user: String
    let kind: Kind
    func log() {
        switch kind {
            case .login:
                print("\(user) logged in")
            case .error(let code):
                print("\(user) err \(code)") 
        }
    } 
}

func send<T: Trackable>(_ e: [T]) {
    e.forEach { $0.log() } }