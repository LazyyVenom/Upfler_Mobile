import Foundation

public struct PetSummary: Codable, Equatable, Sendable {
    public var speciesId: String
    public var nickname: String
    public var level: Int
    public var vitality: Int
    public var wisdomPoints: Int
    public var isPrimary: Bool
    public var lastInteractedAt: Date?
    public var unlockedAt: Date?

    public init(
        speciesId: String, nickname: String, level: Int = 1, vitality: Int = 100,
        wisdomPoints: Int = 0, isPrimary: Bool = true, lastInteractedAt: Date? = nil,
        unlockedAt: Date? = nil
    ) {
        self.speciesId = speciesId
        self.nickname = nickname
        self.level = level
        self.vitality = vitality
        self.wisdomPoints = wisdomPoints
        self.isPrimary = isPrimary
        self.lastInteractedAt = lastInteractedAt
        self.unlockedAt = unlockedAt
    }

    private enum CodingKeys: String, CodingKey {
        case speciesId, nickname, level, vitality, wisdomPoints, isPrimary, lastInteractedAt,
            unlockedAt
    }

    public init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        speciesId = try c.decode(String.self, forKey: .speciesId)
        nickname = try c.decodeIfPresent(String.self, forKey: .nickname) ?? ""
        level = try c.decodeIfPresent(Int.self, forKey: .level) ?? 1
        vitality = try c.decodeIfPresent(Int.self, forKey: .vitality) ?? 100
        wisdomPoints = try c.decodeIfPresent(Int.self, forKey: .wisdomPoints) ?? 0
        isPrimary = try c.decodeIfPresent(Bool.self, forKey: .isPrimary) ?? false
        lastInteractedAt = try? c.decodeIfPresent(Date.self, forKey: .lastInteractedAt)
        unlockedAt = try? c.decodeIfPresent(Date.self, forKey: .unlockedAt)
    }

    public var stage: PetStage { PetStage(level: level) }

    public var displayName: String {
        let trimmed = nickname.trimmingCharacters(in: .whitespacesAndNewlines)
        return trimmed.isEmpty ? "Your pet" : trimmed
    }

    public static func primary(in pets: [PetSummary]) -> PetSummary? {
        pets.first(where: \.isPrimary) ?? pets.first
    }

    public func baseMood(now: Date) -> PetBaseMood {
        if let last = lastInteractedAt ?? unlockedAt, now.timeIntervalSince(last) > 18 * 3600 {
            return .sleepy
        }
        if vitality < 30 { return .hungry }
        if vitality >= 80 && wisdomPoints > 0 { return .ecstatic }
        return .content
    }
}

public enum PetBaseMood: Sendable, Equatable {
    case sleepy, hungry, content, ecstatic
}

public enum PetReaction: Sendable, Equatable {
    case celebrating, happy, content, hungry, sleepy

    public init(progress: DayProgress, pet: PetSummary?, now: Date = Date()) {
        if progress.isAllDone {
            self = .celebrating
            return
        }
        if progress.isEmpty || progress.fraction >= 0.5 {
            self = .happy
            return
        }
        switch pet?.baseMood(now: now) ?? .content {
        case .sleepy: self = .sleepy
        case .hungry: self = .hungry
        case .ecstatic: self = .happy
        case .content: self = .content
        }
    }

    public func caption(for name: String, progress: DayProgress) -> String {
        switch self {
        case .celebrating: return "\(name) is over the moon"
        case .happy: return progress.isEmpty ? "\(name) is chilling" : "\(name) is cheering you on"
        case .content: return "\(name) is ready to go"
        case .hungry: return "\(name) is hungry for a win"
        case .sleepy: return "Log a habit to wake \(name)"
        }
    }
}
