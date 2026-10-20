import XCTest

final class UpflerWatchTourTests: XCTestCase {
    private var app: XCUIApplication!

    override func setUpWithError() throws {
        continueAfterFailure = false
        app = XCUIApplication()
        addUIInterruptionMonitor(withDescription: "notifications") { alert in
            let allow = alert.buttons["Allow"]
            if allow.exists {
                allow.tap()
                return true
            }
            return false
        }
        app.launch()
        for _ in 0..<2 {
            app.swipeDown()
            RunLoop.current.run(until: Date().addingTimeInterval(1))
        }
    }

    private func state(_ element: XCUIElement) -> String {
        "\(element.label)|\(element.value as? String ?? "")"
    }

    private func titleShown(_ title: String) -> Bool {
        app.navigationBars.staticTexts[title].exists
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
            if reveal == nil, titleShown(title) { break }
            app.swipeUp()
        }
        let shown = waitUntil(5) { self.titleShown(title) || reveal?.exists == true }
        XCTAssertTrue(shown, title)
        RunLoop.current.run(until: Date().addingTimeInterval(1.2))
    }

    private func uniqueTitle() -> String {
        let seconds = Int(Date().timeIntervalSince1970) % 1_000_000
        let letters = Array("abcdefghij")
        let suffix = String(String(seconds).map { letters[Int(String($0))!] })
        return "Tour \(suffix)"
    }

    func testTour() throws {
        let signedOut = app.staticTexts["Open Upfler on your iPhone to sign in"]
        let noHabits = app.staticTexts["No habits found"]
        let firstHabit = app.switches.firstMatch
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
        let before = state(app.switches.element(boundBy: 0))
        app.switches.element(boundBy: 0).tap()
        XCTAssertTrue(waitUntil(10) { self.state(self.app.switches.element(boundBy: 0)) != before }, "habit did not toggle")
        shot("02_habit_toggled")
        app.switches.element(boundBy: 0).tap()
        XCTAssertTrue(waitUntil(10) { self.state(self.app.switches.element(boundBy: 0)) == before }, "habit did not restore")
        shot("03_habit_restored")

        app.swipeUp()
        page("Tasks", reveal: app.buttons["Add task"])
        shot("04_tasks")
        app.buttons["Add task"].tap()
        RunLoop.current.run(until: Date().addingTimeInterval(1))
        let field = app.textFields.firstMatch
        XCTAssertTrue(field.waitForExistence(timeout: 5))
        shot("04a_add_task_empty")
        field.tap()
        RunLoop.current.run(until: Date().addingTimeInterval(3))
        if !app.keys.firstMatch.exists { field.tap() }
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
        if add.waitForExistence(timeout: 2), add.isEnabled { add.tap() }
        let created = app.switches.matching(NSPredicate(format: "label BEGINSWITH %@", title)).firstMatch
        _ = created.waitForExistence(timeout: 10)
        for _ in 0..<6 where !created.exists {
            app.swipeUp()
            _ = created.waitForExistence(timeout: 2)
        }
        XCTAssertTrue(created.exists, "task \(title) did not appear")
        shot("06_task_added")
        created.tap()
        XCTAssertTrue(app.buttons["Add task"].waitForExistence(timeout: 5) || titleShown("Tasks"))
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
        app.buttons["Pause"].tap()
        XCTAssertTrue(app.buttons["Resume"].waitForExistence(timeout: 10))
        shot("10a_focus_paused")
        app.buttons["Stop"].tap()
        XCTAssertTrue(app.buttons["Start"].waitForExistence(timeout: 10))
        XCTAssertTrue(app.staticTexts["Under 1 min — not saved"].waitForExistence(timeout: 5))
        shot("11_focus_stopped")
    }

    func testOfflineQueue() throws {
        let first = app.switches.firstMatch
        XCTAssertTrue(first.waitForExistence(timeout: 20))
        let before = state(first)
        first.tap()
        let hint = app.staticTexts["Will sync when connected"]
        guard hint.waitForExistence(timeout: 8) else {
            _ = waitUntil(10) { self.state(self.app.switches.firstMatch) != before }
            app.switches.firstMatch.tap()
            throw XCTSkip("backend reachable")
        }
        shot("12_habits_pending_sync")
        app.switches.firstMatch.tap()
        _ = waitUntil(10) { self.state(self.app.switches.firstMatch) == before }
    }

    func testFocusFinish() throws {
        XCTAssertTrue(app.switches.firstMatch.waitForExistence(timeout: 20))
        page("Focus", reveal: app.buttons["Start"])
        guard app.staticTexts["1 min"].waitForExistence(timeout: 5) else {
            throw XCTSkip("focus length is not 1 minute")
        }
        app.buttons["Start"].tap()
        let done = app.descendants(matching: .any)
            .matching(NSPredicate(format: "label == %@ AND value BEGINSWITH %@", "Focus timer", "Done"))
            .firstMatch
        XCTAssertTrue(done.waitForExistence(timeout: 90))
        shot("13_focus_done")
    }
}
