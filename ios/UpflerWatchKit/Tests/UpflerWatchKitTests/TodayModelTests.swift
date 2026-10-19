import XCTest
@testable import UpflerWatchKit

@MainActor
final class TodayModelTests: XCTestCase {
    private func makeModel(
        signedIn: Bool = true, habits: [Habit]
    ) async -> (TodayModel, SessionStore, MutationQueue, Counter) {
        let (store, api) = makeKit(signedIn: signedIn)
        let queue = MutationQueue(fileURL: tempURL(), client: api)
        let counter = Counter()
        let model = TodayModel(
            session: store, api: api, queue: queue, snapshotURL: tempURL(),
            reloadWidgets: { counter.n += 1 })
        model.habits = habits
        return (model, store, queue, counter)
    }

    final class Counter: @unchecked Sendable { var n = 0 }

    private func habit(target: Double = 1, value: Double = 0, unit: String? = nil) -> Habit {
        Habit(
            templateId: UUID(), name: "H", value: value, targetValue: target, streak: 2,
            unitAbbreviation: unit)
    }

    func testToggleHabitOptimisticThenSends() async {
        let h = habit()
        let (model, _, _, counter) = await makeModel(habits: [h])
        StubProtocol.handler = { _ in (200, "{}") }
        await model.toggleHabit(h.templateId)
        XCTAssertTrue(model.habits[0].isDone)
        XCTAssertEqual(StubProtocol.log.count, 1)
        XCTAssertEqual(StubProtocol.log[0].path, "/v1/habits/logs")
        XCTAssertEqual(StubProtocol.log[0].body?["value"] as? Double, 1)
        XCTAssertEqual(StubProtocol.log[0].body?["mode"] as? String, "SET")
        let day = StubProtocol.log[0].body?["date"] as? String
        XCTAssertNotNil(day?.range(of: #"^\d{4}-\d{2}-\d{2}$"#, options: .regularExpression))
        XCTAssertGreaterThan(counter.n, 0)
    }

    func testToggleHabitRollsBackOnServerError() async {
        let h = habit()
        let (model, _, queue, _) = await makeModel(habits: [h])
        StubProtocol.handler = { _ in (422, "{}") }
        await model.toggleHabit(h.templateId)
        XCTAssertFalse(model.habits[0].isDone)
        XCTAssertEqual(model.habits[0].value, 0)
        let pending = await queue.pending
        XCTAssertTrue(pending.isEmpty)
    }

    func testToggleHabitOfflineKeepsStateAndQueues() async {
        let h = habit()
        let (model, _, queue, _) = await makeModel(habits: [h])
        StubProtocol.handler = { _ in throw URLError(.notConnectedToInternet) }
        await model.toggleHabit(h.templateId)
        XCTAssertTrue(model.habits[0].isDone)
        let pending = await queue.pending
        XCTAssertEqual(pending.count, 1)
        if case .habit(let id, let value, _) = pending[0] {
            XCTAssertEqual(id, h.templateId)
            XCTAssertEqual(value, 1)
        } else {
            XCTFail("expected habit mutation")
        }
    }

    func testNumericHabitTapSetsTarget() async {
        let h = habit(target: 8, value: 3, unit: "gl")
        let (model, _, _, _) = await makeModel(habits: [h])
        StubProtocol.handler = { _ in (200, "{}") }
        await model.toggleHabit(h.templateId)
        XCTAssertEqual(model.habits[0].value, 8)
        XCTAssertEqual(StubProtocol.log[0].body?["value"] as? Double, 8)
        await model.toggleHabit(h.templateId)
        XCTAssertEqual(model.habits[0].value, 0)
        XCTAssertEqual(StubProtocol.log[1].body?["value"] as? Double, 0)
    }

    func testZeroTargetHabitTogglesWithoutCrash() async {
        let h = habit(target: 0)
        let (model, _, _, _) = await makeModel(habits: [h])
        StubProtocol.handler = { _ in (200, "{}") }
        await model.toggleHabit(h.templateId)
        XCTAssertTrue(model.habits[0].isDone)
        await model.toggleHabit(h.templateId)
        XCTAssertFalse(model.habits[0].isDone)
    }

    func testSignOutClearsModelAndQueue() async {
        let h = habit()
        let (model, store, queue, _) = await makeModel(habits: [h])
        StubProtocol.handler = { _ in throw URLError(.notConnectedToInternet) }
        await model.toggleHabit(h.templateId)
        var pending = await queue.pending
        XCTAssertEqual(pending.count, 1)
        store.apply(["signedOut": true])
        for _ in 0..<100 {
            pending = await queue.pending
            if model.habits.isEmpty && pending.isEmpty { break }
            try? await Task.sleep(nanoseconds: 10_000_000)
        }
        XCTAssertTrue(model.habits.isEmpty)
        XCTAssertFalse(model.isSignedIn)
        XCTAssertTrue(pending.isEmpty)
    }

    func testAddTaskResults() async {
        let (model, _, _, _) = await makeModel(habits: [])
        StubProtocol.handler = { _ in throw URLError(.notConnectedToInternet) }
        var r = await model.addTask(title: "x")
        XCTAssertEqual(r, .offline)
        StubProtocol.handler = { _ in throw URLError(.timedOut) }
        r = await model.addTask(title: "x")
        XCTAssertEqual(r, .checkOnIPhone)
        StubProtocol.handler = { _ in
            (200, "{\"id\":\"\(UUID().uuidString)\",\"title\":\"x\",\"completed\":false}")
        }
        r = await model.addTask(title: "x")
        XCTAssertEqual(r, .added)
        XCTAssertEqual(model.tasks.count, 1)
    }
}
