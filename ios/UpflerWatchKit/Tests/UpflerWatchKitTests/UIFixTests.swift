import XCTest
@testable import UpflerWatchKit

@MainActor
final class UIFixTests: XCTestCase {
    final class Haptics: @unchecked Sendable {
        var events: [TodayHaptic] = []
        var stops = 0
    }

    private func makeToday(
        habits: [Habit] = [], haptics: Haptics = Haptics()
    ) -> (TodayModel, MutationQueue) {
        let (store, api) = makeKit()
        let queue = MutationQueue(fileURL: tempURL(), client: api)
        let model = TodayModel(
            session: store, api: api, queue: queue, snapshotURL: tempURL(),
            haptic: { haptics.events.append($0) })
        model.habits = habits
        return (model, queue)
    }

    private func habit() -> Habit {
        Habit(templateId: UUID(), name: "H", value: 0, targetValue: 1, streak: 1)
    }

    func testLoadedFlipsAfterFirstRefresh() async {
        let (model, _) = makeToday()
        XCTAssertFalse(model.loaded)
        StubProtocol.handler = { _ in (200, "[]") }
        await model.refresh()
        XCTAssertTrue(model.loaded)
        XCTAssertFalse(model.loadFailed)
    }

    func testLoadFailedWhenOfflineWithoutData() async {
        let (model, _) = makeToday()
        StubProtocol.handler = { _ in throw URLError(.notConnectedToInternet) }
        await model.refresh()
        XCTAssertTrue(model.loaded)
        XCTAssertTrue(model.loadFailed)
        StubProtocol.handler = { _ in (200, "[]") }
        await model.refresh()
        XCTAssertFalse(model.loadFailed)
    }

    func testLoadFailedFalseWhenCachedDataExists() async {
        let (model, _) = makeToday(habits: [habit()])
        StubProtocol.handler = { _ in throw URLError(.notConnectedToInternet) }
        await model.refresh()
        XCTAssertTrue(model.loaded)
        XCTAssertFalse(model.loadFailed)
    }

    func testPendingSyncCountsQueuedMutations() async {
        let h = habit()
        let (model, _) = makeToday(habits: [h])
        XCTAssertEqual(model.pendingSync, 0)
        StubProtocol.handler = { _ in throw URLError(.notConnectedToInternet) }
        await model.toggleHabit(h.templateId)
        XCTAssertEqual(model.pendingSync, 1)
    }

    func testHapticsReflectCompletionAndRollback() async {
        let haptics = Haptics()
        let a = habit()
        let b = habit()
        let (model, _) = makeToday(habits: [a, b], haptics: haptics)
        StubProtocol.handler = { _ in (200, "{}") }
        await model.toggleHabit(a.templateId)
        XCTAssertEqual(haptics.events, [.success])
        await model.toggleHabit(b.templateId)
        XCTAssertEqual(haptics.events, [.success, .celebrate])
        await model.toggleHabit(b.templateId)
        XCTAssertEqual(haptics.events, [.success, .celebrate, .click])
        StubProtocol.handler = { _ in (422, "{}") }
        await model.toggleHabit(b.templateId)
        XCTAssertEqual(haptics.events, [.success, .celebrate, .click, .celebrate, .failure])
    }

    func testTaskHaptics() async {
        let haptics = Haptics()
        let (model, _) = makeToday(haptics: haptics)
        let t = TaskItem(id: UUID(), title: "t", completed: false)
        model.tasks = [t]
        StubProtocol.handler = { _ in (422, "{}") }
        await model.toggleTask(t.id)
        XCTAssertEqual(haptics.events, [.success, .failure])
        StubProtocol.handler = { _ in (200, "{}") }
        await model.toggleTask(t.id)
        XCTAssertEqual(haptics.events, [.success, .failure, .success])
    }

    func testAddedTaskGoesToTop() async {
        let (model, _) = makeToday()
        model.tasks = [TaskItem(id: UUID(), title: "old", completed: false)]
        StubProtocol.handler = { _ in
            (200, "{\"id\":\"\(UUID().uuidString)\",\"title\":\"new\",\"completed\":false}")
        }
        _ = await model.addTask(title: "new")
        XCTAssertEqual(model.tasks.map(\.title), ["new", "old"])
    }

