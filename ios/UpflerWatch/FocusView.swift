import SwiftUI
import UpflerWatchKit
import UserNotifications
import WatchKit

final class FocusRuntime: NSObject, WKExtendedRuntimeSessionDelegate, @unchecked Sendable {
    private static let notificationId = "upfler.focus.end"
    private var session: WKExtendedRuntimeSession?
    private let lock = NSLock()
    private var generation = 0

    private func bumpGeneration() -> Int {
        lock.withLock {
            generation += 1
            return generation
        }
    }

    private func isCurrent(_ g: Int) -> Bool { lock.withLock { generation == g } }

    @MainActor
    var effects: FocusEffects {
        FocusEffects(
            scheduleEnd: { [weak self] in self?.scheduleNotification(at: $0) },
            cancelEnd: { [weak self] in self?.cancelNotification() },
            beginRuntime: { [weak self] in self?.beginSession() },
            endRuntime: { [weak self] in self?.endSession() },
            finishHaptic: { WKInterfaceDevice.current().play(.success) },
            stopHaptic: { WKInterfaceDevice.current().play(.stop) })
    }

    @MainActor
    private func beginSession() {
        if let s = session, s.state == .running || s.state == .scheduled { return }
        let s = WKExtendedRuntimeSession()
        s.delegate = self
        s.start()
        session = s
    }

    @MainActor
    private func endSession() {
        let s = session
        session = nil
        if let s, s.state != .invalid { s.invalidate() }
    }

    func requestPermission() {
        UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .sound]) { _, _ in }
    }

    private func scheduleNotification(at date: Date) {
        let center = UNUserNotificationCenter.current()
        let token = bumpGeneration()
        center.requestAuthorization(options: [.alert, .sound]) { [weak self] granted, _ in
            guard granted, self?.isCurrent(token) == true else { return }
            let content = UNMutableNotificationContent()
            content.title = "Focus complete"
            content.body = "Session saved."
            content.sound = .default
            let interval = max(1, date.timeIntervalSinceNow)
            let trigger = UNTimeIntervalNotificationTrigger(timeInterval: interval, repeats: false)
            center.removePendingNotificationRequests(withIdentifiers: [Self.notificationId])
            center.add(
                UNNotificationRequest(
                    identifier: Self.notificationId, content: content, trigger: trigger))
        }
    }

    private func cancelNotification() {
        _ = bumpGeneration()
        let center = UNUserNotificationCenter.current()
        center.removePendingNotificationRequests(withIdentifiers: [Self.notificationId])
        center.removeDeliveredNotifications(withIdentifiers: [Self.notificationId])
    }

    func extendedRuntimeSessionDidStart(_ extendedRuntimeSession: WKExtendedRuntimeSession) {}

    func extendedRuntimeSessionWillExpire(_ extendedRuntimeSession: WKExtendedRuntimeSession) {}

    func extendedRuntimeSession(
        _ extendedRuntimeSession: WKExtendedRuntimeSession,
        didInvalidateWith reason: WKExtendedRuntimeSessionInvalidationReason, error: Error?
    ) {
        DispatchQueue.main.async { [weak self] in
            if self?.session === extendedRuntimeSession { self?.session = nil }
        }
    }
}

struct FocusView: View {
    @ObservedObject var model: FocusModel
    let pet: PetSummary?
    let habits: [Habit]
    let active: Bool
    @Environment(\.isLuminanceReduced) private var dimmed
    @FocusState private var crownFocused: Bool
    @State private var picking = false

    private var adjustable: Bool { active && !model.timer.isStarted && !picking }

    private var attached: Habit? {
        guard let id = model.attachedHabitId else { return nil }
        return habits.first { $0.templateId == id }
    }

    private var crown: Binding<Double> {
        Binding(
            get: { model.crownMinutes },
            set: { model.setMinutes(fromCrown: $0) })
    }

