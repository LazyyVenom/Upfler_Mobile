import XCTest
@testable import UpflerWatchKit

@MainActor
final class FocusModelTests: XCTestCase {
    final class Clock: @unchecked Sendable { var date = Date(timeIntervalSince1970: 2_000_000) }
    final class Log: @unchecked Sendable {
        var scheduled: [Date] = []
        var cancels = 0
        var haptics = 0
    }

    private func make(
        defaults: UserDefaults? = nil, clock: Clock = Clock(), log: Log = Log()
    ) -> (FocusModel, Clock, Log, UserDefaults) {
        let (_, api) = makeKit()
        let queue = MutationQueue(fileURL: tempURL(), client: api)
        let d = defaults ?? UserDefaults(suiteName: UUID().uuidString)!
        let fx = FocusEffects(
            scheduleEnd: { log.scheduled.append($0) }, cancelEnd: { log.cancels += 1 },
            finishHaptic: { log.haptics += 1 })
        let m = FocusModel(api: api, queue: queue, defaults: d, effects: fx, now: { clock.date })
        return (m, clock, log, d)
    }

    func testSettingsFallbackThenCached() async {
        let (m, _, _, d) = make()
        StubProtocol.handler = { _ in throw URLError(.notConnectedToInternet) }
        await m.loadSettings()
        XCTAssertEqual(m.timer.plannedSeconds, 1500)
        StubProtocol.handler = { _ in
            (200, "{\"focus_minutes\":40,\"auto_log\":true,\"default_template_id\":null}")
        }
        await m.loadSettings()
        XCTAssertEqual(m.timer.plannedSeconds, 2400)
        let (m2, _, _, _) = make(defaults: d)
        StubProtocol.handler = { _ in throw URLError(.timedOut) }
        await m2.loadSettings()
        XCTAssertEqual(m2.timer.plannedSeconds, 2400)
    }

    func testSetMinutesClampsAndSurvivesSettingsReload() async {
        let (m, _, log, _) = make()
        m.setMinutes(10)
        XCTAssertEqual(m.timer.plannedSeconds, 600)
        m.setMinutes(0)
        XCTAssertEqual(m.settings.focusMinutes, 5)
        m.setMinutes(500)
        XCTAssertEqual(m.settings.focusMinutes, 120)
        m.setMinutes(45)
        StubProtocol.handler = { _ in
            (200, "{\"focus_minutes\":25,\"auto_log\":true,\"default_template_id\":null}")
        }
        await m.loadSettings()
        XCTAssertEqual(m.timer.plannedSeconds, 2700)
        XCTAssertTrue(m.settings.autoLog)
        m.start()
        XCTAssertEqual(log.scheduled.count, 1)
        m.setMinutes(5)
        XCTAssertEqual(m.timer.plannedSeconds, 2700)
        m.reset()
        XCTAssertEqual(m.timer.plannedSeconds, 1500)
    }

    func testCrownSnapsToFiveMinuteDetentsWithinRange() {
        XCTAssertEqual(FocusModel.snapped(25), 25)
        XCTAssertEqual(FocusModel.snapped(27.4), 25)
        XCTAssertEqual(FocusModel.snapped(27.6), 30)
        XCTAssertEqual(FocusModel.snapped(-10), 5)
        XCTAssertEqual(FocusModel.snapped(0), 5)
        XCTAssertEqual(FocusModel.snapped(119), 120)
        XCTAssertEqual(FocusModel.snapped(400), 120)
        XCTAssertEqual(FocusModel.snapped(.nan), 5)
        XCTAssertEqual(FocusModel.snapped(.infinity), 5)
    }

    func testSteppingLandsOnTheNextDetent() {
        XCTAssertEqual(FocusModel.stepped(25, by: 1), 30)
        XCTAssertEqual(FocusModel.stepped(25, by: -1), 20)
        XCTAssertEqual(FocusModel.stepped(23, by: 1), 25)
        XCTAssertEqual(FocusModel.stepped(23, by: -1), 20)
        XCTAssertEqual(FocusModel.stepped(3, by: 1), 5)
        XCTAssertEqual(FocusModel.stepped(5, by: -1), 5)
        XCTAssertEqual(FocusModel.stepped(120, by: 1), 120)
        XCTAssertEqual(FocusModel.stepped(150, by: -1), 120)
        XCTAssertEqual(FocusModel.stepped(25, by: 3), 40)
    }

