import XCTest

final class UpflerWatchTourTests: XCTestCase {
    private var app: XCUIApplication!

    override func setUpWithError() throws {
        continueAfterFailure = false
        app = XCUIApplication()
        app.launch()
    }

    private func shot(_ name: String) {
        let attachment = XCTAttachment(screenshot: XCUIScreen.main.screenshot())
        attachment.name = name
        attachment.lifetime = .keepAlways
        add(attachment)
    }

    private func page(_ title: String) {
        XCTAssertTrue(app.navigationBars[title].waitForExistence(timeout: 10) || app.staticTexts[title].waitForExistence(timeout: 2), title)
    }

    func testTour() throws {
        if app.staticTexts["Open Upfler on your iPhone to sign in"].waitForExistence(timeout: 5) {
            shot("00_signed_out")
            throw XCTSkip("Watch is not signed in")
        }

        let habitRows = app.buttons.matching(NSPredicate(format: "label CONTAINS[c] 'circle'"))
        XCTAssertTrue(app.buttons.firstMatch.waitForExistence(timeout: 15))
        sleep(2)
        shot("01_habits")
        let first = app.buttons.element(boundBy: 0)
        let before = first.label
        first.tap()
        sleep(2)
        shot("02_habit_toggled")
        app.buttons.element(boundBy: 0).tap()
        sleep(2)
        shot("03_habit_restored")
        XCTAssertEqual(app.buttons.element(boundBy: 0).label, before)
        _ = habitRows

        app.swipeUp()
        page("Tasks")
        sleep(2)
        shot("04_tasks")
        app.buttons["Add task"].tap()
        let field = app.textFields["New task"]
        XCTAssertTrue(field.waitForExistence(timeout: 5))
        field.tap()
        field.typeText("Watch tour task")
        shot("05_add_task_typed")
        if app.buttons["Continue"].exists { app.buttons["Continue"].tap() }
        if app.buttons["Done"].exists { app.buttons["Done"].tap() }
        app.buttons["Add"].tap()
        XCTAssertTrue(app.buttons.matching(NSPredicate(format: "label CONTAINS 'Watch tour task'")).firstMatch.waitForExistence(timeout: 10))
        shot("06_task_added")
        app.buttons.matching(NSPredicate(format: "label CONTAINS 'Watch tour task'")).firstMatch.tap()
        sleep(2)
        shot("07_task_completed")

        app.swipeUp()
        page("Goals")
        sleep(2)
        shot("08_goals")

        app.swipeUp()
        XCTAssertTrue(app.buttons["Start"].waitForExistence(timeout: 10))
        shot("09_focus_idle")
        app.buttons["Start"].tap()
        XCTAssertTrue(app.buttons["Stop"].waitForExistence(timeout: 10))
        sleep(3)
        shot("10_focus_running")
        app.buttons["Stop"].tap()
        XCTAssertTrue(app.buttons["Start"].waitForExistence(timeout: 10))
        sleep(2)
        shot("11_focus_stopped")
    }
}
