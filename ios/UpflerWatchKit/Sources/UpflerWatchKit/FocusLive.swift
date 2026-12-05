import Foundation

public struct FocusLive: Codable, Equatable, Sendable {
    public enum State: String, Codable, Sendable {
        case running, paused, finished
    }

    public var state: State
    public var plannedSeconds: Int
    public var endDate: Date?
    public var remainingSeconds: Int
    public var habitName: String?

    public init(
        state: State, plannedSeconds: Int, endDate: Date?, remainingSeconds: Int, habitName: String?
    ) {
        self.state = state
        self.plannedSeconds = max(plannedSeconds, 1)
        self.endDate = endDate
        self.remainingSeconds = max(0, remainingSeconds)
        self.habitName = habitName
    }

    public init?(timer: FocusTimer, habitName: String?, at date: Date) {
        guard timer.isStarted else { return nil }
        if timer.isRunning, let end = timer.endDate {
            self.init(
                state: .running, plannedSeconds: timer.plannedSeconds, endDate: end,
                remainingSeconds: timer.remaining(at: date), habitName: habitName)
        } else {
            self.init(
                state: .paused, plannedSeconds: timer.plannedSeconds, endDate: nil,
                remainingSeconds: timer.remaining(at: date), habitName: habitName)
        }
    }

    public static func finished(plannedSeconds: Int, at end: Date, habitName: String?) -> FocusLive {
        FocusLive(
            state: .finished, plannedSeconds: plannedSeconds, endDate: end, remainingSeconds: 0,
            habitName: habitName)
    }

    public var startDate: Date? { endDate?.addingTimeInterval(-Double(plannedSeconds)) }

    public var progress: Double {
        min(1, max(0, 1 - Double(remainingSeconds) / Double(plannedSeconds)))
    }
}

public enum FocusLiveStore {
    public static func load(from url: URL) -> FocusLive? {
        guard let data = try? Data(contentsOf: url) else { return nil }
        return try? Coding.makeDecoder().decode(FocusLive.self, from: data)
    }

    public static func save(_ live: FocusLive?, to url: URL) {
        guard let live else {
            try? FileManager.default.removeItem(at: url)
            return
        }
        guard let data = try? Coding.makeEncoder().encode(live) else { return }
        try? FileManager.default.createDirectory(
            at: url.deletingLastPathComponent(), withIntermediateDirectories: true)
        try? data.write(to: url, options: .atomic)
    }
}

public enum WidgetKinds {
    public static let today = "StreakWidget"
    public static let focus = "FocusWidget"
    public static let all = [today, focus]
}

public enum WidgetLinks {
    public static let focus = URL(string: "upfler-watch://focus")!

    public static func isFocus(_ url: URL) -> Bool {
        url.scheme == focus.scheme && url.host == focus.host
    }
}

public enum WidgetFace: Equatable, Sendable {
    case habits(ComplicationEntry)
    case running(start: Date, end: Date, planned: Int, habit: String?)
    case paused(remaining: Int, planned: Int, habit: String?)
    case finished(habit: String?)

    public var isFocus: Bool {
        if case .habits = self { return false }
        return true
    }
}

public struct WidgetMoment: Equatable, Sendable {
    public var date: Date
    public var face: WidgetFace
    public var score: Float
    public var duration: TimeInterval

    public init(date: Date, face: WidgetFace, score: Float = 0, duration: TimeInterval = 0) {
        self.date = date
        self.face = face
        self.score = score
        self.duration = duration
    }
}

public enum WidgetTimeline {
    public static let doneHold: TimeInterval = 60
    public static let pausedWindow: TimeInterval = 30 * 60
    public static let runningScore: Float = 100
    public static let finishedScore: Float = 60
    public static let pausedScore: Float = 40

    public static func moments(
        focus: FocusLive?, counts: ComplicationCounts?, now: Date, calendar: Calendar = .current
    ) -> [WidgetMoment] {
        let habits = { (date: Date) in
            WidgetMoment(date: date, face: .habits(ComplicationEntry(counts: counts, now: date, calendar: calendar)))
        }
        if let live = focus, live.state == .paused {
            return [
                WidgetMoment(
                    date: now,
                    face: .paused(
                        remaining: live.remainingSeconds, planned: live.plannedSeconds,
                        habit: live.habitName),
                    score: pausedScore, duration: pausedWindow)
            ]
        }
        var result = [habits(now)]
        if let live = focus, let end = live.endDate {
            let back = end.addingTimeInterval(doneHold)
            let finished = { (date: Date) in
                WidgetMoment(
                    date: date, face: .finished(habit: live.habitName), score: finishedScore,
                    duration: back.timeIntervalSince(date))
            }
            if live.state == .running, end > now {
                result = [
                    WidgetMoment(
                        date: now,
                        face: .running(
                            start: live.startDate ?? now, end: end, planned: live.plannedSeconds,
                            habit: live.habitName),
                        score: runningScore, duration: end.timeIntervalSince(now)),
                    finished(end),
                    habits(back),
                ]
            } else if back > now {
                result = [finished(now), habits(back)]
            }
        }
        if let last = result.last?.date,
            let midnight = calendar.nextDate(
                after: max(now, last), matching: DateComponents(hour: 0, minute: 0, second: 0),
                matchingPolicy: .nextTime)
        {
            result.append(habits(midnight))
        }
        return result
    }

    public static func relevantWindow(focus: FocusLive?, now: Date) -> DateInterval? {
        guard let live = focus else { return nil }
        switch live.state {
        case .paused:
            return DateInterval(start: now, duration: pausedWindow)
        case .running, .finished:
            guard let end = live.endDate else { return nil }
            let back = end.addingTimeInterval(doneHold)
            guard back > now else { return nil }
            return DateInterval(start: min(now, live.startDate ?? now), end: back)
        }
    }

    public static func face(_ moments: [WidgetMoment], at date: Date) -> WidgetFace? {
        moments.last { $0.date <= date }?.face
    }
}

extension SharedContainer {
    public static func focusURL() -> URL {
        directory().appendingPathComponent("focus.json")
    }
}
