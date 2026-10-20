import XCTest
@testable import UpflerWatchKit

final class APIClientTests: XCTestCase {
    func testHabitsDecodesAndIsDone() async throws {
        let (_, api) = makeKit()
        let a = UUID(), b = UUID()
        StubProtocol.handler = { _ in
            (200, """
            [{"template_id":"\(a.uuidString)","name":"Read","value":1,"target_value":1,"streak":4,"unit_abbreviation":null,"target_type":"AT_LEAST"},
             {"template_id":"\(b.uuidString)","name":"Walk","value":0,"target_value":0,"streak":0,"unit_abbreviation":"km","target_type":"AT_LEAST"}]
            """)
        }
        let habits = try await api.habits()
        XCTAssertEqual(habits.count, 2)
        XCTAssertTrue(habits[0].isDone)
        XCTAssertFalse(habits[1].isDone)
        XCTAssertEqual(habits[0].streak, 4)
        XCTAssertEqual(habits[1].unitAbbreviation, "km")
        XCTAssertEqual(StubProtocol.log[0].auth, "Bearer A1")
        XCTAssertEqual(StubProtocol.log[0].path, "/v1/habits/me")
    }

    func testSetHabitSendsSetModeAndRequestId() async throws {
        let (_, api) = makeKit()
        let t = UUID(), r = UUID()
        StubProtocol.handler = { _ in (200, "{}") }
        try await api.setHabit(t, value: 1, requestId: r)
        let c = StubProtocol.log[0]
        XCTAssertEqual(c.method, "POST")
        XCTAssertEqual(c.path, "/v1/habits/logs")
        XCTAssertEqual(c.body?["template_id"] as? String, t.uuidString)
        XCTAssertEqual(c.body?["value"] as? Double, 1)
        XCTAssertEqual(c.body?["mode"] as? String, "SET")
        XCTAssertEqual(c.body?["client_request_id"] as? String, r.uuidString)
        XCTAssertEqual(c.body?.count, 5)
    }

