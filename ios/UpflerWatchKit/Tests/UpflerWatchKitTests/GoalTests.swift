import XCTest
@testable import UpflerWatchKit

final class GoalTests: XCTestCase {
    private func goal(description: String? = nil, quote: String? = nil) -> Goal {
        Goal(id: UUID(), title: "Read more", description: description, quote: quote)
    }

    func testGoalCardTextPrefersQuote() {
        XCTAssertEqual(
            goal(description: "Read 20 pages", quote: "Small steps").reminderText, "Small steps")
    }

    func testReminderTextFallsBackToDescription() {
        XCTAssertEqual(goal(description: "Read 20 pages").reminderText, "Read 20 pages")
        XCTAssertEqual(goal(description: "Read 20 pages", quote: nil).reminderText, "Read 20 pages")
    }

    func testReminderTextIsNilWhenBothMissing() {
        XCTAssertNil(goal().reminderText)
    }

    func testEmptyQuoteCountsAsMissing() {
        XCTAssertEqual(goal(description: "Read 20 pages", quote: "").reminderText, "Read 20 pages")
        XCTAssertNil(goal(description: nil, quote: "").reminderText)
    }

    func testBlankQuoteCountsAsMissing() {
        XCTAssertEqual(
            goal(description: "Read 20 pages", quote: "  \n ").reminderText, "Read 20 pages")
    }

    func testEmptyDescriptionIsNilWhenNoQuote() {
        XCTAssertNil(goal(description: "", quote: nil).reminderText)
        XCTAssertNil(goal(description: "   ", quote: "").reminderText)
    }

    func testReminderTextIsTrimmed() {
        XCTAssertEqual(goal(quote: "  Small steps \n").reminderText, "Small steps")
        XCTAssertEqual(goal(description: "\tRead 20 pages  ").reminderText, "Read 20 pages")
    }
}
