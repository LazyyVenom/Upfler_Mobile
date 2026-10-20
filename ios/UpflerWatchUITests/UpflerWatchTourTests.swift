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

    private func waitUntil(_ timeout: TimeInterval, _ condition: () -> Bool) -> Bool {
        let end = Date().addingTimeInterval(timeout)
        while Date() < end {
            if condition() { return true }
            RunLoop.current.run(until: Date().addingTimeInterval(0.25))
        }
        return condition()
    }

    private func page(_ title: String, reveal: XCUIElement? = nil) {
        for _ in 0..<15 {
            if let reveal, reveal.exists { break }
            if reveal == nil, app.navigationBars[title].exists { break }
            app.swipeUp()
        }
        let shown = waitUntil(5) { self.app.navigationBars[title].exists || reveal?.exists == true }
        XCTAssertTrue(shown, title)
    }

    private func uniqueTitle() -> String {
        let seconds = Int(Date().timeIntervalSince1970) % 1_000_000
        let letters = Array("abcdefghij")
        let suffix = String(String(seconds).map { letters[Int(String($0))!] })
        return "Tour \(suffix)"
    }

    func testTour() throws {
        let signedOut = app.staticTexts["Open Upfler on your iPhone to sign in"]
        let noHabits = app.staticTexts["No habits yet"]
        let firstHabit = app.buttons.firstMatch
        let decided = waitUntil(20) { signedOut.exists || noHabits.exists || firstHabit.exists }
        XCTAssertTrue(decided, "Neither the signed-out screen nor the habits list appeared")
        if signedOut.exists {
            shot("00_signed_out")
            throw XCTSkip("Watch is not signed in")
        }
        if noHabits.exists {
            throw XCTSkip("no habits")
        }

        shot("01_habits")
        let before = app.buttons.element(boundBy: 0).label
        app.buttons.element(boundBy: 0).tap()
        XCTAssertTrue(waitUntil(10) { self.app.buttons.element(boundBy: 0).label != before }, "habit did not toggle")
        shot("02_habit_toggled")
        app.buttons.element(boundBy: 0).tap()
        XCTAssertTrue(waitUntil(10) { self.app.buttons.element(boundBy: 0).label == before }, "habit did not restore")
        shot("03_habit_restored")

        app.swipeUp()
        page("Tasks", reveal: app.buttons["Add task"])
        shot("04_tasks")
        app.buttons["Add task"].tap()
        let field = app.textFields["New task"]
        XCTAssertTrue(field.waitForExistence(timeout: 5))
        field.tap()
        XCTAssertTrue(app.keys.firstMatch.waitForExistence(timeout: 10))
        let title = uniqueTitle()
        var word = ""
        for ch in title {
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
        let lastLiteral = app.buttons.matching(NSPredicate(format: "label MATCHES %@", "[\\u201C\"]\(word)[\\u201D\"]")).firstMatch
        if lastLiteral.waitForExistence(timeout: 2) { lastLiteral.tap() }
        shot("05_add_task_typed")
        app.buttons["Done"].tap()
        let add = app.buttons["Add"]
        XCTAssertTrue(add.waitForExistence(timeout: 5))
        XCTAssertTrue(waitUntil(5) { add.isEnabled })
        add.tap()
        let created = app.buttons.matching(NSPredicate(format: "label BEGINSWITH %@", title)).firstMatch
        _ = created.waitForExistence(timeout: 10)
        for _ in 0..<6 where !created.exists {
            app.swipeUp()
            _ = created.waitForExistence(timeout: 2)
        }
        XCTAssertTrue(created.exists, "task \(title) did not appear")
        shot("06_task_added")
        created.tap()
        XCTAssertTrue(app.buttons["Add task"].waitForExistence(timeout: 5) || app.navigationBars["Tasks"].exists)
        shot("07_task_completed")

        app.swipeUp()
        page("Goals")
        shot("08_goals")

        page("Focus", reveal: app.buttons["Start"])
        XCTAssertTrue(app.buttons["Start"].waitForExistence(timeout: 10))
        shot("09_focus_idle")
        app.buttons["Start"].tap()
        XCTAssertTrue(app.buttons["Stop"].waitForExistence(timeout: 10))
        shot("10_focus_running")
        app.buttons["Stop"].tap()
        XCTAssertTrue(app.buttons["Start"].waitForExistence(timeout: 10))
        shot("11_focus_stopped")
    }
}