    func testCrownUpdatesDurationLiveOnlyWhileIdle() async {
        let (m, _, log, _) = make()
        XCTAssertEqual(m.crownMinutes, 25)
        XCTAssertTrue(m.setMinutes(fromCrown: 41))
        XCTAssertEqual(m.settings.focusMinutes, 40)
        XCTAssertEqual(m.timer.plannedSeconds, 2400)
        XCTAssertEqual(m.timer.remaining(at: Date()), 2400)
        XCTAssertFalse(m.setMinutes(fromCrown: 39))
        XCTAssertTrue(m.stepMinutes(by: 1))
        XCTAssertEqual(m.settings.focusMinutes, 45)
        XCTAssertTrue(m.stepMinutes(by: -2))
        XCTAssertEqual(m.settings.focusMinutes, 35)
        XCTAssertTrue(m.setMinutes(fromCrown: 0))
        XCTAssertFalse(m.canShorten)
        XCTAssertTrue(m.canLengthen)
        XCTAssertTrue(m.setMinutes(fromCrown: 500))
        XCTAssertEqual(m.crownMinutes, 120)
        XCTAssertTrue(m.canShorten)
        XCTAssertFalse(m.canLengthen)
        m.start()
        XCTAssertEqual(log.scheduled.count, 1)
        XCTAssertFalse(m.setMinutes(fromCrown: 10))
        XCTAssertFalse(m.stepMinutes(by: -1))
        XCTAssertFalse(m.canShorten)
        XCTAssertFalse(m.canLengthen)
        XCTAssertEqual(m.timer.plannedSeconds, 7200)
        XCTAssertEqual(log.scheduled.count, 1)
    }

    func testCrownValueClampsServerDurationOutsideRange() async {
        let (m, _, _, _) = make()
        StubProtocol.handler = { _ in
            (200, "{\"focus_minutes\":150,\"auto_log\":false,\"default_template_id\":null}")
        }
        await m.loadSettings()
        XCTAssertEqual(m.settings.focusMinutes, 150)
        XCTAssertEqual(m.crownMinutes, 120)
        XCTAssertTrue(m.stepMinutes(by: -1))
        XCTAssertEqual(m.settings.focusMinutes, 120)
    }

    func testStartSchedulesAndSurvivesRelaunch() async {
        let (m, clock, log, d) = make()
        m.start()
        XCTAssertEqual(log.scheduled, [clock.date.addingTimeInterval(1500)])
        clock.date.addTimeInterval(600)
        let (m2, _, _, _) = make(defaults: d, clock: clock)
        XCTAssertTrue(m2.isActive)
        XCTAssertEqual(m2.timer.remaining(at: clock.date), 900)
    }

    func testFinishSavesCompletedOnceWithHaptic() async {
        let (m, clock, log, _) = make()
        StubProtocol.handler = { _ in (200, "{}") }
        m.start()
        clock.date.addTimeInterval(5000)
        await m.tick()
        await m.tick()
        let posts = StubProtocol.log.filter { $0.method == "POST" }
        XCTAssertEqual(posts.count, 1)
        XCTAssertEqual(posts[0].path, "/v1/focus/sessions")
        XCTAssertEqual(posts[0].body?["completed"] as? Bool, true)
        XCTAssertEqual(posts[0].body?["duration_seconds"] as? Int, 1500)
        XCTAssertEqual(log.haptics, 1)
        XCTAssertTrue(m.justFinished)
        XCTAssertFalse(m.isActive)
    }

    func testStopUnder60sDoesNotSave() async {
        let (m, clock, log, _) = make()
        StubProtocol.handler = { _ in (200, "{}") }
        m.start()
        clock.date.addTimeInterval(30)
        await m.stop()
        XCTAssertTrue(StubProtocol.log.filter { $0.method == "POST" }.isEmpty)
        XCTAssertFalse(m.isActive)
        XCTAssertGreaterThan(log.cancels, 0)
    }

    func testOfflineSaveRetriesWithSameSessionId() async {
        let (_, api) = makeKit()
        StubProtocol.handler = { _ in throw URLError(.notConnectedToInternet) }
        let queue = MutationQueue(fileURL: tempURL(), client: api)
        let clock = Clock()
        let m = FocusModel(
            api: api, queue: queue, defaults: UserDefaults(suiteName: UUID().uuidString)!,
            now: { clock.date })
        m.start()
        clock.date.addTimeInterval(120)
        await m.stop()
        StubProtocol.handler = { _ in (200, "{}") }
        await queue.flush()
        let ids = StubProtocol.log.compactMap { $0.body?["client_session_id"] as? String }
        XCTAssertEqual(ids.count, 2)
        XCTAssertEqual(Set(ids).count, 1)
    }

