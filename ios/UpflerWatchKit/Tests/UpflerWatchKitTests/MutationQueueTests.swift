import XCTest
@testable import UpflerWatchKit

final class MutationQueueTests: XCTestCase {
    func testQueueRetriesKeepSameRequestId() async {
        let (_, api) = makeKit()
        let q = MutationQueue(fileURL: tempURL(), client: api)
        let r = UUID()
        await q.enqueue(.habit(templateId: UUID(), value: 1, requestId: r))
        StubProtocol.handler = { _ in throw URLError(.notConnectedToInternet) }
        await q.flush()
        var p = await q.pending
        XCTAssertEqual(p.count, 1)
        StubProtocol.handler = { _ in throw URLError(.timedOut) }
        await q.flush()
        p = await q.pending
        XCTAssertEqual(p.count, 1)
        StubProtocol.handler = { _ in (200, "{}") }
        await q.flush()
        p = await q.pending
        XCTAssertTrue(p.isEmpty)
        let ids = StubProtocol.log.compactMap { $0.body?["client_request_id"] as? String }
        XCTAssertEqual(ids.count, 3)
        XCTAssertEqual(Set(ids), [r.uuidString])
    }

    func testQueuePersistsAcrossInstances() async {
        let (_, api) = makeKit()
        let url = tempURL()
        let q1 = MutationQueue(fileURL: url, client: api)
        let m = Mutation.focus(
            FocusSessionUpload(
                templateId: UUID(), plannedSeconds: 60, durationSeconds: 60, startedAt: Date(),
                endedAt: Date(), completed: true, logToHabit: true))
        let t = Mutation.task(id: UUID(), completed: true)
        await q1.enqueue(m)
        await q1.enqueue(t)
        let q2 = MutationQueue(fileURL: url, client: api)
        let p = await q2.pending
        XCTAssertEqual(p.count, 2)
        if case .focus(let s) = p[0], case .focus(let orig) = m {
            XCTAssertEqual(s.clientSessionId, orig.clientSessionId)
        } else {
            XCTFail("expected focus")
        }
        await q2.clear()
        let q3 = MutationQueue(fileURL: url, client: api)
        let empty = await q3.pending
        XCTAssertTrue(empty.isEmpty)
    }

    func testQueueDropsOnServer4xx() async {
        let (_, api) = makeKit()
        let q = MutationQueue(fileURL: tempURL(), client: api)
        await q.enqueue(.task(id: UUID(), completed: true))
        StubProtocol.handler = { _ in (500, "{}") }
        await q.flush()
        var p = await q.pending
        XCTAssertEqual(p.count, 1)
        StubProtocol.handler = { _ in (422, "{}") }
        await q.flush()
        p = await q.pending
        XCTAssertTrue(p.isEmpty)
    }

    func testQueueKeepsWhenSignedOut() async {
        let (_, api) = makeKit(signedIn: false)
        let q = MutationQueue(fileURL: tempURL(), client: api)
        await q.enqueue(.task(id: UUID(), completed: true))
        await q.flush()
        let p = await q.pending
        XCTAssertEqual(p.count, 1)
    }
}
