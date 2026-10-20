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
        XCTAssertEqual(ComplicationEntry(snapshot: s), ComplicationEntry(streak: 12, done: 2, total: 3))
        XCTAssertEqual(ComplicationEntry(snapshot: nil), ComplicationEntry(streak: 0, done: 0, total: 0))
        XCTAssertEqual(ComplicationEntry(snapshot: nil).progress, 0)
        XCTAssertEqual(ComplicationEntry(streak: 1, done: 1, total: 4).progress, 0.25)
    }
}
