struct Date {
    var year: Int
    var month: Int
    var day: Int
}

struct Event {
    let start: Date // Immutable
}

var d = Date(year: 2026,
             month: 12, day: 12)
let meeting = Event(start: d)

d.year = 2030
// meeting.start.year is STILL 2026!