    var body: some View {
        Group {
            if dimmed {
                TimelineView(.everyMinute) { context in
                    content(at: context.date)
                }
            } else {
                TimelineView(.periodic(from: .now, by: 1)) { context in
                    content(at: context.date)
                }
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .onAppear {
            crownFocused = adjustable
            model.dropAttachment(unlessIn: habits)
        }
        .onChange(of: adjustable) { _, now in crownFocused = now }
        .onChange(of: habits) { _, now in model.dropAttachment(unlessIn: now) }
        .toolbar {
            if attached == nil {
                ToolbarItem(placement: .topBarLeading) {
                    Button {
                        picking = true
                    } label: {
                        Image(systemName: "link")
                            .foregroundStyle(Color.upflerInk)
                    }
                    .disabled(!model.canAttach)
                    .accessibilityLabel("Attach habit")
                }
            }
        }
        .sheet(isPresented: $picking) {
            FocusHabitPicker(
                habits: habits.filter(\.isTimeBased), selectedId: model.attachedHabitId
            ) { id in
                picking = false
                Task { await model.attach(id) }
            }
        }
        .containerBackground(
            PageTint.gradient(model.timer.isStarted ? .upflerFlame : .upflerInk), for: .tabView)
        .task { await model.loadSettings() }
    }

    private func content(at date: Date) -> some View {
        let timer = model.timer
        let finished = model.justFinished && !timer.isStarted
        return VStack(spacing: 4) {
            habitLine
                .opacity(finished ? 0 : 1)
            Spacer(minLength: 0)
            if finished {
                celebration
            } else {
                clock(at: date)
            }
            Spacer(minLength: 0)
            controls
        }
        .padding(.horizontal, 4)
        .padding(.bottom, 14)
        .animation(.snappy, value: timer.isStarted)
        .animation(.snappy, value: finished)
    }

    @ViewBuilder
    private var habitLine: some View {
        if let attached {
            Button {
                picking = true
            } label: {
                HStack(spacing: 4) {
                    Image(systemName: "link")
                        .imageScale(.small)
                        .foregroundStyle(Color.upflerFlame)
                    Text(attached.name)
                        .lineLimit(1)
                }
                .font(.system(.footnote, design: .rounded).weight(.semibold))
                .foregroundStyle(Color.upflerMuted)
                .padding(.vertical, 6)
                .frame(maxWidth: .infinity)
                .contentShape(Rectangle())
            }
            .buttonStyle(.plain)
            .disabled(!model.canAttach)
            .accessibilityLabel("Attached habit \(attached.name)")
            .accessibilityHint("Changes the attached habit")
        } else {
            Color.clear.frame(height: 1)
        }
    }

    private var celebration: some View {
        VStack(spacing: 2) {
            PixelPetView(pet: pet, reaction: .celebrating, animate: !dimmed)
                .aspectRatio(1, contentMode: .fit)
                .frame(maxHeight: 84)
            if let symbol = outcomeSymbol {
                Image(systemName: symbol)
                    .font(.system(size: 16, weight: .bold))
                    .foregroundStyle(Color.upflerFlame)
            }
        }
        .transition(.scale.combined(with: .opacity))
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(outcomeLabel ?? "Focus complete")
    }

    private var outcomeSymbol: String? {
        switch model.lastOutcome {
        case .saved: return "checkmark.circle.fill"
        case .queued: return "arrow.triangle.2.circlepath"
        default: return nil
        }
    }

    private var outcomeLabel: String? {
        switch model.lastOutcome {
        case .saved: return "Session saved"
        case .queued: return "Saved, will sync"
        case .tooShort: return "Under 1 minute, not saved"
        case nil: return nil
        }
    }

    private func clock(at date: Date) -> some View {
        let timer = model.timer
        let remaining = timer.remaining(at: date)
        let progress = timer.progress(at: date)
        return VStack(spacing: 6) {
            timeText(timer: timer, remaining: remaining, at: date)
                .font(.system(size: 96, weight: .bold, design: .rounded))
                .monospacedDigit()
                .contentTransition(.numericText(value: Double(remaining)))
                .animation(.snappy, value: timer.isStarted ? 0 : timer.plannedSeconds)
                .minimumScaleFactor(0.3)
                .lineLimit(1)
                .frame(maxWidth: .infinity)
                .foregroundStyle(timeColor(timer))
            progressBar(progress)
                .opacity(timer.isStarted ? (dimmed ? 0.4 : 1) : 0)
            if model.lastOutcome == .tooShort, !timer.isStarted {
                Image(systemName: "clock.badge.xmark")
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundStyle(Color.upflerMuted)
                    .accessibilityLabel("Under 1 minute, not saved")
            }
        }
        .contentShape(Rectangle())
        .focusable(adjustable)
        .focused($crownFocused)
        .focusEffectDisabled()
        .digitalCrownRotation(
            crown, from: Double(FocusModel.minuteRange.lowerBound),
            through: Double(FocusModel.minuteRange.upperBound),
            by: Double(FocusModel.minuteStep), sensitivity: .medium, isContinuous: false,
            isHapticFeedbackEnabled: true)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("Focus timer")
        .accessibilityValue(accessibilityValue(timer, remaining: remaining))
        .accessibilityAddTraits(.updatesFrequently)
        .accessibilityAdjustableAction { direction in
            guard !timer.isStarted else { return }
            switch direction {
            case .increment: model.stepMinutes(by: 1)
            case .decrement: model.stepMinutes(by: -1)
            @unknown default: break
            }
        }
    }

    private func accessibilityValue(_ timer: FocusTimer, remaining: Int) -> String {
        let time = "\(remaining / 60) minutes \(remaining % 60) seconds"
        if timer.isPaused { return "Paused, \(time) remaining" }
        if timer.isRunning { return "\(time) remaining" }
        return "\(remaining / 60) minutes"
    }

    private func timeColor(_ timer: FocusTimer) -> Color {
        if dimmed || timer.isPaused { return .upflerMuted }
        return .upflerInk
    }

    private func progressBar(_ progress: Double) -> some View {
        GeometryReader { geo in
            ZStack(alignment: .leading) {
                Capsule().fill(Color.upflerTrack)
                Capsule()
                    .fill(Color.upflerFlame)
                    .frame(width: max(3, geo.size.width * progress))
                    .animation(.linear(duration: 1), value: progress)
            }
        }
        .frame(height: 3)
        .padding(.horizontal, 12)
        .accessibilityHidden(true)
    }

    @ViewBuilder
    private func timeText(timer: FocusTimer, remaining: Int, at date: Date) -> some View {
        if dimmed && timer.isRunning {
            Text("\((remaining + 59) / 60)m")
        } else if timer.isRunning, let end = timer.endDate, end > date {
            Text(timerInterval: date...end, countsDown: true, showsHours: timer.plannedSeconds >= 3600)
        } else {
            Text(FocusTimer.display(remaining))
        }
    }

    @ViewBuilder
    private var controls: some View {
        let timer = model.timer
        HStack(spacing: 10) {
            if !timer.isStarted {
                RoundIconButton(symbol: "minus", label: "Shorter, now \(model.settings.focusMinutes) minutes") {
                    if model.stepMinutes(by: -1) { Haptics.play(.click) }
                }
                .disabled(!model.canShorten)
                RoundIconButton(symbol: "play.fill", label: "Start", primary: true) {
                    model.start()
                }
                RoundIconButton(symbol: "plus", label: "Longer, now \(model.settings.focusMinutes) minutes") {
                    if model.stepMinutes(by: 1) { Haptics.play(.click) }
                }
                .disabled(!model.canLengthen)
            } else {
                if timer.isRunning {
                    RoundIconButton(symbol: "pause.fill", label: "Pause", primary: true) {
                        Task { await model.pause() }
                    }
                } else {
                    RoundIconButton(symbol: "play.fill", label: "Resume", primary: true) {
                        model.resume()
                    }
                }
                RoundIconButton(symbol: "stop.fill", label: "Stop", tint: .upflerDanger) {
                    Task { await model.stop() }
                }
            }
        }
        .frame(maxWidth: .infinity)
    }
}

struct RoundIconButton: View {
    let symbol: String
    let label: String
    var primary = false
    var tint: Color = .upflerInk
    let action: () -> Void
    @Environment(\.isEnabled) private var enabled

    var body: some View {
        Button(action: action) {
            Image(systemName: symbol)
                .font(.system(size: primary ? 17 : 15, weight: .semibold))
                .foregroundStyle(primary ? tint : tint.opacity(0.8))
                .frame(width: 44, height: 44)
                .background(Circle().fill(primary ? QuietFill.prominent : QuietFill.regular))
                .opacity(enabled ? 1 : 0.35)
                .contentShape(Circle())
        }
        .buttonStyle(PressScaleStyle())
        .accessibilityLabel(label)
    }
}

struct FocusHabitPicker: View {
    let habits: [Habit]
    let selectedId: UUID?
    let onPick: (UUID?) -> Void

    var body: some View {
        List {
            if selectedId != nil {
                Button(role: .destructive) {
                    onPick(nil)
                } label: {
                    Label("Detach", systemImage: "xmark.circle")
                }
            }
            if habits.isEmpty {
                Text("No time-based habits")
                    .font(.footnote)
                    .foregroundStyle(Color.upflerMuted)
                    .listRowBackground(Color.clear)
            }
            ForEach(habits) { habit in
                let selected = habit.templateId == selectedId
                Button {
                    onPick(selected ? nil : habit.templateId)
                } label: {
                    HStack(spacing: 6) {
                        VStack(alignment: .leading, spacing: 1) {
                            Text(habit.name)
                                .font(.system(.body, design: .rounded).weight(.semibold))
                                .lineLimit(2)
                            Text(habit.progressText)
                                .font(.caption2)
                                .monospacedDigit()
                                .foregroundStyle(Color.upflerMuted)
                        }
                        Spacer(minLength: 2)
                        if selected {
                            Image(systemName: "checkmark")
                                .font(.system(size: 13, weight: .bold))
                                .foregroundStyle(Color.upflerFlame)
                        }
                    }
                }
                .accessibilityAddTraits(selected ? .isSelected : [])
            }
        }
        .navigationTitle("Attach habit")
    }
}
