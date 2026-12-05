import XCTest
@testable import UpflerWatchKit

final class FocusTimerTests: XCTestCase {
    let t0 = Date(timeIntervalSince1970: 1_000_000)
    let settings = FocusSettings(focusMinutes: 25, autoLog: true, defaultTemplateId: UUID())

    func testRemainingDerivedFromClock() {
        var t = FocusTimer(plannedSeconds: 1500)
        t.start(at: t0)
        XCTAssertEqual(t.remaining(at: t0.addingTimeInterval(600)), 900)
        XCTAssertFalse(t.isFinished(at: t0.addingTimeInterval(1499)))
        XCTAssertTrue(t.isFinished(at: t0.addingTimeInterval(1500)))
    }

    func testPauseFreezesRemaining() {
        var t = FocusTimer(plannedSeconds: 1500)
        t.start(at: t0)
        t.pause(at: t0.addingTimeInterval(300))
        XCTAssertEqual(t.remaining(at: t0.addingTimeInterval(5000)), 1200)
        t.resume(at: t0.addingTimeInterval(5000))
        XCTAssertEqual(t.remaining(at: t0.addingTimeInterval(5100)), 1100)
    }

    func testUploadCompletedUsesPlanned() {
        var t = FocusTimer(plannedSeconds: 1500)
        t.start(at: t0)
        let end = t0.addingTimeInterval(1500)
        let u = t.upload(endedAt: end, finished: true, settings: settings, sessionId: UUID())
        XCTAssertEqual(u?.durationSeconds, 1500)
        XCTAssertEqual(u?.plannedSeconds, 1500)
        XCTAssertEqual(u?.completed, true)
        XCTAssertEqual(u?.startedAt, t0)
    }

    func testEarlyStopUnder60sNoUpload() {
        var t = FocusTimer(plannedSeconds: 1500)
        t.start(at: t0)
        XCTAssertNil(
            t.upload(
                endedAt: t0.addingTimeInterval(59), finished: false, settings: settings,
                sessionId: UUID()))
    }

    func testEarlyStopMatchesPhonePayload() {
        var t = FocusTimer(plannedSeconds: 1500)
        t.start(at: t0)
        let end = t0.addingTimeInterval(90)
        let u = t.upload(endedAt: end, finished: false, settings: settings, sessionId: UUID())
        XCTAssertEqual(u?.durationSeconds, 90)
        XCTAssertEqual(u?.plannedSeconds, 1500)
        XCTAssertEqual(u?.completed, true)
        XCTAssertEqual(u?.endedAt, end)
        XCTAssertEqual(u?.startedAt, t0)
    }

    func testEarlyStopAfterPauseStartsAtEndMinusFocusedTime() {
        var t = FocusTimer(plannedSeconds: 1500)
        t.start(at: t0)
        t.pause(at: t0.addingTimeInterval(100))
        t.resume(at: t0.addingTimeInterval(1100))
        let end = t0.addingTimeInterval(1150)
        let u = t.upload(endedAt: end, finished: false, settings: settings, sessionId: UUID())
        XCTAssertEqual(u?.durationSeconds, 150)
        XCTAssertEqual(u?.completed, true)
        XCTAssertEqual(u?.startedAt, end.addingTimeInterval(-150))
    }

    func testEarlyStopAtExactlyOneMinuteSaves() {
        var t = FocusTimer(plannedSeconds: 1500)
        t.start(at: t0)
        let u = t.upload(
            endedAt: t0.addingTimeInterval(60), finished: false, settings: settings,
            sessionId: UUID())
        XCTAssertEqual(u?.durationSeconds, 60)
    }

    func testUploadUsesSettingsAutoLogAndTemplate() {
        var t = FocusTimer(plannedSeconds: 1500)
        t.start(at: t0)
        let id = UUID()
        let u = t.upload(
            endedAt: t0.addingTimeInterval(120), finished: false, settings: settings,
            sessionId: id)
        XCTAssertEqual(u?.logToHabit, true)
        XCTAssertEqual(u?.templateId, settings.defaultTemplateId)
        XCTAssertEqual(u?.clientSessionId, id)
        XCTAssertEqual(u?.kind, "TIMER")
        XCTAssertEqual(u?.mode, "FOCUS")
    }
}
