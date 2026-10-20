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
        m.pause()
        XCTAssertEqual(log.cancels, 1)
        clock.date.addTimeInterval(1000)
        m.resume()
        XCTAssertEqual(log.scheduled.last, clock.date.addingTimeInterval(1200))
    }
}
