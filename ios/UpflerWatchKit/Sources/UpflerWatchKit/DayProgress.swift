import Foundation

public struct DayProgress: Equatable, Sendable {
    public let done: Int
    public let total: Int
    public let streak: Int

    public init(done: Int, total: Int, streak: Int) {
        self.done = max(0, min(done, total))
        self.total = max(0, total)
        self.streak = max(0, streak)
    }

    public init(habits: [Habit]) {
        self.init(
            done: habits.filter(\.isDone).count, total: habits.count,
            streak: habits.map(\.streak).max() ?? 0)
    }

    public var fraction: Double { total > 0 ? Double(done) / Double(total) : 0 }
    public var remaining: Int { total - done }
    public var isEmpty: Bool { total == 0 }
    public var isAllDone: Bool { total > 0 && done == total }

    public var headline: String {
        if isEmpty { return "All clear" }
        if isAllDone { return "All done" }
        return "\(remaining) to go"
    }
}

extension Habit {
    public var isQuantity: Bool { targetValue > 1 || unitAbbreviation != nil }

    public var fraction: Double {
        if targetValue > 0 { return min(1, max(0, value / targetValue)) }
        return value > 0 ? 1 : 0
    }

    public var step: Double {
        let base = targetValue > 0 ? targetValue / 10 : 1
        if base <= 1 { return 1 }
        let magnitude = pow(10, floor(log10(base)))
        let n = base / magnitude
        let nice: Double = n < 1.5 ? 1 : (n < 3.5 ? 2 : (n < 7.5 ? 5 : 10))
        return nice * magnitude
    }

    public var crownRange: ClosedRange<Double> {
        0...max(targetValue * 2, step * 20)
    }

    public static func ordered(_ habits: [Habit]) -> [Habit] {
        habits.filter { !$0.isDone } + habits.filter(\.isDone)
    }

    public static func format(_ v: Double) -> String {
        if v == v.rounded() { return String(Int(v)) }
        return String(format: "%.1f", v)
    }

    public var progressText: String {
        let unit = unitAbbreviation.map { " \($0)" } ?? ""
        return "\(Self.format(value))/\(Self.format(targetValue))\(unit)"
    }
}

public enum TaskDue: Equatable, Sendable {
    case none, overdue, today(Date), later(Date)
}

extension TaskItem {
    public func due(now: Date = Date(), calendar: Calendar = .current) -> TaskDue {
        guard let end = endTime, !completed else { return .none }
        if end < calendar.startOfDay(for: now) { return .overdue }
        if calendar.isDate(end, inSameDayAs: now) {
            let c = calendar.dateComponents([.hour, .minute], from: end)
            if c.hour == 23 && c.minute == 59 { return .none }
            return end < now ? .overdue : .today(end)
        }
        return .later(end)
    }
}
