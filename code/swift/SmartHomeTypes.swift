enum PowerState {
    case on(level: Int)
    case standby(reason: String)
    case off

    var isActive: Bool {
        if case .on = self {
            return true
        }
        return false
    }
}

protocol Switchable {
    mutating func toggle()
}

protocol Device {
    var name: String { get }
    var state: PowerState { get set }
}
extension Device {
    func statusReport() -> String {
        "\(name): \(state.isActive)"
    }
}

protocol SmartDevice:
    Device, Switchable {}