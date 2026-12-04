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

public struct ProgressRing: View {
    let progress: Double
    let lineWidth: CGFloat
    let tint: Color

    public init(progress: Double, lineWidth: CGFloat = 8, tint: Color = .upflerInk) {
        self.progress = progress
        self.lineWidth = lineWidth
        self.tint = tint
    }

    public var body: some View {
        ZStack {
            Circle().stroke(Color.upflerTrack, lineWidth: lineWidth)
            Circle()
                .trim(from: 0, to: max(0.0001, min(1, progress)))
                .stroke(tint, style: StrokeStyle(lineWidth: lineWidth, lineCap: .round))
                .rotationEffect(.degrees(-90))
                .opacity(progress > 0 ? 1 : 0)
        }
        .padding(lineWidth / 2)
    }
}

public struct InkButtonStyle: ButtonStyle {
    let fill: Color
    let foreground: Color

    public init(fill: Color = .upflerInk, foreground: Color = .upflerOnInk) {
        self.fill = fill
        self.foreground = foreground
    }

    public func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.system(.footnote, design: .rounded).weight(.semibold))
            .lineLimit(1)
            .frame(maxWidth: .infinity, minHeight: 40)
            .padding(.horizontal, 10)
            .background(Capsule().fill(fill))
            .foregroundStyle(foreground)
            .scaleEffect(configuration.isPressed ? 0.95 : 1)
            .opacity(configuration.isPressed ? 0.8 : 1)
            .animation(.snappy(duration: 0.15), value: configuration.isPressed)
            .contentShape(Capsule())
    }
}
