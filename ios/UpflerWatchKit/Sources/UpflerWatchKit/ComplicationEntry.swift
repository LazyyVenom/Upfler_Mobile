import Foundation

public struct ComplicationEntry: Equatable, Sendable {
    public var streak: Int
    public var done: Int
    public var total: Int

    public init(streak: Int, done: Int, total: Int) {
        self.streak = streak
        self.done = done
        self.total = total
    }

    public init(
        snapshot: WatchSnapshot?, now: Date = Date(), calendar: Calendar = .current
    ) {
        guard let snapshot else {
            self.init(streak: 0, done: 0, total: 0)
            return
        }
        self.init(
            streak: snapshot.bestStreak,
            done: calendar.isDate(snapshot.updatedAt, inSameDayAs: now) ? snapshot.doneCount : 0,
            total: snapshot.habits.count)
    }

    public var progress: Double {
        total > 0 ? min(1, Double(done) / Double(total)) : 0
    }
}

public enum SharedContainer {
    public static let appGroup = "group.com.upfler.app.companion"

    public static func directory() -> URL {
        let fm = FileManager.default
        if let url = fm.containerURL(forSecurityApplicationGroupIdentifier: appGroup) {
            return url
        }
        return fm.urls(for: .applicationSupportDirectory, in: .userDomainMask)[0]
    }

    public static func snapshotURL() -> URL {
        directory().appendingPathComponent("snapshot.json")
    }
}
