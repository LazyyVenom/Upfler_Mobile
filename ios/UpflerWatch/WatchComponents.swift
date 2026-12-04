import SwiftUI
import UpflerWatchKit
import WatchKit

struct PetMessageView<Accessory: View>: View {
    let pet: PetSummary?
    let reaction: PetReaction
    let title: String
    let message: String
    @ViewBuilder var accessory: () -> Accessory
    @Environment(\.isLuminanceReduced) private var dimmed

    var body: some View {
        ViewThatFits(in: .vertical) {
            content(petSize: 64)
                .frame(maxWidth: .infinity, maxHeight: .infinity)
            content(petSize: 44)
                .frame(maxWidth: .infinity, maxHeight: .infinity)
            ScrollView {
                content(petSize: 44)
            }
        }
        .accessibilityElement(children: .contain)
    }

    private func content(petSize: CGFloat) -> some View {
        VStack(spacing: 6) {
            PixelPetView(pet: pet, reaction: reaction, animate: !dimmed)
                .frame(width: petSize, height: petSize)
            Text(title)
                .font(.system(.headline, design: .rounded))
                .foregroundStyle(Color.upflerInk)
                .multilineTextAlignment(.center)
                .fixedSize(horizontal: false, vertical: true)
            Text(message)
                .font(.footnote)
                .foregroundStyle(Color.upflerMuted)
                .multilineTextAlignment(.center)
                .fixedSize(horizontal: false, vertical: true)
            accessory()
                .padding(.top, 4)
        }
        .frame(maxWidth: .infinity)
        .padding(.horizontal, 6)
    }
}

enum PageTint {
    static func gradient(_ color: Color) -> LinearGradient {
        LinearGradient(
            stops: [
                .init(color: color.opacity(0.18), location: 0),
                .init(color: color.opacity(0.04), location: 0.55),
                .init(color: .clear, location: 1),
            ],
            startPoint: .top, endPoint: .bottom)
    }
}

extension PetMessageView where Accessory == EmptyView {
    init(pet: PetSummary?, reaction: PetReaction, title: String, message: String) {
        self.init(pet: pet, reaction: reaction, title: title, message: message) { EmptyView() }
    }
}

struct StatusBadge: View {
    @ObservedObject var model: TodayModel
    @State private var syncing = false

    private var visible: Bool { model.isOffline || model.pendingSync > 0 }

    private var label: String {
        if syncing { return "Syncing…" }
        if model.isOffline {
            return model.pendingSync > 0 ? "Offline · \(model.pendingSync) queued" : "Offline"
        }
        return "\(model.pendingSync) to sync"
    }

    var body: some View {
        if visible {
            Button {
                guard !syncing else { return }
                syncing = true
                Task {
                    await model.refresh()
                    syncing = false
                }
            } label: {
                HStack(spacing: 4) {
                    Image(systemName: model.isOffline ? "wifi.slash" : "arrow.triangle.2.circlepath")
                        .imageScale(.small)
                        .symbolEffect(.pulse, isActive: syncing)
                    Text(label)
                        .lineLimit(1)
                }
                .font(.caption2.weight(.semibold))
                .padding(.horizontal, 8)
                .padding(.vertical, 3)
                .background(Capsule().fill(Color.upflerTrack))
                .foregroundStyle(Color.upflerMuted)
            }
            .buttonStyle(.plain)
            .accessibilityLabel(model.isOffline ? "Offline, showing saved data" : label)
            .accessibilityHint("Tries to sync now")
            .transition(.opacity.combined(with: .scale(scale: 0.9)))
        }
    }
}

struct StreakPill: View {
    let streak: Int

    var body: some View {
        HStack(spacing: 2) {
            Image(systemName: "flame.fill")
                .foregroundStyle(streak > 0 ? Color.upflerFlame : Color.upflerMuted)
            Text("\(streak)")
                .monospacedDigit()
                .contentTransition(.numericText(value: Double(streak)))
        }
        .font(.system(.footnote, design: .rounded).weight(.bold))
        .foregroundStyle(Color.upflerInk)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("\(streak) day streak")
    }
}

struct CheckBadge: View {
    let done: Bool
    var fraction: Double = 0
    var size: CGFloat = 26

    var body: some View {
        ZStack {
            if done {
                Circle().fill(Color.upflerInk)
                Image(systemName: "checkmark")
                    .font(.system(size: size * 0.5, weight: .heavy))
                    .foregroundStyle(Color.upflerOnInk)
                    .transition(.scale.combined(with: .opacity))
            } else {
                Circle().stroke(Color.upflerMuted.opacity(0.5), lineWidth: 2)
                if fraction > 0 {
                    Circle()
                        .trim(from: 0, to: fraction)
                        .stroke(Color.upflerInk, style: StrokeStyle(lineWidth: 2.5, lineCap: .round))
                        .rotationEffect(.degrees(-90))
                }
            }
        }
        .frame(width: size, height: size)
        .scaleEffect(done ? 1 : 0.92)
        .animation(.spring(response: 0.35, dampingFraction: 0.55), value: done)
        .animation(.easeOut(duration: 0.3), value: fraction)
    }
}

struct UndoBanner: View {
    @ObservedObject var model: TodayModel

    var body: some View {
        if let undo = model.undo {
            HStack(spacing: 6) {
                Text(undo.completed ? "Logged \(undo.name)" : "Updated \(undo.name)")
                    .font(.caption2)
                    .lineLimit(1)
                    .foregroundStyle(Color.upflerInk)
                Spacer(minLength: 2)
                Button("Undo") {
                    Task { await model.undoLast() }
                }
                .font(.caption2.weight(.bold))
                .buttonStyle(.plain)
                .foregroundStyle(Color.upflerOnInk)
                .padding(.horizontal, 10)
                .frame(minHeight: 30)
                .background(Capsule().fill(Color.upflerInk))
            }
            .padding(.leading, 10)
            .padding(.trailing, 4)
            .padding(.vertical, 4)
            .background(Capsule().fill(Color.upflerSurface).shadow(radius: 6))
            .overlay(Capsule().stroke(Color.upflerTrack, lineWidth: 1))
            .padding(.horizontal, 6)
            .transition(.move(edge: .bottom).combined(with: .opacity))
            .task(id: undo.id) {
                try? await Task.sleep(nanoseconds: 4_000_000_000)
                withAnimation(.easeOut) { model.dismissUndo(undo.id) }
            }
        }
    }
}

struct PageHeader: View {
    let title: String
    var trailing: String?

    var body: some View {
        HStack(alignment: .firstTextBaseline) {
            Text(title)
                .font(.system(.footnote, design: .rounded).weight(.semibold))
                .foregroundStyle(Color.upflerMuted)
                .textCase(.uppercase)
            Spacer()
            if let trailing {
                Text(trailing)
                    .font(.system(.footnote, design: .rounded).weight(.semibold))
                    .foregroundStyle(Color.upflerInk)
                    .monospacedDigit()
            }
        }
    }
}

enum Haptics {
    static func play(_ type: WKHapticType) {
        WKInterfaceDevice.current().play(type)
    }

    static func feedback(_ haptic: TodayHaptic) {
        switch haptic {
        case .click: play(WKHapticType.click)
        case .success: play(WKHapticType.success)
        case .failure: play(WKHapticType.failure)
        case .celebrate:
            play(WKHapticType.success)
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.35) { play(WKHapticType.directionUp) }
        }
    }
}
