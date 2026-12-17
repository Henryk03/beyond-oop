struct Thermostat: SmartDevice {
    let name: String
    var state: PowerState = .off

    mutating func toggle() {
        state = state.isActive
            ? .off : .on(level: 21)
    }
}

struct SmartHub {
    var devices: [any SmartDevice] = []

    mutating func add(
        _ device: any SmartDevice
    ) {
        devices.append(device)
    }
}

struct EnergyReport {
    func analyze(
        device: any SmartDevice
    ) {
        print(device.statusReport())
    }
}