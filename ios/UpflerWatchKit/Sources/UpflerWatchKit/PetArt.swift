import Foundation

public enum PetStage: String, Codable, Sendable, CaseIterable {
    case baby, companion, awakened

    public init(level: Int) {
        if level < 10 {
            self = .baby
        } else if level < 25 {
            self = .companion
        } else {
            self = .awakened
        }
    }
}

public enum PetTone: Sendable, Equatable {
    case dark, primary, secondary, light, accent, aura
}

public struct PetPalette: Sendable, Equatable {
    public let primary: UInt32
    public let secondary: UInt32
    public let accent: UInt32
    public let dark: UInt32
    public let light: UInt32
    public let eye: UInt32
    public let aura: UInt32

    public func argb(_ tone: PetTone) -> UInt32 {
        switch tone {
        case .dark: return dark
        case .primary: return primary
        case .secondary: return secondary
        case .light: return light
        case .accent: return accent
        case .aura: return aura
        }
    }
}

public struct PetPoint: Sendable, Equatable {
    public let x: Int
    public let y: Int
}

public struct PetSpan: Sendable, Equatable {
    public let x: Int
    public let y: Int
    public let w: Int
}

public struct PetEye: Sendable, Equatable {
    public let x: Int
    public let y: Int
    public let argb: UInt32
}

public struct PetRun: Sendable, Equatable {
    public enum Fill: Sendable, Equatable {
        case tone(PetTone)
        case ink(UInt32)
    }

    public let x: Int
    public let y: Int
    public let w: Int
    public let fill: Fill
}

public struct PetSprite: Sendable {
    public let runs: [PetRun]
    public let eyes: [PetEye]
    public let legY: Int
    public let mouth: PetPoint
    public let crown: PetPoint
    public let shadow: PetSpan

    static let toneKeys: [Character: PetTone] = [
        "o": .dark, "p": .primary, "s": .secondary, "a": .accent, "l": .light, "u": .aura,
    ]

    init(
        rows: [String], inks: [Character: UInt32], eyes: [PetEye], legY: Int, mouth: PetPoint,
        crown: PetPoint, shadow: PetSpan
    ) {
        var runs: [PetRun] = []
        for (y, row) in rows.enumerated() {
            let chars = Array(row)
            var x = 0
            while x < chars.count {
                let key = chars[x]
                var end = x + 1
                while end < chars.count && chars[end] == key { end += 1 }
                if key != "." {
                    if let tone = Self.toneKeys[key] {
                        runs.append(PetRun(x: x, y: y, w: end - x, fill: .tone(tone)))
                    } else if let ink = inks[key] {
                        runs.append(PetRun(x: x, y: y, w: end - x, fill: .ink(ink)))
                    }
                }
                x = end
            }
        }
        self.runs = runs
        self.eyes = eyes
        self.legY = legY
        self.mouth = mouth
        self.crown = crown
        self.shadow = shadow
    }
}

public enum PetArt {
    public static var species: [String] { Array(sprites.keys).sorted() }

    public static func palette(_ species: String) -> PetPalette {
        palettes[species] ?? palettes[fallbackSpecies]!
    }

    public static func sprite(_ species: String, stage: PetStage) -> PetSprite {
        (sprites[species] ?? sprites[fallbackSpecies]!)[stage]!
    }
}