    func testPauseCancelsNotificationAndResumeReschedules() async {
        let (m, clock, log, _) = make()
        m.start()
        clock.date.addTimeInterval(300)
        await m.pause()
        XCTAssertEqual(log.cancels, 1)
        clock.date.addTimeInterval(1000)
        m.resume()
        XCTAssertEqual(log.scheduled.last, clock.date.addingTimeInterval(1200))
    }

    func testResetClearsPersistedStateAndNotification() async {
        let (m, _, log, d) = make()
        m.start()
        let before = log.cancels
        m.reset()
        XCTAssertFalse(m.isActive)
        XCTAssertNil(d.data(forKey: FocusModel.activeKey))
        XCTAssertGreaterThan(log.cancels, before)
        let (m2, _, _, _) = make(defaults: d)
        XCTAssertFalse(m2.isActive)
    }

    func testRelaunchAfterEndTimeSavesExactlyOnce() async {
        let clock = Clock()
        let d = UserDefaults(suiteName: UUID().uuidString)!
        do {
            let (m, _, _, _) = make(defaults: d, clock: clock)
            m.start()
        }
        clock.date.addTimeInterval(4000)
        let (m2, _, log2, _) = make(defaults: d, clock: clock)
        StubProtocol.handler = { _ in (200, "{}") }
        await m2.resumeIfNeeded()
        await m2.resumeIfNeeded()
        XCTAssertEqual(StubProtocol.log.filter { $0.method == "POST" }.count, 1)
        XCTAssertEqual(log2.haptics, 1)
        XCTAssertNil(d.data(forKey: FocusModel.activeKey))
    }

    final class SleepGate: @unchecked Sendable {
        private let lock = NSLock()
        private var continuation: CheckedContinuation<Void, Error>?
        private var _durations: [TimeInterval] = []
        private var _cancelled = false

        var durations: [TimeInterval] { lock.withLock { _durations } }
        var cancelled: Bool { lock.withLock { _cancelled } }

        func sleep(_ d: TimeInterval) async throws {
            lock.withLock { _durations.append(d) }
            try await withTaskCancellationHandler {
                try await withCheckedThrowingContinuation { c in
                    lock.withLock { continuation = c }
                }
            } onCancel: {
                lock.withLock { _cancelled = true }
                let c = lock.withLock { () -> CheckedContinuation<Void, Error>? in
                    defer { continuation = nil }
                    return continuation
                }
                c?.resume(throwing: CancellationError())
            }
        }

        func wake() {
            let c = lock.withLock { () -> CheckedContinuation<Void, Error>? in
                defer { continuation = nil }
                return continuation
            }
            c?.resume()
        }
    }

    private func makeGated(clock: Clock, log: Log, gate: SleepGate) -> FocusModel {
        let (_, api) = makeKit()
        let queue = MutationQueue(fileURL: tempURL(), client: api)
        return FocusModel(
            api: api, queue: queue, defaults: UserDefaults(suiteName: UUID().uuidString)!,
            effects: FocusEffects(finishHaptic: { log.haptics += 1 }), now: { clock.date },
            sleep: { try await gate.sleep($0) })
    }

    private func waitFor(_ cond: () -> Bool) async {
        for _ in 0..<2000 where !cond() { try? await Task.sleep(nanoseconds: 5_000_000) }
    }

    func testEndTimeFiresWithoutViewTick() async {
        let clock = Clock()
        let log = Log()
        let gate = SleepGate()
        let m = makeGated(clock: clock, log: log, gate: gate)
        StubProtocol.handler = { _ in (200, "{}") }
        m.start()
        await waitFor { !gate.durations.isEmpty }
        XCTAssertEqual(gate.durations.first ?? 0, 1500, accuracy: 1)
        clock.date.addTimeInterval(1500)
        gate.wake()
        await waitFor { m.justFinished && !StubProtocol.log.isEmpty }
        XCTAssertEqual(StubProtocol.log.filter { $0.method == "POST" }.count, 1)
        XCTAssertEqual(log.haptics, 1)
        XCTAssertFalse(m.isActive)
    }

    func testPauseCancelsEndSleepWithoutConcluding() async {
        let clock = Clock()
        let log = Log()
        let gate = SleepGate()
        let m = makeGated(clock: clock, log: log, gate: gate)
        StubProtocol.handler = { _ in (200, "{}") }
        m.start()
        await waitFor { !gate.durations.isEmpty }
        clock.date.addTimeInterval(100)
        await m.pause()
        await waitFor { gate.cancelled }
        XCTAssertTrue(gate.cancelled)
        XCTAssertTrue(m.isActive)
        XCTAssertEqual(log.haptics, 0)
        XCTAssertTrue(StubProtocol.log.filter { $0.method == "POST" }.isEmpty)
    }

