import SwiftUI

public enum PetPose: Sendable, Hashable {
    case idle, smile, hop, sleeping

    public init(_ reaction: PetReaction) {
        switch reaction {
        case .celebrating: self = .hop
        case .happy: self = .smile
        case .content, .hungry: self = .idle
        case .sleepy: self = .sleeping
        }
    }

    public var frameCount: Int { self == .hop ? 4 : 2 }

    public var frameDuration: TimeInterval {
        switch self {
        case .idle, .smile: return 0.56
        case .hop: return 0.14
        case .sleeping: return 0.9
        }
    }
}

extension Color {
    init(argb: UInt32) {
        self.init(
            .sRGB,
            red: Double((argb >> 16) & 0xFF) / 255,
            green: Double((argb >> 8) & 0xFF) / 255,
            blue: Double(argb & 0xFF) / 255,
            opacity: Double((argb >> 24) & 0xFF) / 255)
    }
}

public struct PixelPetView: View {
    let species: String
    let stage: PetStage
    let pose: PetPose
    let animate: Bool

    public init(species: String, stage: PetStage, pose: PetPose, animate: Bool = true) {
        self.species = species
        self.stage = stage
        self.pose = pose
        self.animate = animate
    }

    public init(pet: PetSummary?, reaction: PetReaction, animate: Bool = true) {
        self.init(
            species: pet?.speciesId ?? PetArt.fallbackSpecies, stage: pet?.stage ?? .baby,
            pose: PetPose(reaction), animate: animate)
    }

    public var body: some View {
        TimelineView(.animation(minimumInterval: pose.frameDuration, paused: !animate)) { context in
            let frame =
                animate
                ? Int(context.date.timeIntervalSinceReferenceDate / pose.frameDuration)
                    % pose.frameCount : 0
            Canvas(rendersAsynchronously: false) { ctx, size in
                PetPainter(
                    sprite: PetArt.sprite(species, stage: stage), palette: PetArt.palette(species),
                    pose: pose, step: frame
                ).paint(&ctx, size: size)
            }
        }
        .aspectRatio(1, contentMode: .fit)
        .accessibilityHidden(true)
    }
}

struct PetPainter {
    let sprite: PetSprite
    let palette: PetPalette
    let pose: PetPose
    let step: Int

    private static let heart = ["rr.rr", "rwrrr", "rrrrd", ".rrd.", "..d.."]
    private static let smallHeart = ["r.r", "rrd", ".d."]
    private static let bigZ = ["#####", "...#.", "..#..", ".#...", "#####"]
    private static let smallZ = ["####", "..#.", ".#..", "####"]
    private static let hops = [0, -2, -3, -2]
    private static let heartColors: [Character: UInt32] = [
        "r": 0xFFF43F5E, "w": 0xFFFFE4E6, "d": 0xFFBE123C,
    ]

    func paint(_ ctx: inout GraphicsContext, size: CGSize) {
        ctx.scaleBy(x: size.width / 32, y: size.height / 32)
        let hop = pose == .hop ? Self.hops[step % 4] : 0
        let breathe: Int
        switch pose {
        case .idle, .smile, .sleeping: breathe = step % 2
        case .hop: breathe = step == 0 ? 1 : 0
        }
        let inset = abs(hop) / 2 + 1
        fill(
            &ctx, sprite.shadow.x + inset, sprite.shadow.y, sprite.shadow.w - inset * 2, 1,
            0xFF000000, opacity: 0.16)
        var body = ctx
        body.translateBy(x: 0, y: CGFloat(hop))
        if breathe == 0 {
            drawParts(&body)
        } else {
            var legs = body
            legs.clip(to: Path(CGRect(x: -4, y: sprite.legY, width: 40, height: 40)))
            drawParts(&legs)
            var top = body
            top.translateBy(x: 0, y: CGFloat(breathe))
            top.clip(to: Path(CGRect(x: -4, y: -8, width: 40, height: sprite.legY + 8)))
            drawParts(&top)
        }
        switch pose {
        case .hop:
            glyph(&ctx, Self.heart, sprite.crown.x + 1, sprite.crown.y - 1 - step % 4, Self.heartColors)
            if step % 4 >= 2 {
                glyph(
                    &ctx, Self.smallHeart, sprite.crown.x - 4, sprite.crown.y + 3 - step % 4,
                    Self.heartColors)
            }
        case .sleeping:
            let s = step % 2
            glyph(&ctx, Self.smallZ, sprite.crown.x + s, sprite.crown.y - s, ["#": 0xFF93C5FD])
            glyph(&ctx, Self.bigZ, sprite.crown.x + 3 + s, sprite.crown.y - 6 - s, ["#": 0xFF60A5FA])
        case .idle, .smile:
            break
        }
    }

    private func drawParts(_ ctx: inout GraphicsContext) {
        for run in sprite.runs {
            let argb: UInt32
            switch run.fill {
            case .tone(let tone): argb = palette.argb(tone)
            case .ink(let ink): argb = ink
            }
            fill(&ctx, run.x, run.y, run.w, 1, argb)
        }
        let blush = pose == .hop || pose == .smile
        for eye in sprite.eyes {
            let x = eye.x
            let y = eye.y
            switch pose {
            case .sleeping:
                fill(&ctx, x, y + 2, 3, 1, palette.dark)
                fill(&ctx, x - 1, y + 1, 1, 1, palette.dark)
            case .smile, .hop:
                fill(&ctx, x, y, 3, 1, palette.dark)
                fill(&ctx, x - 1, y + 1, 1, 1, palette.dark)
                fill(&ctx, x + 3, y + 1, 1, 1, palette.dark)
            case .idle:
                fill(&ctx, x, y, 3, 3, palette.dark)
                fill(&ctx, x + 1, y, 2, 2, eye.argb)
                fill(&ctx, x + 1, y, 1, 1, 0xFFFFFFFF)
            }
            if blush {
                fill(&ctx, x - 1, y + 3, 2, 1, 0xFFF43F5E, opacity: 0.7)
            }
        }
    }

    private func glyph(
        _ ctx: inout GraphicsContext, _ rows: [String], _ x: Int, _ y: Int,
        _ colors: [Character: UInt32]
    ) {
        let width = rows[0].count
        let left = min(max(x, 0), 32 - width)
        let top = min(max(y, 0), 32 - rows.count)
        for (r, row) in rows.enumerated() {
            for (c, ch) in row.enumerated() {
                if let argb = colors[ch] { fill(&ctx, left + c, top + r, 1, 1, argb) }
            }
        }
    }

    private func fill(
        _ ctx: inout GraphicsContext, _ x: Int, _ y: Int, _ w: Int, _ h: Int, _ argb: UInt32,
        opacity: Double = 1
    ) {
        guard w > 0, h > 0 else { return }
        let bleed = opacity < 1 ? 0 : 0.04
        let rect = CGRect(
            x: CGFloat(x) - bleed, y: CGFloat(y) - bleed, width: CGFloat(w) + bleed * 2,
            height: CGFloat(h) + bleed * 2)
        ctx.fill(Path(rect), with: .color(Color(argb: argb).opacity(opacity)))
    }
}
