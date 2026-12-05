import Foundation

public struct FocusTimer: Codable, Sendable, Equatable {
    public let plannedSeconds: Int
    public private(set) var firstStart: Date?
    public private(set) var runStart: Date?
    public private(set) var accumulated: TimeInterval

    public init(plannedSeconds: Int) {
        self.plannedSeconds = max(plannedSeconds, 1)
        accumulated = 0
    }

    public var isRunning: Bool { runStart != nil }
    public var isStarted: Bool { firstStart != nil }
    public var isPaused: Bool { isStarted && runStart == nil }

    public mutating func start(at date: Date) {
        guard firstStart == nil else { return }
        firstStart = date
        runStart = date
    }

    public mutating func pause(at date: Date) {
        guard let rs = runStart else { return }
        accumulated += max(0, date.timeIntervalSince(rs))
        runStart = nil
    }

    public mutating func resume(at date: Date) {
        guard isPaused else { return }
        runStart = date
    }

    public func elapsed(at date: Date) -> TimeInterval {
        let live = runStart.map { max(0, date.timeIntervalSince($0)) } ?? 0
        return accumulated + live
    }

    public func remaining(at date: Date) -> Int {
        max(0, Int((Double(plannedSeconds) - elapsed(at: date)).rounded(.up)))
    }

    public func progress(at date: Date) -> Double {
        guard isStarted, plannedSeconds > 0 else { return 0 }
        return min(1, max(0, elapsed(at: date) / Double(plannedSeconds)))
    }

    public static func display(_ seconds: Int) -> String {
        let s = max(0, seconds)
        if s >= 3600 {
            return String(format: "%d:%02d:%02d", s / 3600, (s % 3600) / 60, s % 60)
        }
        return String(format: "%02d:%02d", s / 60, s % 60)
    }

    public func isFinished(at date: Date) -> Bool {
        isStarted && elapsed(at: date) >= Double(plannedSeconds)
    }

    public var endDate: Date? {
        guard let rs = runStart else { return nil }
        return rs.addingTimeInterval(Double(plannedSeconds) - accumulated)
    }

    public func upload(
        endedAt: Date, finished: Bool, settings: FocusSettings, sessionId: UUID
    ) -> FocusSessionUpload? {
        guard isStarted else { return nil }
        let seconds = finished ? plannedSeconds : min(Int(elapsed(at: endedAt)), plannedSeconds)
        guard seconds >= 60 else { return nil }
        let habit = settings.defaultTemplateId
        return FocusSessionUpload(
            templateId: habit, plannedSeconds: plannedSeconds,
            durationSeconds: seconds, startedAt: endedAt.addingTimeInterval(-Double(seconds)),
            endedAt: endedAt, completed: true, logToHabit: settings.autoLog && habit != nil,
            clientSessionId: sessionId)
    }
}
