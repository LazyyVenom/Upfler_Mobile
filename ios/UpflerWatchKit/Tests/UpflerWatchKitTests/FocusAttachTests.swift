import XCTest
@testable import UpflerWatchKit

@MainActor
final class FocusAttachTests: XCTestCase {
    final class Clock: @unchecked Sendable { var date = Date() }

    private let settingsJSON =
        #"{"focus_minutes":25,"short_break_minutes":5,"long_break_minutes":15,"long_break_interval":4,"auto_log":true,"default_template_id":null}"#

    private func make(
        defaults: UserDefaults? = nil, url: URL? = nil, clock: Clock = Clock()
    ) -> (FocusModel, MutationQueue, Clock, UserDefaults) {
        let (_, api) = makeKit()
        let queue = MutationQueue(fileURL: url ?? tempURL(), client: api)
        let d = defaults ?? UserDefaults(suiteName: UUID().uuidString)!
        let m = FocusModel(api: api, queue: queue, defaults: d, now: { clock.date })
        return (m, queue, clock, d)
    }

    private func onlineHandler(_ c: Captured) -> (Int, String) {
        c.path.hasSuffix("/focus/settings") ? (200, settingsJSON) : (201, "{}")
    }

    func testAttachSavesDefaultHabitWithFullSettings() async {
        let (m, queue, _, _) = make()
        let habit = UUID()
        StubProtocol.handler = onlineHandler
        let changed = await m.attach(habit)
        XCTAssertTrue(changed)
        XCTAssertEqual(m.attachedHabitId, habit)
        let put = StubProtocol.log.first { $0.method == "PUT" }
        XCTAssertEqual(put?.path, "/v1/focus/settings")
        XCTAssertEqual(put?.body?["default_template_id"] as? String, habit.uuidString)
        XCTAssertEqual(put?.body?["focus_minutes"] as? Int, 25)
        XCTAssertEqual(put?.body?["short_break_minutes"] as? Int, 5)
        XCTAssertEqual(put?.body?["long_break_minutes"] as? Int, 15)
        XCTAssertEqual(put?.body?["long_break_interval"] as? Int, 4)
        XCTAssertEqual(put?.body?["auto_log"] as? Bool, true)
        let pending = await queue.pending
        XCTAssertTrue(pending.isEmpty)
    }

    func testDetachClearsDefaultHabit() async {
        let (m, _, _, _) = make()
        StubProtocol.handler = onlineHandler
        await m.attach(UUID())
        StubProtocol.log = []
        await m.attach(nil)
        XCTAssertNil(m.attachedHabitId)
        let put = StubProtocol.log.first { $0.method == "PUT" }
        XCTAssertNotNil(put)
        XCTAssertNil(put?.body?["default_template_id"] as? String)
    }

    func testAttachMissingHabitFallsBackToNoDefault() async {
        let (m, queue, _, _) = make()
        StubProtocol.handler = { c in
            if c.method == "PUT", c.body?["default_template_id"] is String { return (404, "{}") }
            return c.path.hasSuffix("/focus/settings") ? (200, self.settingsJSON) : (200, "{}")
        }
        await m.attach(UUID())
        let puts = StubProtocol.log.filter { $0.method == "PUT" }
        XCTAssertEqual(puts.count, 2)
        XCTAssertNil(puts[1].body?["default_template_id"] as? String)
        let pending = await queue.pending
        XCTAssertTrue(pending.isEmpty)
    }

    func testAttachOfflineQueuesLatestChoiceAndSurvivesReload() async {
        let url = tempURL()
        let (m, queue, _, d) = make(url: url)
        StubProtocol.handler = { _ in throw URLError(.notConnectedToInternet) }
        let first = UUID()
        let second = UUID()
        await m.attach(first)
        await m.attach(second)
        let pending = await queue.pending
        XCTAssertEqual(pending, [.focusHabit(templateId: second)])

        let (m2, queue2, _, _) = make(defaults: d, url: url)
        XCTAssertEqual(m2.attachedHabitId, second)
        StubProtocol.handler = { c in
            c.path.hasSuffix("/focus/settings") && c.method == "GET"
                ? (200, self.settingsJSON) : (200, "{}")
        }
        await m2.loadSettings()
        XCTAssertEqual(m2.attachedHabitId, second)
        await queue2.flush()
        let put = StubProtocol.log.first { $0.method == "PUT" }
        XCTAssertEqual(put?.body?["default_template_id"] as? String, second.uuidString)
    }

