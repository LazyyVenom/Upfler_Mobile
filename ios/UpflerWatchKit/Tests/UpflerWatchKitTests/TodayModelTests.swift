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

    private func habitsJSON(_ h: Habit, value: Double) -> String {
        "[{\"template_id\":\"\(h.templateId.uuidString)\",\"name\":\"H\",\"value\":\(value),\"target_value\":\(h.targetValue),\"streak\":2}]"
    }

    private func waitForPost() async {
        for _ in 0..<500 {
            if StubProtocol.log.contains(where: { $0.method != "GET" }) { return }
            try? await Task.sleep(nanoseconds: 10_000_000)
        }
    }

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
        if case .habit(let id, let value, _, _) = pending[0] {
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

    func testLiveToggleSendsLocalDay() async {
        let h = habit()
        let (store, api) = makeKit()
        let queue = MutationQueue(fileURL: tempURL(), client: api)
        let date = Calendar.current.date(
            from: DateComponents(year: 2026, month: 3, day: 4, hour: 12))!
        let model = TodayModel(
            session: store, api: api, queue: queue, snapshotURL: tempURL(), now: { date })
        model.habits = [h]
        StubProtocol.handler = { _ in (200, "{}") }
        await model.toggleHabit(h.templateId)
        XCTAssertEqual(StubProtocol.log[0].body?["date"] as? String, "2026-03-04")
    }

    func testDoubleTapIgnoredWhileInFlight() async {
        let h = habit()
        let (model, _, _, _) = await makeModel(habits: [h])
        let gate = DispatchSemaphore(value: 0)
        StubProtocol.handler = { c in
            if c.method == "POST" { _ = gate.wait(timeout: .now() + 5) }
            return (200, "{}")
        }
        let first = Task { await model.toggleHabit(h.templateId) }
        await waitForPost()
        await model.toggleHabit(h.templateId)
        XCTAssertTrue(model.habits[0].isDone)
        gate.signal()
        await first.value
        XCTAssertEqual(StubProtocol.log.filter { $0.method == "POST" }.count, 1)
        XCTAssertTrue(model.habits[0].isDone)
    }

    func testRefreshDuringInFlightToggleKeepsOptimisticValue() async {
        let h = habit()
        let (model, _, _, _) = await makeModel(habits: [h])
        let json = habitsJSON(h, value: 0)
        StubProtocol.writeDelay = 0.6
        StubProtocol.handler = { c in
            if c.method == "POST" { return (200, "{}") }
            if c.path.hasPrefix("/v1/habits/me") { return (200, json) }
            return (200, "{\"items\":[]}")
        }
        let toggle = Task { await model.toggleHabit(h.templateId) }
        await waitForPost()
        await model.refresh()
        XCTAssertTrue(model.habits[0].isDone)
        await toggle.value
        XCTAssertTrue(model.habits[0].isDone)
    }

    func testRefreshOverlaysQueuedState() async {
        let h = habit()
        let (model, _, queue, _) = await makeModel(habits: [h])
        await queue.enqueue(.habit(templateId: h.templateId, value: 1, requestId: UUID()))
        let json = habitsJSON(h, value: 0)
        StubProtocol.handler = { c in
            if c.method == "POST" { throw URLError(.notConnectedToInternet) }
            if c.path.hasPrefix("/v1/habits/me") { return (200, json) }
            return (200, "{\"items\":[]}")
        }
        await model.refresh()
        XCTAssertEqual(model.habits[0].value, 1)
    }

    func testRefreshUnauthorizedSignsOutAndClears() async {
        let h = habit()
        let (model, _, queue, _) = await makeModel(habits: [h])
        await queue.enqueue(.habit(templateId: h.templateId, value: 1, requestId: UUID()))
        StubProtocol.handler = { _ in (401, "{}") }
        await model.refresh()
        let pending = await queue.pending
        XCTAssertFalse(model.isSignedIn)
        XCTAssertTrue(model.habits.isEmpty)
        XCTAssertTrue(pending.isEmpty)
    }

    func testComplicationFileHoldsCountsOnlyAndIsRemovedOnUnauthorized() async {
        let (store, api) = makeKit()
        let queue = MutationQueue(fileURL: tempURL(), client: api)
        let complication = tempURL()
        let model = TodayModel(
            session: store, api: api, queue: queue, snapshotURL: tempURL(),
            complicationURL: complication)
        let h = Habit(templateId: UUID(), name: "Secret habit", value: 1, targetValue: 1, streak: 4)
        StubProtocol.handler = { c in
            if c.path.hasPrefix("/v1/habits") {
                return (200, self.habitsJSON(h, value: 1).replacingOccurrences(of: "\"H\"", with: "\"Secret habit\""))
            }
            if c.path.hasPrefix("/v1/tasks") {
                return (200, #"{"items":[{"id":"\#(UUID().uuidString)","title":"Secret task","completed":false,"end_time":null}]}"#)
            }
            return (200, #"{"items":[]}"#)
        }
        await model.refresh()
        let raw = try? String(contentsOf: complication, encoding: .utf8)
        XCTAssertNotNil(raw)
        XCTAssertFalse(raw?.contains("Secret") ?? true)
        XCTAssertEqual(
            ComplicationEntry(counts: ComplicationStore.load(from: complication)),
            ComplicationEntry(streak: 2, done: 1, total: 1))

        StubProtocol.handler = { _ in (401, "{}") }
        await model.refresh()
        for _ in 0..<100 where FileManager.default.fileExists(atPath: complication.path) {
            try? await Task.sleep(nanoseconds: 10_000_000)
        }
        XCTAssertFalse(model.isSignedIn)
        XCTAssertNil(store.credentials)
        XCTAssertFalse(FileManager.default.fileExists(atPath: complication.path))
    }

    func testMaybeAppliedToggleKeepsStateAndQueuesSameId() async {
        let h = habit()
        let (model, _, queue, _) = await makeModel(habits: [h])
        StubProtocol.handler = { _ in throw URLError(.timedOut) }
        await model.toggleHabit(h.templateId)
        XCTAssertTrue(model.habits[0].isDone)
        let sent = StubProtocol.log[0].body?["client_request_id"] as? String
        let pending = await queue.pending
        if case .habit(_, _, let r, _) = pending[0] {
            XCTAssertEqual(r.uuidString, sent)
        } else {
            XCTFail("expected habit mutation")
        }
    }

    func testSignedOutToggleRollsBackWithoutQueueing() async {
        let h = habit()
        let (model, _, queue, _) = await makeModel(habits: [h])
        StubProtocol.handler = { _ in (401, "{}") }
        await model.toggleHabit(h.templateId)
        let pending = await queue.pending
        XCTAssertTrue(pending.isEmpty)
        XCTAssertFalse(model.habits.first?.isDone ?? false)
    }

    func testTaskToggleSuccessAndRollback() async {
        let task = TaskItem(id: UUID(), title: "t", completed: false)
        let (model, _, _, _) = await makeModel(habits: [])
        model.tasks = [task]
        StubProtocol.handler = { _ in (200, "{}") }
        await model.toggleTask(task.id)
        XCTAssertTrue(model.tasks[0].completed)
        XCTAssertEqual(StubProtocol.log[0].method, "PATCH")
        XCTAssertEqual(StubProtocol.log[0].body?["completed"] as? Bool, true)
        StubProtocol.handler = { _ in (422, "{}") }
        await model.toggleTask(task.id)
        XCTAssertTrue(model.tasks[0].completed)
        model.tasks[0].completed = false
        await model.toggleTask(task.id)
        XCTAssertFalse(model.tasks[0].completed)
    }

    func testAddTaskEndsTodayLocal() async {
        let (store, api) = makeKit()
        let queue = MutationQueue(fileURL: tempURL(), client: api)
        let date = Calendar.current.date(
            from: DateComponents(year: 2026, month: 3, day: 4, hour: 12))!
        let model = TodayModel(
            session: store, api: api, queue: queue, snapshotURL: tempURL(), now: { date })
        StubProtocol.handler = { _ in
            (200, "{\"id\":\"\(UUID().uuidString)\",\"title\":\"x\",\"completed\":false}")
        }
        _ = await model.addTask(title: "  Buy milk ")
        let body = StubProtocol.log[0].body
        XCTAssertEqual(StubProtocol.log[0].method, "POST")
        XCTAssertEqual(body?["title"] as? String, "Buy milk")
        let raw = body?["end_time"] as? String ?? ""
        let f = ISO8601DateFormatter()
        f.formatOptions = [.withInternetDateTime]
        f.timeZone = .current
        let end = f.date(from: raw)
        XCTAssertNotNil(end)
        XCTAssertEqual(raw, f.string(from: end!))
        if TimeZone.current.secondsFromGMT(for: end!) != 0 {
            XCTAssertFalse(raw.hasSuffix("Z"))
        }
        let c = Calendar.current.dateComponents(
            [.year, .month, .day, .hour, .minute, .second], from: end!)
        XCTAssertEqual([c.year, c.month, c.day], [2026, 3, 4])
        XCTAssertEqual([c.hour, c.minute, c.second], [23, 59, 59])
    }

    func testAddTaskRejectsEmptyAndTooLongWithoutSending() async {
        let (model, _, _, _) = await makeModel(habits: [])
        StubProtocol.handler = { _ in (200, "{}") }
        var r = await model.addTask(title: "   ")
        XCTAssertEqual(r, .invalid)
        r = await model.addTask(title: String(repeating: "a", count: 201))
        XCTAssertEqual(r, .invalid)
        XCTAssertTrue(StubProtocol.log.isEmpty)
        StubProtocol.handler = { _ in
            (200, "{\"id\":\"\(UUID().uuidString)\",\"title\":\"x\",\"completed\":false}")
        }
        r = await model.addTask(title: String(repeating: "a", count: 200))
        XCTAssertEqual(r, .added)
    }

    func testAddTaskTimeoutReturnsCheckOnIPhone() async {
        let (model, _, queue, _) = await makeModel(habits: [])
        StubProtocol.handler = { _ in throw URLError(.timedOut) }
        let r = await model.addTask(title: "x")
        XCTAssertEqual(r, .checkOnIPhone)
        XCTAssertTrue(model.tasks.isEmpty)
        let pending = await queue.pending
        XCTAssertTrue(pending.isEmpty)
        XCTAssertEqual(StubProtocol.log.count, 1)
    }

    func testAddTaskOfflineReturnsOffline() async {
        let (model, _, queue, _) = await makeModel(habits: [])
        StubProtocol.handler = { _ in throw URLError(.notConnectedToInternet) }
        let r = await model.addTask(title: "x")
        XCTAssertEqual(r, .offline)
        XCTAssertTrue(model.tasks.isEmpty)
        let pending = await queue.pending
        XCTAssertTrue(pending.isEmpty)
    }

    func testToggleTaskRemovesAfterDone() async {
        let task = TaskItem(id: UUID(), title: "t", completed: false)
        let (model, _, _, _) = await makeModel(habits: [])
        model.tasks = [task]
        StubProtocol.handler = { _ in (200, "{}") }
        await model.toggleTask(task.id)
        XCTAssertEqual(model.tasks.count, 1)
        XCTAssertTrue(model.tasks[0].completed)
        StubProtocol.handler = { req in
            if req.path.hasPrefix("/v1/tasks/me") { return (200, "{\"items\":[]}") }
            return (200, "[]")
        }
        await model.refresh()
        XCTAssertTrue(model.tasks.isEmpty)
    }

    func testServerErrorOnToggleKeepsAndQueues() async {
        let h = habit()
        let (model, _, queue, _) = await makeModel(habits: [h])
        StubProtocol.handler = { _ in (503, "{}") }
        await model.toggleHabit(h.templateId)
        XCTAssertTrue(model.habits[0].isDone)
        let pending = await queue.pending
        XCTAssertEqual(pending.count, 1)
    }

    func testTaskServerErrorKeepsAndQueues() async {
        let (model, _, queue, _) = await makeModel(habits: [])
        let t = TaskItem(id: UUID(), title: "T", completed: false)
        model.tasks = [t]
        StubProtocol.handler = { _ in (500, "{}") }
        await model.toggleTask(t.id)
        XCTAssertTrue(model.tasks[0].completed)
        let pending = await queue.pending
        XCTAssertEqual(pending.count, 1)
    }

    func testTapAfterOfflineQueuedGoesThroughQueueInOrder() async {
        let h = habit(target: 1)
        let (model, _, queue, _) = await makeModel(habits: [h])
        StubProtocol.handler = { _ in throw URLError(.notConnectedToInternet) }
        await model.toggleHabit(h.templateId)
        XCTAssertTrue(model.habits[0].isDone)
        StubProtocol.log = []
        StubProtocol.handler = { _ in (200, "{}") }
        await model.toggleHabit(h.templateId)
        XCTAssertFalse(model.habits[0].isDone)
        let values = StubProtocol.log.compactMap { $0.body?["value"] as? Double }
        XCTAssertEqual(values, [1, 0])
        let pending = await queue.pending
        XCTAssertTrue(pending.isEmpty)
    }

    func testTaskTapAfterOfflineQueuedGoesThroughQueueInOrder() async {
        let (model, _, queue, _) = await makeModel(habits: [])
        let t = TaskItem(id: UUID(), title: "T", completed: false)
        model.tasks = [t]
        StubProtocol.handler = { _ in throw URLError(.notConnectedToInternet) }
        await model.toggleTask(t.id)
        StubProtocol.log = []
        StubProtocol.handler = { _ in (200, "{}") }
        await model.toggleTask(t.id)
        let values = StubProtocol.log.compactMap { $0.body?["completed"] as? Bool }
        XCTAssertEqual(values, [true, false])
        let pending = await queue.pending
        XCTAssertTrue(pending.isEmpty)
    }

    func testYesterdaySnapshotShowsHabitsNotDone() async {
        let (store, api) = makeKit()
        let queue = MutationQueue(fileURL: tempURL(), client: api)
        let url = tempURL()
        let h = habit(target: 1, value: 1)
        let yesterday = Date().addingTimeInterval(-86400 * 2)
        SnapshotStore.save(WatchSnapshot(habits: [h], tasks: [], goals: [], updatedAt: yesterday), to: url)
        let model = TodayModel(session: store, api: api, queue: queue, snapshotURL: url)
        XCTAssertEqual(model.habits.count, 1)
        XCTAssertFalse(model.habits[0].isDone)
        SnapshotStore.save(WatchSnapshot(habits: [h], tasks: [], goals: [], updatedAt: Date()), to: url)
        let model2 = TodayModel(session: store, api: api, queue: queue, snapshotURL: url)
        XCTAssertTrue(model2.habits[0].isDone)
    }
}
