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
        counts: ComplicationCounts?, now: Date = Date(), calendar: Calendar = .current
    ) {
        guard let counts else {
            self.init(streak: 0, done: 0, total: 0)
            return
        }
        self.init(
            streak: counts.streak,
            done: calendar.isDate(counts.updatedAt, inSameDayAs: now) ? counts.done : 0,
            total: counts.total)
    }

    public var progress: Double {
        total > 0 ? min(1, Double(done) / Double(total)) : 0
    }

    public var isAllDone: Bool { total > 0 && done >= total }

    public var countText: String { total > 0 ? "\(min(done, total))/\(total)" : "—" }

    public var inlineText: String {
        if total == 0 { return streak > 0 ? "\(streak)-day streak" : "Upfler" }
        if isAllDone { return "All done · \(streak)d" }
        return "\(countText) · \(streak)d"
    }

    public var detailText: String {
        if total == 0 { return "Nothing due today" }
        if isAllDone { return "All habits done" }
        return "\(total - done) habit\(total - done == 1 ? "" : "s") to go"
    }

    public var accessibilityText: String {
        if total == 0 { return "Streak \(streak) days, nothing due today" }
        return "Streak \(streak) days, \(min(done, total)) of \(total) habits done"
    }
}

public struct ComplicationCounts: Codable, Equatable, Sendable {
    public var streak: Int
    public var done: Int
    public var total: Int
    public var updatedAt: Date

    public init(streak: Int, done: Int, total: Int, updatedAt: Date) {
        self.streak = streak
        self.done = done
        self.total = total
        self.updatedAt = updatedAt
    }

    public init(snapshot: WatchSnapshot) {
        self.init(
            streak: snapshot.bestStreak, done: snapshot.doneCount, total: snapshot.habits.count,
            updatedAt: snapshot.updatedAt)
    }
}

public enum ComplicationStore {
    public static func load(from url: URL) -> ComplicationCounts? {
        guard let data = try? Data(contentsOf: url) else { return nil }
        return try? Coding.makeDecoder().decode(ComplicationCounts.self, from: data)
    }

    public static func save(_ counts: ComplicationCounts, to url: URL) {
        guard let data = try? Coding.makeEncoder().encode(counts) else { return }
        try? FileManager.default.createDirectory(
            at: url.deletingLastPathComponent(), withIntermediateDirectories: true)
        try? data.write(to: url, options: .atomic)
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

    public static func complicationURL() -> URL {
        directory().appendingPathComponent("complication.json")
    }

    public static func privateDirectory() -> URL {
        FileManager.default.urls(for: .applicationSupportDirectory, in: .userDomainMask)[0]
    }
}