    func testRefreshesOnceOn401ThenRetries() async throws {
        let (store, api) = makeKit()
        StubProtocol.handler = { c in
            if c.path.hasSuffix("/auth/refresh-token") {
                XCTAssertEqual(c.body?["refresh_token"] as? String, "R1")
                return (200, #"{"access_token":"A2","refresh_token":"R2"}"#)
            }
            return c.auth == "Bearer A2" ? (200, "[]") : (401, "{}")
        }
        let habits = try await api.habits()
        XCTAssertTrue(habits.isEmpty)
        XCTAssertEqual(StubProtocol.log.count, 3)
        XCTAssertEqual(StubProtocol.log[2].auth, "Bearer A2")
        XCTAssertEqual(store.credentials?.access, "A2")
        XCTAssertEqual(store.credentials?.refresh, "R2")
    }

    func testRefresh401SignsOut() async {
        let (store, api) = makeKit()
        nonisolated(unsafe) var fired = false
        store.onSignOut = { fired = true }
        StubProtocol.handler = { _ in (401, "{}") }
        do {
            _ = try await api.habits()
            XCTFail("expected throw")
        } catch {
            XCTAssertEqual(error as? APIError, .signedOut)
        }
        XCTAssertTrue(fired)
        XCTAssertNil(store.credentials)
    }

    func testSignedOutWithoutCredentials() async {
        let (_, api) = makeKit(signedIn: false)
        do {
            _ = try await api.goals()
            XCTFail("expected throw")
        } catch {
            XCTAssertEqual(error as? APIError, .signedOut)
        }
    }

    func testAddTaskTimeoutThrowsMaybeApplied() async {
        let (_, api) = makeKit()
        StubProtocol.handler = { _ in throw URLError(.timedOut) }
        do {
            _ = try await api.addTask(title: "x", endTime: Date())
            XCTFail("expected throw")
        } catch {
            XCTAssertEqual(error as? APIError, .maybeApplied)
        }
        StubProtocol.handler = { _ in throw URLError(.notConnectedToInternet) }
        do {
            _ = try await api.addTask(title: "x", endTime: Date())
            XCTFail("expected throw")
        } catch {
            XCTAssertEqual(error as? APIError, .offline)
        }
    }

    func testTasksAndGoalsDecodePagedItemsWithLooseDates() async throws {
        let (_, api) = makeKit()
        let id = UUID(), g = UUID()
        StubProtocol.handler = { c in
            if c.path.contains("/tasks/me") {
                return (200, """
                {"items":[{"id":"\(id.uuidString)","title":"T","completed":false,"end_time":"2026-10-20T23:59:59.123456"},
                {"id":"\(UUID().uuidString)","title":"U","completed":false,"end_time":"2026-10-20T23:59:59+05:30"},
                {"id":"\(UUID().uuidString)","title":"V","completed":false,"end_time":null}],"total":3,"page":1,"size":50,"pages":1}
                """)
            }
            return (200, #"{"items":[{"id":"\#(g.uuidString)","title":"G","description":null,"quote":"q"}],"total":1,"page":1,"size":50,"pages":1}"#)
        }
        let tasks = try await api.openTasks()
        XCTAssertEqual(tasks.count, 3)
        XCTAssertEqual(StubProtocol.log[0].path, "/v1/tasks/me?uncompleted_only=true")
        XCTAssertNotNil(tasks[0].endTime)
        XCTAssertNotNil(tasks[1].endTime)
        XCTAssertNil(tasks[2].endTime)
        let goals = try await api.goals()
        XCTAssertEqual(goals.first?.quote, "q")
    }

    func testAddTaskAndPatchAndFocus() async throws {
        let (_, api) = makeKit()
        let id = UUID()
        StubProtocol.handler = { c in
            if c.method == "POST", c.path.hasSuffix("/tasks") {
                return (200, #"{"id":"\#(id.uuidString)","title":"New","completed":false,"end_time":"2026-10-20T23:59:59Z"}"#)
            }
            if c.path.hasSuffix("/focus/settings") {
                return (200, #"{"focus_minutes":25,"auto_log":true,"default_template_id":null}"#)
            }
            return (200, "{}")
        }
        let t = try await api.addTask(title: "New", endTime: Date())
        XCTAssertEqual(t.id, id)
        XCTAssertEqual(StubProtocol.log[0].body?["title"] as? String, "New")
        XCTAssertNotNil(StubProtocol.log[0].body?["end_time"] as? String)
        try await api.setTask(id, completed: true)
        XCTAssertEqual(StubProtocol.log[1].method, "PATCH")
        XCTAssertEqual(StubProtocol.log[1].body?["completed"] as? Bool, true)
        let fs = try await api.focusSettings()
        XCTAssertEqual(fs.focusMinutes, 25)
        let s = FocusSessionUpload(
            templateId: nil, plannedSeconds: 1500, durationSeconds: 1500, startedAt: Date(),
            endedAt: Date(), completed: true, logToHabit: false)
        try await api.saveFocus(s)
        let b = StubProtocol.log.last?.body
        XCTAssertEqual(b?["kind"] as? String, "TIMER")
        XCTAssertEqual(b?["client_session_id"] as? String, s.clientSessionId.uuidString)
        XCTAssertEqual(b?["planned_seconds"] as? Int, 1500)
    }

    func testAddTaskUndecodable2xxIsMaybeApplied() async {
        let (_, api) = makeKit()
        StubProtocol.handler = { _ in (200, "not json") }
        do {
            _ = try await api.addTask(title: "x", endTime: Date())
            XCTFail("expected throw")
        } catch {
            XCTAssertEqual(error as? APIError, .maybeApplied)
        }
    }

    func testOfflineCodesMapToOffline() async {
        let (_, api) = makeKit()
        let codes: [URLError.Code] = [
            .notConnectedToInternet, .networkConnectionLost, .cannotConnectToHost,
            .cannotFindHost, .dataNotAllowed,
        ]
        for code in codes {
            StubProtocol.handler = { _ in throw URLError(code) }
            do {
                _ = try await api.habits()
                XCTFail("expected throw")
            } catch {
                XCTAssertEqual(error as? APIError, .offline, "\(code)")
            }
        }
    }

    func testCancelledRethrowsAsCancellation() async {
        let (_, api) = makeKit()
        StubProtocol.handler = { _ in throw URLError(.cancelled) }
        do {
            _ = try await api.habits()
            XCTFail("expected throw")
        } catch {
            XCTAssertTrue(error is CancellationError)
        }
    }

    func testSetTaskPathUsesLowercasedId() async throws {
        let (_, api) = makeKit()
        let id = UUID()
        StubProtocol.handler = { _ in (200, "{}") }
        try await api.setTask(id, completed: false)
        XCTAssertEqual(StubProtocol.log[0].path, "/v1/tasks/\(id.uuidString.lowercased())")
    }

    func testConcurrent401sRefreshOnce() async throws {
        let (store, api) = makeKit()
        StubProtocol.handler = { c in
            if c.path.hasSuffix("/auth/refresh-token") {
                Thread.sleep(forTimeInterval: 0.15)
                return (200, #"{"access_token":"A2","refresh_token":"R2"}"#)
            }
            return c.auth == "Bearer A2" ? (200, "[]") : (401, "{}")
        }
        async let a = api.habits()
        async let b = api.habits()
        _ = try await (a, b)
        let refreshes = StubProtocol.log.filter { $0.path.hasSuffix("/auth/refresh-token") }
        XCTAssertEqual(refreshes.count, 1)
        XCTAssertEqual(store.credentials?.access, "A2")
    }

    func testRefreshResultIgnoredWhenPhoneRotatedCredentials() async throws {
        let (store, api) = makeKit()
        StubProtocol.handler = { c in
            if c.path.hasSuffix("/auth/refresh-token") {
                store.apply(["access": "P2", "refresh": "PR2", "baseUrl": "https://api.test/v1"])
                return (200, #"{"access_token":"A2","refresh_token":"R2"}"#)
            }
            return c.auth == "Bearer P2" ? (200, "[]") : (401, "{}")
        }
        _ = try await api.habits()
        XCTAssertEqual(store.credentials?.access, "P2")
        XCTAssertEqual(store.credentials?.refresh, "PR2")
    }

    func testRefresh401IgnoredWhenPhoneRotatedCredentials() async throws {
        let (store, api) = makeKit()
        nonisolated(unsafe) var fired = false
        store.onSignOut = { fired = true }
        StubProtocol.handler = { c in
            if c.path.hasSuffix("/auth/refresh-token") {
                store.apply(["access": "P2", "refresh": "PR2", "baseUrl": "https://api.test/v1"])
                return (401, "{}")
            }
            return c.auth == "Bearer P2" ? (200, "[]") : (401, "{}")
        }
        _ = try await api.habits()
        XCTAssertFalse(fired)
        XCTAssertEqual(store.credentials?.access, "P2")
    }
}