    func testPauseAfterEndTimeConcludesAsCompleted() async {
        let (m, clock, log, _) = make()
        m.start()
        StubProtocol.handler = { _ in (200, "{}") }
        clock.date.addTimeInterval(5000)
        await m.pause()
        let posts = StubProtocol.log.filter { $0.method == "POST" }
        XCTAssertEqual(posts.count, 1)
        XCTAssertEqual(posts[0].body?["completed"] as? Bool, true)
        XCTAssertEqual(log.haptics, 1)
    }

    func testStopAfterEndTimeConcludesAsCompleted() async {
        let (m, clock, _, _) = make()
        m.start()
        StubProtocol.handler = { _ in (200, "{}") }
        clock.date.addTimeInterval(5000)
        await m.stop()
        let posts = StubProtocol.log.filter { $0.method == "POST" }
        XCTAssertEqual(posts[0].body?["completed"] as? Bool, true)
    }

    func testPausedTimeExcludedFromUploadDuration() async {
        let (m, clock, _, _) = make()
        m.start()
        StubProtocol.handler = { _ in (200, "{}") }
        clock.date.addTimeInterval(100)
        await m.pause()
        clock.date.addTimeInterval(1000)
        m.resume()
        clock.date.addTimeInterval(50)
        await m.stop()
        let posts = StubProtocol.log.filter { $0.method == "POST" }
        XCTAssertEqual(posts[0].body?["duration_seconds"] as? Int, 150)
        XCTAssertEqual(posts[0].body?["completed"] as? Bool, true)
    }

    func testEarlyStopPostsCompletedWithElapsedLikePhone() async {
        let (m, clock, _, _) = make()
        StubProtocol.handler = { _ in (200, "{}") }
        m.start()
        clock.date.addTimeInterval(300)
        await m.stop()
        let posts = StubProtocol.log.filter { $0.method == "POST" }
        XCTAssertEqual(posts.count, 1)
        let body = posts[0].body
        XCTAssertEqual(body?["completed"] as? Bool, true)
        XCTAssertEqual(body?["duration_seconds"] as? Int, 300)
        XCTAssertEqual(body?["planned_seconds"] as? Int, m.settings.focusMinutes * 60)
        XCTAssertEqual(m.lastOutcome, .saved)
    }

    func testStartDismissesDoneState() async {
        let (m, clock, _, _) = make()
        m.start()
        StubProtocol.handler = { _ in (200, "{}") }
        clock.date.addTimeInterval(5000)
        await m.tick()
        XCTAssertTrue(m.justFinished)
        m.start()
        XCTAssertFalse(m.justFinished)
    }

    func testResetDropsCachedSettings() async {
        let (m, _, _, d) = make()
        StubProtocol.handler = { _ in
            (200, "{\"focus_minutes\":40,\"auto_log\":true,\"default_template_id\":null}")
        }
        await m.loadSettings()
        XCTAssertEqual(m.settings.focusMinutes, 40)
        m.reset()
        XCTAssertEqual(m.settings, FocusModel.fallback)
        XCTAssertEqual(m.timer.plannedSeconds, 1500)
        XCTAssertNil(d.data(forKey: FocusModel.settingsKey))
    }

    func testFinishedOutcomeIsSavedWhenOnline() async {
        let (m, clock, _, _) = make()
        m.start()
        StubProtocol.handler = { _ in (200, "{}") }
        clock.date.addTimeInterval(5000)
        await m.tick()
        XCTAssertEqual(m.lastOutcome, .saved)
    }

    func testFinishedOutcomeIsQueuedWhenOffline() async {
        let (m, clock, _, _) = make()
        m.start()
        StubProtocol.handler = { _ in throw URLError(.notConnectedToInternet) }
        clock.date.addTimeInterval(5000)
        await m.tick()
        XCTAssertEqual(m.lastOutcome, .queued)
    }

    func testOutcomeNotSetAfterDoneDismissedDuringFlush() async {
        let (m, clock, _, _) = make()
        m.start()
        StubProtocol.handler = { _ in
            Thread.sleep(forTimeInterval: 0.3)
            throw URLError(.notConnectedToInternet)
        }
        clock.date.addTimeInterval(5000)
        let t = Task { await m.tick() }
        await waitFor { m.justFinished }
        XCTAssertNil(m.lastOutcome)
        m.start()
        await t.value
        XCTAssertNil(m.lastOutcome)
    }
}
