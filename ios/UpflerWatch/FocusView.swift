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
            finishHaptic: { WKInterfaceDevice.current().play(.success) })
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

    private func scheduleNotification(at date: Date) {
        let center = UNUserNotificationCenter.current()
        let token = bumpGeneration()
        center.requestAuthorization(options: [.alert, .sound]) { [weak self] granted, _ in
            guard granted, self?.isCurrent(token) == true else { return }
            let content = UNMutableNotificationContent()
            content.title = "Focus complete"
            content.body = "Nice work. Open Upfler to save your session."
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
    @Environment(\.scenePhase) private var scenePhase

    var body: some View {
        TimelineView(.periodic(from: .now, by: 1)) { context in
            content(at: context.date)
        }
        .task { await model.loadSettings() }
        .task { await model.resumeIfNeeded() }
        .onChange(of: scenePhase) { _, phase in
            if phase == .active { Task { await model.resumeIfNeeded() } }
        }
    }

    private func content(at date: Date) -> some View {
        let timer = model.timer
        let remaining = timer.remaining(at: date)
        let progress =
            timer.isStarted
            ? 1 - Double(remaining) / Double(timer.plannedSeconds) : 0
        return VStack(spacing: 6) {
            ZStack {
                Circle().stroke(Color.white.opacity(0.15), lineWidth: 8)
                Circle()
                    .trim(from: 0, to: progress)
                    .stroke(
                        Color.accentColor, style: StrokeStyle(lineWidth: 8, lineCap: .round)
                    )
                    .rotationEffect(.degrees(-90))
                if model.justFinished && !timer.isStarted {
                    Text("Done")
                        .font(.title3.weight(.semibold))
                } else {
                    Text(format(remaining))
                        .font(.system(size: 30, weight: .semibold, design: .rounded))
                        .monospacedDigit()
                }
            }
            .padding(.horizontal, 8)
            controls
        }
        .padding(.horizontal, 4)
    }

    @ViewBuilder
    private var controls: some View {
        let timer = model.timer
        if !timer.isStarted {
            Button("Start") { model.start() }
                .tint(.accentColor)
        } else {
            HStack {
                if timer.isRunning {
                    Button("Pause") { Task { await model.pause() } }
                } else {
                    Button("Resume") { model.resume() }
                }
                Button("Stop") { Task { await model.stop() } }
                    .tint(.red)
            }
        }
    }

    private func format(_ seconds: Int) -> String {
        String(format: "%02d:%02d", seconds / 60, seconds % 60)
    }
}
