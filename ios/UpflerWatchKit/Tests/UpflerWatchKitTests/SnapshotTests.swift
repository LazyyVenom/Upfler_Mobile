import XCTest
@testable import UpflerWatchKit

final class SnapshotTests: XCTestCase {
    func testSnapshotBestStreakAndDoneCount() {
        let hs = [
            Habit(templateId: UUID(), name: "a", value: 1, targetValue: 1, streak: 3),
            Habit(templateId: UUID(), name: "b", value: 0, targetValue: 2, streak: 9),
            Habit(templateId: UUID(), name: "c", value: 2, targetValue: 0, streak: 1),
        ]
        let s = WatchSnapshot(habits: hs, tasks: [], goals: [], updatedAt: Date())
        XCTAssertEqual(s.bestStreak, 9)
        XCTAssertEqual(s.doneCount, 2)
        XCTAssertEqual(WatchSnapshot(habits: [], tasks: [], goals: [], updatedAt: Date()).bestStreak, 0)
    }

    func testSnapshotRoundTrips() {
        let url = tempURL()
        let s = WatchSnapshot(
            habits: [Habit(templateId: UUID(), name: "a", value: 1, targetValue: 1, streak: 3, unitAbbreviation: "x")],
            tasks: [TaskItem(id: UUID(), title: "t", completed: false, endTime: Date(timeIntervalSince1970: 1_800_000_000))],
            goals: [Goal(id: UUID(), title: "g")], updatedAt: Date(timeIntervalSince1970: 1_800_000_000))
        SnapshotStore.save(s, to: url)
        XCTAssertEqual(SnapshotStore.load(from: url), s)
        XCTAssertNil(SnapshotStore.load(from: url.appendingPathExtension("none")))
    }
}