    func testServerDefaultHabitIsRememberedForNextSession() async {
        let (m, _, _, _) = make()
        let habit = UUID()
        StubProtocol.handler = { _ in
            (200, #"{"focus_minutes":25,"auto_log":true,"default_template_id":"\#(habit.uuidString)"}"#)
        }
        await m.loadSettings()
        XCTAssertEqual(m.attachedHabitId, habit)
    }

    func testFinishedSessionCarriesAttachedHabit() async {
        let (m, _, clock, _) = make()
        let habit = UUID()
        StubProtocol.handler = onlineHandler
        await m.loadSettings()
        await m.attach(habit)
        m.start()
        clock.date.addTimeInterval(1600)
        await m.tick()
        let post = StubProtocol.log.first { $0.method == "POST" && $0.path == "/v1/focus/sessions" }
        XCTAssertEqual(post?.body?["template_id"] as? String, habit.uuidString)
        XCTAssertEqual(post?.body?["log_to_habit"] as? Bool, true)
        XCTAssertEqual(post?.body?["mode"] as? String, "FOCUS")
        XCTAssertEqual(post?.body?["kind"] as? String, "TIMER")
        XCTAssertEqual(post?.body?["duration_seconds"] as? Int, 1500)
    }

    func testNoHabitMeansNoHabitLog() async {
        let (m, _, clock, _) = make()
        StubProtocol.handler = onlineHandler
        await m.loadSettings()
        m.start()
        clock.date.addTimeInterval(1600)
        await m.tick()
        let post = StubProtocol.log.first { $0.method == "POST" }
        XCTAssertNil(post?.body?["template_id"] as? String)
        XCTAssertEqual(post?.body?["log_to_habit"] as? Bool, false)
    }

    func testAttachAllowedWhilePausedButNotRunning() async {
        let (m, _, clock, d) = make()
        StubProtocol.handler = onlineHandler
        m.start()
        let blocked = await m.attach(UUID())
        XCTAssertFalse(blocked)
        XCTAssertFalse(m.canAttach)
        clock.date.addTimeInterval(120)
        await m.pause()
        XCTAssertTrue(m.canAttach)
        let habit = UUID()
        let allowed = await m.attach(habit)
        XCTAssertTrue(allowed)
        let (m2, _, _, _) = make(defaults: d, clock: clock)
        XCTAssertEqual(m2.attachedHabitId, habit)
        StubProtocol.handler = onlineHandler
        m.resume()
        clock.date.addTimeInterval(60)
        await m.stop()
        let post = StubProtocol.log.first { $0.method == "POST" }
        XCTAssertEqual(post?.body?["template_id"] as? String, habit.uuidString)
    }

    func testQueuedSessionWithDeletedHabitRetriesDetached() async {
        let (_, api) = makeKit()
        let queue = MutationQueue(fileURL: tempURL(), client: api)
        let upload = FocusSessionUpload(
            templateId: UUID(), plannedSeconds: 1500, durationSeconds: 1500,
            startedAt: Date().addingTimeInterval(-1500), endedAt: Date(), completed: true,
            logToHabit: true)
        StubProtocol.handler = { c in c.body?["template_id"] is String ? (404, "{}") : (201, "{}") }
        await queue.enqueue(.focus(upload))
        await queue.flush()
        let posts = StubProtocol.log.filter { $0.method == "POST" }
        XCTAssertEqual(posts.count, 2)
        XCTAssertEqual(posts[1].body?["log_to_habit"] as? Bool, false)
        XCTAssertEqual(
            posts[1].body?["client_session_id"] as? String, upload.clientSessionId.uuidString)
        let pending = await queue.pending
        XCTAssertTrue(pending.isEmpty)
    }

    func testDropAttachmentWhenHabitNoLongerOwned() async {
        let (m, _, _, _) = make()
        let kept = Habit(templateId: UUID(), name: "Read", value: 0, targetValue: 30, streak: 0)
        StubProtocol.handler = { _ in throw URLError(.notConnectedToInternet) }
        let gone = UUID()
        await m.attach(gone)
        m.dropAttachment(unlessIn: [])
        XCTAssertEqual(m.attachedHabitId, gone)
        m.dropAttachment(unlessIn: [kept])
        XCTAssertNil(m.attachedHabitId)
    }

    func testTimeBasedHabitsMatchPhoneRules() {
        func habit(_ name: String?, _ abbr: String?) -> Habit {
            Habit(
                templateId: UUID(), name: "x", value: 0, targetValue: 1, streak: 0,
                unitAbbreviation: abbr, unitName: name)
        }
        XCTAssertTrue(habit("Minutes", "min").isTimeBased)
        XCTAssertTrue(habit("hours", nil).isTimeBased)
        XCTAssertTrue(habit(nil, " Pomodoro ").isTimeBased)
        XCTAssertTrue(habit("Sessions", "sess").isTimeBased)
        XCTAssertFalse(habit("Glasses", "gl").isTimeBased)
        XCTAssertFalse(habit(nil, nil).isTimeBased)
        XCTAssertFalse(habit("Pages", "pg").isTimeBased)
    }

    func testHabitDecodesUnitName() throws {
        let json = #"{"template_id":"\#(UUID().uuidString)","name":"Read","value":5,"target_value":30,"streak":2,"unit_name":"minutes","unit_abbreviation":"min"}"#
        let h = try Coding.makeDecoder().decode(Habit.self, from: Data(json.utf8))
        XCTAssertEqual(h.unitName, "minutes")
        let round = try Coding.makeDecoder().decode(
            Habit.self, from: try Coding.makeEncoder().encode(h))
        XCTAssertEqual(round, h)
    }
}
