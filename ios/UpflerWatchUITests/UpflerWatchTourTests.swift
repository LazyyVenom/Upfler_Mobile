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

    private func page(_ title: String, reveal: XCUIElement? = nil) {
        for _ in 0..<15 {
            if let reveal, reveal.exists { break }
            if reveal == nil, app.navigationBars[title].exists { break }
            app.swipeUp()
        }
        sleep(2)
        XCTAssertTrue(app.navigationBars[title].exists || reveal?.exists == true, title)
    }

    func testTour() throws {
        if app.staticTexts["Open Upfler on your iPhone to sign in"].waitForExistence(timeout: 5) {
            shot("00_signed_out")
            throw XCTSkip("Watch is not signed in")
        }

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

        app.swipeUp()
        page("Tasks", reveal: app.buttons["Add task"])
        sleep(2)
        shot("04_tasks")
        app.buttons["Add task"].tap()
        let field = app.textFields["New task"]
        XCTAssertTrue(field.waitForExistence(timeout: 5))
        field.tap()
        sleep(2)
        var word = ""
        for ch in "Watch tour task" {
            if ch == " " {
                let literal = app.buttons.matching(NSPredicate(format: "label MATCHES %@", "[\\u201C\"]\(word)[\\u201D\"]")).firstMatch
                if literal.exists {
                    literal.tap()
                } else {
                    app.keys["space"].tap()
                }
                word = ""
                continue
            }
            let key = app.keys.matching(NSPredicate(format: "label ==[c] %@", String(ch))).firstMatch
            XCTAssertTrue(key.waitForExistence(timeout: 5), "key \(ch)")
            key.tap()
            word.append(ch)
        }
        shot("05_add_task_typed")
        app.buttons["Done"].tap()
        sleep(1)
        app.buttons["Add"].tap()
        sleep(3)
        let created = app.buttons.matching(NSPredicate(format: "label CONTAINS 'Watch tour task'")).firstMatch
        for _ in 0..<6 where !created.exists { app.swipeUp() }
        XCTAssertTrue(created.waitForExistence(timeout: 5))
        shot("06_task_added")
        created.tap()
        sleep(2)
        shot("07_task_completed")

        app.swipeUp()
        page("Goals")
        sleep(2)
        shot("08_goals")

        page("Focus", reveal: app.buttons["Start"])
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
