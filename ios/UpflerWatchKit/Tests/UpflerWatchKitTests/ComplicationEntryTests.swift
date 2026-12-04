import XCTest
@testable import UpflerWatchKit

final class ComplicationEntryTests: XCTestCase {
    func testComplicationEntryFromSnapshot() {
        let hs = [
            Habit(templateId: UUID(), name: "a", value: 1, targetValue: 1, streak: 12),
            Habit(templateId: UUID(), name: "b", value: 0, targetValue: 2, streak: 3),
            Habit(templateId: UUID(), name: "c", value: 2, targetValue: 2, streak: 1),
        ]
        let s = WatchSnapshot(habits: hs, tasks: [], goals: [], updatedAt: Date())
        XCTAssertEqual(
            ComplicationEntry(counts: ComplicationCounts(snapshot: s)),
            ComplicationEntry(streak: 12, done: 2, total: 3))
        XCTAssertEqual(ComplicationEntry(counts: nil), ComplicationEntry(streak: 0, done: 0, total: 0))
        XCTAssertEqual(ComplicationEntry(counts: nil).progress, 0)
        XCTAssertEqual(ComplicationEntry(streak: 1, done: 1, total: 4).progress, 0.25)
    }

    func testStaleDaySnapshotResetsDone() {
        let hs = [
            Habit(templateId: UUID(), name: "a", value: 1, targetValue: 1, streak: 5),
            Habit(templateId: UUID(), name: "b", value: 0, targetValue: 2, streak: 3),
        ]
        let now = Date()
        let yesterday = Calendar.current.date(byAdding: .day, value: -1, to: now)!
        let stale = WatchSnapshot(habits: hs, tasks: [], goals: [], updatedAt: yesterday)
        let fresh = WatchSnapshot(habits: hs, tasks: [], goals: [], updatedAt: now)
        XCTAssertEqual(
            ComplicationEntry(counts: ComplicationCounts(snapshot: stale), now: now),
            ComplicationEntry(streak: 5, done: 0, total: 2))
        XCTAssertEqual(
            ComplicationEntry(counts: ComplicationCounts(snapshot: fresh), now: now),
            ComplicationEntry(streak: 5, done: 1, total: 2))
    }

    func testCountsRoundTripThroughStore() {
        let url = tempURL()
        let counts = ComplicationCounts(streak: 3, done: 1, total: 2, updatedAt: Date())
        ComplicationStore.save(counts, to: url)
        let loaded = ComplicationStore.load(from: url)
        XCTAssertEqual(loaded?.streak, 3)
        XCTAssertEqual(loaded?.done, 1)
        XCTAssertEqual(loaded?.total, 2)
        XCTAssertNil(ComplicationStore.load(from: tempURL()))
    }

    func testProgressClampsToOne() {
        XCTAssertEqual(ComplicationEntry(streak: 1, done: 5, total: 3).progress, 1)
    }

    func testComplicationTextIsCountsOnly() {
        let some = ComplicationEntry(streak: 7, done: 2, total: 5)
        XCTAssertEqual(some.countText, "2/5")
        XCTAssertEqual(some.inlineText, "2/5 · 7d")
        XCTAssertEqual(some.detailText, "3 habits to go")
        XCTAssertEqual(some.accessibilityText, "Streak 7 days, 2 of 5 habits done")
        XCTAssertFalse(some.isAllDone)
        let one = ComplicationEntry(streak: 1, done: 3, total: 4)
        XCTAssertEqual(one.detailText, "1 habit to go")
        let done = ComplicationEntry(streak: 12, done: 4, total: 4)
        XCTAssertTrue(done.isAllDone)
        XCTAssertEqual(done.inlineText, "All done · 12d")
        XCTAssertEqual(done.detailText, "All habits done")
        let empty = ComplicationEntry(streak: 3, done: 0, total: 0)
        XCTAssertEqual(empty.countText, "—")
        XCTAssertEqual(empty.inlineText, "3-day streak")
        XCTAssertEqual(empty.detailText, "Nothing due today")
        XCTAssertEqual(ComplicationEntry(streak: 0, done: 0, total: 0).inlineText, "Upfler")
    }
}
