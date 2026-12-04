import Foundation

public struct WatchSnapshot: Codable, Sendable, Equatable {
    public var habits: [Habit]
    public var tasks: [TaskItem]
    public var pet: PetSummary?
    public var updatedAt: Date

    public init(
        habits: [Habit], tasks: [TaskItem], pet: PetSummary? = nil, updatedAt: Date
    ) {
        self.habits = habits
        self.tasks = tasks
        self.pet = pet
        self.updatedAt = updatedAt
    }

    public var bestStreak: Int { habits.map(\.streak).max() ?? 0 }

    public var doneCount: Int { habits.filter(\.isDone).count }

    private enum CodingKeys: String, CodingKey { case habits, tasks, pet, updatedAt }
}

public enum SnapshotStore {
    public static func load(from url: URL) -> WatchSnapshot? {
        guard let data = try? Data(contentsOf: url) else { return nil }
        return try? Coding.makeDecoder().decode(WatchSnapshot.self, from: data)
    }

    public static func save(_ snapshot: WatchSnapshot, to url: URL) {
        guard let data = try? Coding.makeEncoder().encode(snapshot) else { return }
        try? FileManager.default.createDirectory(
            at: url.deletingLastPathComponent(), withIntermediateDirectories: true)
        try? data.write(to: url, options: .atomic)
    }
}
