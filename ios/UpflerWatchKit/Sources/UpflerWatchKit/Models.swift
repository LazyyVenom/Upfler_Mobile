import Foundation

public struct Habit: Codable, Identifiable, Sendable, Equatable {
    public var templateId: UUID
    public var name: String
    public var value: Double
    public var targetValue: Double
    public var streak: Int
    public var unitAbbreviation: String?
    public var unitName: String?

    public var id: UUID { templateId }

    public var isDone: Bool {
        targetValue > 0 ? value >= targetValue : value > 0
    }

    public init(
        templateId: UUID, name: String, value: Double, targetValue: Double, streak: Int,
        unitAbbreviation: String? = nil, unitName: String? = nil
    ) {
        self.templateId = templateId
        self.name = name
        self.value = value
        self.targetValue = targetValue
        self.streak = streak
        self.unitAbbreviation = unitAbbreviation
        self.unitName = unitName
    }

    private enum CodingKeys: String, CodingKey {
        case templateId, name, value, targetValue, streak, unitAbbreviation, unitName
    }

    public init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        templateId = try c.decode(UUID.self, forKey: .templateId)
        name = try c.decode(String.self, forKey: .name)
        value = try c.decodeIfPresent(Double.self, forKey: .value) ?? 0
        targetValue = try c.decodeIfPresent(Double.self, forKey: .targetValue) ?? 0
        streak = try c.decodeIfPresent(Int.self, forKey: .streak) ?? 0
        unitAbbreviation = try c.decodeIfPresent(String.self, forKey: .unitAbbreviation)
        unitName = try c.decodeIfPresent(String.self, forKey: .unitName)
    }

    private static let timeUnits: Set<String> = [
        "min", "mins", "minute", "minutes", "h", "hr", "hrs", "hour", "hours", "s", "sec", "secs",
        "second", "seconds", "pomo", "pomodoro", "pomodoros", "session", "sessions", "block",
        "blocks",
    ]

    public var isTimeBased: Bool {
        [unitName, unitAbbreviation].contains { label in
            guard let label else { return false }
            return Self.timeUnits.contains(label.trimmingCharacters(in: .whitespaces).lowercased())
        }
    }
}

public struct TaskItem: Codable, Identifiable, Sendable, Equatable {
    public var id: UUID
    public var title: String
    public var completed: Bool
    public var endTime: Date?

    public init(id: UUID, title: String, completed: Bool, endTime: Date? = nil) {
        self.id = id
        self.title = title
        self.completed = completed
        self.endTime = endTime
    }
}

public struct FocusSettings: Codable, Sendable, Equatable {
    public var focusMinutes: Int
    public var autoLog: Bool
    public var defaultTemplateId: UUID?

    public init(focusMinutes: Int, autoLog: Bool, defaultTemplateId: UUID? = nil) {
        self.focusMinutes = focusMinutes
        self.autoLog = autoLog
        self.defaultTemplateId = defaultTemplateId
    }
}

public struct FocusSessionUpload: Codable, Sendable, Equatable {
    public var kind: String
    public var mode: String
    public var templateId: UUID?
    public var plannedSeconds: Int
    public var durationSeconds: Int
    public var startedAt: Date
    public var endedAt: Date
    public var completed: Bool
    public var logToHabit: Bool
    public var clientSessionId: UUID

    public init(
        kind: String = "TIMER", mode: String = "FOCUS", templateId: UUID?, plannedSeconds: Int,
        durationSeconds: Int, startedAt: Date, endedAt: Date, completed: Bool, logToHabit: Bool,
        clientSessionId: UUID = UUID()
    ) {
        self.kind = kind
        self.mode = mode
        self.templateId = templateId
        self.plannedSeconds = plannedSeconds
        self.durationSeconds = durationSeconds
        self.startedAt = startedAt
        self.endedAt = endedAt
        self.completed = completed
        self.logToHabit = logToHabit
        self.clientSessionId = clientSessionId
    }

    public var detached: FocusSessionUpload {
        var copy = self
        copy.templateId = nil
        copy.logToHabit = false
        return copy
    }
}

public enum Coding {
    public static func parseDate(_ string: String) -> Date? {
        var s = string.trimmingCharacters(in: .whitespaces)
        guard let t = s.firstIndex(where: { $0 == "T" || $0 == " " }) else { return nil }
        let tail = s[s.index(after: t)...]
        let hasOffset =
            tail.hasSuffix("Z") || tail.hasSuffix("z") || tail.contains("+") || tail.contains("-")
        if !hasOffset { s += "Z" }
        let f = ISO8601DateFormatter()
        f.formatOptions = [.withInternetDateTime, .withFractionalSeconds]
        if let d = f.date(from: s) { return d }
        f.formatOptions = [.withInternetDateTime]
        return f.date(from: s)
    }

    public static func formatDate(_ date: Date) -> String {
        let f = ISO8601DateFormatter()
        f.formatOptions = [.withInternetDateTime]
        f.timeZone = .current
        return f.string(from: date)
    }

    public static func makeDecoder() -> JSONDecoder {
        let d = JSONDecoder()
        d.keyDecodingStrategy = .convertFromSnakeCase
        d.dateDecodingStrategy = .custom { decoder in
            let c = try decoder.singleValueContainer()
            let s = try c.decode(String.self)
            guard let date = parseDate(s) else {
                throw DecodingError.dataCorruptedError(
                    in: c, debugDescription: "Invalid date \(s)")
            }
            return date
        }
        return d
    }

    public static func makeEncoder() -> JSONEncoder {
        let e = JSONEncoder()
        e.keyEncodingStrategy = .convertToSnakeCase
        e.dateEncodingStrategy = .custom { date, encoder in
            var c = encoder.singleValueContainer()
            try c.encode(formatDate(date))
        }
        return e
    }
}