    private func makeFocus(clock: FocusModelTests.Clock, stops: Haptics) -> FocusModel {
        let (_, api) = makeKit()
        let queue = MutationQueue(fileURL: tempURL(), client: api)
        let fx = FocusEffects(stopHaptic: { stops.stops += 1 })
        return FocusModel(
            api: api, queue: queue, defaults: UserDefaults(suiteName: UUID().uuidString)!,
            effects: fx, now: { clock.date })
    }

    func testStopUnderMinuteReportsTooShort() async {
        let clock = FocusModelTests.Clock()
        let stops = Haptics()
        let m = makeFocus(clock: clock, stops: stops)
        StubProtocol.handler = { _ in (200, "{}") }
        m.start()
        clock.date.addTimeInterval(20)
        await m.stop()
        XCTAssertEqual(m.lastOutcome, .tooShort)
        XCTAssertEqual(stops.stops, 1)
    }

    func testStopReportsSavedThenQueued() async {
        let clock = FocusModelTests.Clock()
        let m = makeFocus(clock: clock, stops: Haptics())
        StubProtocol.handler = { _ in (200, "{}") }
        m.start()
        clock.date.addTimeInterval(120)
        await m.stop()
        XCTAssertEqual(m.lastOutcome, .saved)
        StubProtocol.handler = { _ in throw URLError(.notConnectedToInternet) }
        m.start()
        XCTAssertNil(m.lastOutcome)
        clock.date.addTimeInterval(120)
        await m.stop()
        XCTAssertEqual(m.lastOutcome, .queued)
    }

    func testFinishReportsOutcomeAndKeepsItWhileDone() async {
        let clock = FocusModelTests.Clock()
        let m = makeFocus(clock: clock, stops: Haptics())
        StubProtocol.handler = { _ in (200, "{}") }
        m.start()
        clock.date.addTimeInterval(5000)
        await m.tick()
        XCTAssertTrue(m.justFinished)
        XCTAssertEqual(m.lastOutcome, .saved)
        m.dismissFinished()
        XCTAssertNil(m.lastOutcome)
    }

    func testDisplayFormat() {
        XCTAssertEqual(FocusTimer.display(0), "00:00")
        XCTAssertEqual(FocusTimer.display(1499), "24:59")
        XCTAssertEqual(FocusTimer.display(3599), "59:59")
        XCTAssertEqual(FocusTimer.display(3600), "1:00:00")
        XCTAssertEqual(FocusTimer.display(7325), "2:02:05")
    }

    func testProgressIsBoundedAndIdleIsZero() {
        let t0 = Date(timeIntervalSince1970: 1_000_000)
        var t = FocusTimer(plannedSeconds: 100)
        XCTAssertEqual(t.progress(at: t0), 0)
        t.start(at: t0)
        XCTAssertEqual(t.progress(at: t0.addingTimeInterval(25)), 0.25, accuracy: 0.001)
        XCTAssertEqual(t.progress(at: t0.addingTimeInterval(500)), 1)
        XCTAssertFalse(FocusTimer(plannedSeconds: 0).progress(at: t0).isNaN)
    }

    func testSignOutDuringRefreshLeavesNotLoaded() async {
        let (store, api) = makeKit()
        let queue = MutationQueue(fileURL: tempURL(), client: api)
        let model = TodayModel(session: store, api: api, queue: queue, snapshotURL: tempURL())
        StubProtocol.handler = { _ in
            DispatchQueue.main.sync { MainActor.assumeIsolated { store.apply(["signedOut": true]) } }
            throw URLError(.notConnectedToInternet)
        }
        await model.refresh()
        XCTAssertFalse(model.loaded)
        XCTAssertFalse(model.loadFailed)
    }

    func testPendingSyncRecomputedAfterRefreshFlush() async {
        let (model, queue) = makeToday()
        await queue.enqueue(.habit(templateId: UUID(), value: 1, requestId: UUID()))
        StubProtocol.handler = { _ in (200, "[]") }
        await model.refresh()
        XCTAssertEqual(model.pendingSync, 0)
    }
}
