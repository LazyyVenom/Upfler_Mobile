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
            content.body = "Nice work — session saved."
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
    let active: Bool
    @Environment(\.isLuminanceReduced) private var dimmed
    @ScaledMetric(relativeTo: .title) private var timerSize: CGFloat = 34
    @FocusState private var crownFocused: Bool

    private var adjustable: Bool { active && !model.timer.isStarted }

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
        .onAppear { crownFocused = adjustable }
        .onChange(of: adjustable) { _, now in crownFocused = now }
        .navigationTitle("Focus")
        .containerBackground(
            PageTint.gradient(model.timer.isStarted ? .upflerFlame : .upflerInk), for: .tabView)
        .task { await model.loadSettings() }
    }

    private var doneLabel: String {
        switch model.lastOutcome {
        case .saved: return "Session saved"
        case .queued: return "Saved · will sync"
        default: return "Nice focus"
        }
    }

    private func content(at date: Date) -> some View {
        let timer = model.timer
        let finished = model.justFinished && !timer.isStarted
        return VStack(spacing: 6) {
            ring(at: date, finished: finished)
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .focusable(adjustable)
                .focused($crownFocused)
                .focusEffectDisabled()
                .digitalCrownRotation(
                    crown, from: Double(FocusModel.minuteRange.lowerBound),
                    through: Double(FocusModel.minuteRange.upperBound),
                    by: Double(FocusModel.minuteStep), sensitivity: .medium, isContinuous: false,
                    isHapticFeedbackEnabled: true)
            if finished {
                Text(doneLabel)
                    .font(.system(.headline, design: .rounded))
                    .lineLimit(1)
                    .minimumScaleFactor(0.7)
                    .transition(.opacity)
            } else if let note = outcomeNote, !timer.isStarted {
                Text(note)
                    .font(.footnote)
                    .foregroundStyle(Color.upflerMuted)
                    .lineLimit(1)
                    .minimumScaleFactor(0.7)
            }
            controls
        }
        .padding(.horizontal, 4)
        .animation(.snappy, value: timer.isStarted)
        .animation(.snappy, value: finished)
    }

    private var outcomeNote: String? {
        switch model.lastOutcome {
        case .tooShort: return "Under 1 min, not saved"
        case .saved: return "Session saved"
        case .queued: return "Saved · will sync"
        case nil: return nil
        }
    }

    private func ring(at date: Date, finished: Bool) -> some View {
        let timer = model.timer
        let remaining = timer.remaining(at: date)
        let progress = finished ? 1 : timer.progress(at: date)
        return ZStack {
            ProgressRing(progress: progress, lineWidth: 10)
                .opacity(dimmed ? 0.5 : 1)
                .animation(.linear(duration: 1), value: progress)
            if finished {
                PixelPetView(pet: pet, reaction: .celebrating, animate: !dimmed)
                    .padding(28)
                    .transition(.scale.combined(with: .opacity))
            } else {
                VStack(spacing: 0) {
                    timeText(timer: timer, remaining: remaining, at: date)
                        .font(.system(size: timerSize, weight: .semibold, design: .rounded))
                        .monospacedDigit()
                        .contentTransition(.numericText(value: Double(remaining)))
                        .animation(.snappy, value: timer.isStarted ? 0 : timer.plannedSeconds)
                        .minimumScaleFactor(0.5)
                        .lineLimit(1)
                        .foregroundStyle(dimmed ? Color.upflerMuted : Color.upflerInk)
                    Text(statusText(timer))
                        .font(.caption2.weight(.semibold))
                        .foregroundStyle(Color.upflerMuted)
                        .textCase(.uppercase)
                }
                .padding(.horizontal, 18)
            }
        }
        .aspectRatio(1, contentMode: .fit)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("Focus timer")
        .accessibilityValue(
            finished ? doneLabel : "\(remaining / 60) minutes \(remaining % 60) seconds remaining"
        )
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

    private func statusText(_ timer: FocusTimer) -> String {
        if timer.isPaused { return "Paused" }
        if timer.isRunning { return "Focusing" }
        return "Turn crown"
    }

    @ViewBuilder
    private func timeText(timer: FocusTimer, remaining: Int, at date: Date) -> some View {
        if dimmed && timer.isRunning {
            Text("\((remaining + 59) / 60) min")
        } else if timer.isRunning, let end = timer.endDate, end > date {
            Text(timerInterval: date...end, countsDown: true, showsHours: timer.plannedSeconds >= 3600)
        } else {
            Text(FocusTimer.display(remaining))
        }
    }

    @ViewBuilder
    private var controls: some View {
        let timer = model.timer
        if !timer.isStarted {
            HStack(spacing: 6) {
                minuteButton("minus", steps: -1)
                Button {
                    model.start()
                } label: {
                    Label("Start", systemImage: "play.fill")
                }
                .buttonStyle(InkButtonStyle())
                minuteButton("plus", steps: 1)
            }
        } else {
            HStack(spacing: 8) {
                pauseResume(timer)
                Button {
                    Task { await model.stop() }
                } label: {
                    Image(systemName: "stop.fill")
                }
                .buttonStyle(InkButtonStyle(fill: .upflerTrack, foreground: .upflerDanger))
                .frame(width: 56)
                .accessibilityLabel("Stop")
            }
        }
    }

    private func minuteButton(_ symbol: String, steps: Int) -> some View {
        let minutes = model.settings.focusMinutes
        return Button {
            if model.stepMinutes(by: steps) { Haptics.play(.click) }
        } label: {
            Image(systemName: symbol)
                .font(.system(size: 14, weight: .bold))
        }
        .buttonStyle(InkButtonStyle(fill: .upflerTrack, foreground: .upflerInk))
        .frame(width: 44)
        .disabled(steps < 0 ? !model.canShorten : !model.canLengthen)
        .accessibilityLabel(steps < 0 ? "Shorter, now \(minutes) minutes" : "Longer, now \(minutes) minutes")
    }

    @ViewBuilder
    private func pauseResume(_ timer: FocusTimer) -> some View {
        if timer.isRunning {
            Button {
                Task { await model.pause() }
            } label: {
                Label("Pause", systemImage: "pause.fill")
            }
            .buttonStyle(InkButtonStyle())
        } else {
            Button {
                model.resume()
            } label: {
                Label("Resume", systemImage: "play.fill")
            }
            .buttonStyle(InkButtonStyle())
        }
    }
}
