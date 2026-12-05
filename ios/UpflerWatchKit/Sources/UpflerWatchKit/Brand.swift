import SwiftUI

extension Color {
    public static let upflerDanger = Color(red: 0xF8 / 255, green: 0x71 / 255, blue: 0x71 / 255)
    public static let upflerWarning = Color(red: 0xFA / 255, green: 0xCC / 255, blue: 0x15 / 255)
    public static let upflerFlame = Color(red: 0xFB / 255, green: 0x92 / 255, blue: 0x3C / 255)
    public static let upflerTrack = Color(red: 0x23 / 255, green: 0x23 / 255, blue: 0x28 / 255)
    public static let upflerSurface = Color(red: 0x14 / 255, green: 0x14 / 255, blue: 0x17 / 255)
    public static let upflerInk = Color(red: 0xF4 / 255, green: 0xF4 / 255, blue: 0xF5 / 255)
    public static let upflerMuted = Color(red: 0xA1 / 255, green: 0xA1 / 255, blue: 0xAA / 255)
    public static let upflerOnInk = Color(red: 0x18 / 255, green: 0x18 / 255, blue: 0x1B / 255)
}

public struct ProgressLine: View {
    let progress: Double
    let height: CGFloat
    let tint: Color

    public init(progress: Double, height: CGFloat = 4, tint: Color = .upflerInk) {
        self.progress = progress
        self.height = height
        self.tint = tint
    }

    public var body: some View {
        GeometryReader { geo in
            ZStack(alignment: .leading) {
                Capsule().fill(Color.upflerTrack)
                Capsule()
                    .fill(tint)
                    .frame(width: max(height, geo.size.width * min(1, max(0, progress))))
                    .opacity(progress > 0 ? 1 : 0)
            }
        }
        .frame(height: height)
        .accessibilityHidden(true)
    }
}

public enum QuietFill {
    public static let regular = Color.upflerInk.opacity(0.12)
    public static let prominent = Color.upflerInk.opacity(0.22)
}

public struct QuietButtonStyle: ButtonStyle {
    let prominent: Bool

    public init(prominent: Bool = false) {
        self.prominent = prominent
    }

    public func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.system(.footnote, design: .rounded).weight(.semibold))
            .lineLimit(1)
            .frame(maxWidth: .infinity, minHeight: 40)
            .padding(.horizontal, 10)
            .background(Capsule().fill(prominent ? QuietFill.prominent : QuietFill.regular))
            .foregroundStyle(prominent ? Color.upflerInk : Color.upflerInk.opacity(0.85))
            .scaleEffect(configuration.isPressed ? 0.95 : 1)
            .opacity(configuration.isPressed ? 0.7 : 1)
            .animation(.snappy(duration: 0.15), value: configuration.isPressed)
            .contentShape(Capsule())
    }
}
