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
    @Environment(\.isLuminanceReduced) private var dimmed
    @ScaledMetric(relativeTo: .title) private var timerSize: CGFloat = 30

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
        .navigationTitle("Focus")
        .task { await model.loadSettings() }
    }

    private var doneLabel: String {
        switch model.lastOutcome {
        case .saved: return "Done · saved"
        case .queued: return "Done · will sync"
        default: return "Done"
        }
    }

    private func content(at date: Date) -> some View {
        let timer = model.timer
        let finished = model.justFinished && !timer.isStarted
        return ScrollView {
            VStack(spacing: 8) {
                ring(at: date, finished: finished)
                if model.lastOutcome == .tooShort && !timer.isStarted && !finished {
                    Text("Under 1 min — not saved")
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                        .multilineTextAlignment(.center)
                }
                controls
            }
            .padding(.horizontal, 4)
        }
    }

    private func ring(at date: Date, finished: Bool) -> some View {
        let timer = model.timer
        let remaining = timer.remaining(at: date)
        let progress = finished ? 1 : timer.progress(at: date)
        return ZStack {
            Circle().stroke(Color.upflerTrack, lineWidth: 8)
            Circle()
                .trim(from: 0, to: progress)
                .stroke(Color.accentColor, style: StrokeStyle(lineWidth: 8, lineCap: .round))
                .rotationEffect(.degrees(-90))
                .opacity(dimmed ? 0.6 : 1)
            if finished {
                VStack(spacing: 2) {
                    Image(systemName: "checkmark")
                        .font(.title3.weight(.bold))
                        .foregroundStyle(Color.accentColor)
                    Text(doneLabel)
                        .font(.caption2.weight(.semibold))
                        .multilineTextAlignment(.center)
                }
            } else {
                VStack(spacing: 0) {
                    timeText(timer: timer, remaining: remaining, at: date)
                        .font(.system(size: timerSize, weight: .semibold, design: .rounded))
                        .monospacedDigit()
                        .minimumScaleFactor(0.5)
                        .lineLimit(1)
                    if timer.isPaused {
                        Text("Paused")
                            .font(.caption2)
                            .foregroundStyle(.secondary)
                    } else if !timer.isStarted {
                        Text("\(model.settings.focusMinutes) min")
                            .font(.caption2)
                            .foregroundStyle(.secondary)
                    }
                }
                .padding(.horizontal, 14)
            }
        }
        .aspectRatio(1, contentMode: .fit)
        .frame(maxWidth: 104)
        .padding(4)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("Focus timer")
        .accessibilityValue(
            finished ? "Done" : "\(remaining / 60) minutes \(remaining % 60) seconds remaining"
        )
        .accessibilityAddTraits(.updatesFrequently)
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
            Button {
                model.start()
            } label: {
                Label("Start", systemImage: "play.fill")
                    .frame(maxWidth: .infinity)
            }
            .buttonStyle(.borderedProminent)
            .tint(.accentColor)
        } else {
            ViewThatFits(in: .horizontal) {
                HStack(spacing: 6) {
                    pauseResume(timer, compact: true)
                    stopButton(compact: true)
                }
                VStack(spacing: 6) {
                    pauseResume(timer, compact: false)
                    stopButton(compact: false)
                }
            }
        }
    }

    @ViewBuilder
    private func pauseResume(_ timer: FocusTimer, compact: Bool) -> some View {
        if timer.isRunning {
            Button {
                Task { await model.pause() }
            } label: {
                buttonLabel("Pause", "pause.fill", compact: compact)
            }
        } else {
            Button {
                model.resume()
            } label: {
                buttonLabel("Resume", "play.fill", compact: compact)
            }
        }
    }

    private func stopButton(compact: Bool) -> some View {
        Button {
            Task { await model.stop() }
        } label: {
            buttonLabel("Stop", "stop.fill", compact: compact)
        }
        .tint(Color.upflerDanger)
    }

    @ViewBuilder
    private func buttonLabel(_ title: String, _ image: String, compact: Bool) -> some View {
        if compact {
            Label(title, systemImage: image)
                .lineLimit(1)
                .fixedSize(horizontal: true, vertical: false)
        } else {
            Label(title, systemImage: image)
                .lineLimit(1)
                .frame(maxWidth: .infinity)
        }
    }
}
