import XCTest
@testable import UpflerWatchKit

final class FocusLiveTests: XCTestCase {
    private let t0 = Date(timeIntervalSince1970: 2_000_000)

    private var utc: Calendar {
        var c = Calendar(identifier: .gregorian)
        c.timeZone = TimeZone(identifier: "UTC")!
        return c
    }

    private func running(end: Date, planned: Int = 1500, habit: String? = "Reading") -> FocusLive {
        FocusLive(
            state: .running, plannedSeconds: planned, endDate: end,
            remainingSeconds: Int(end.timeIntervalSince(t0)), habitName: habit)
    }

    func testSnapshotRoundTripsThroughStore() {
        let url = tempURL()
        let live = running(end: t0.addingTimeInterval(1500))
        FocusLiveStore.save(live, to: url)
        XCTAssertEqual(FocusLiveStore.load(from: url), live)
        let paused = FocusLive(
            state: .paused, plannedSeconds: 600, endDate: nil, remainingSeconds: 420, habitName: nil)
        FocusLiveStore.save(paused, to: url)
        XCTAssertEqual(FocusLiveStore.load(from: url), paused)
        FocusLiveStore.save(nil, to: url)
        XCTAssertNil(FocusLiveStore.load(from: url))
        XCTAssertFalse(FileManager.default.fileExists(atPath: url.path))
    }

    func testSnapshotFromTimer() {
        var timer = FocusTimer(plannedSeconds: 1500)
        XCTAssertNil(FocusLive(timer: timer, habitName: nil, at: t0))
        timer.start(at: t0)
        timer.pause(at: t0.addingTimeInterval(300))
        let paused = FocusLive(timer: timer, habitName: "Read", at: t0.addingTimeInterval(900))
        XCTAssertEqual(paused?.state, .paused)
        XCTAssertNil(paused?.endDate)
        XCTAssertEqual(paused?.remainingSeconds, 1200)
        XCTAssertEqual(paused?.progress ?? 0, 0.2, accuracy: 0.0001)
        timer.resume(at: t0.addingTimeInterval(900))
        let live = FocusLive(timer: timer, habitName: "Read", at: t0.addingTimeInterval(900))
        XCTAssertEqual(live?.state, .running)
        XCTAssertEqual(live?.endDate, t0.addingTimeInterval(2100))
        XCTAssertEqual(live?.startDate, t0.addingTimeInterval(600))
        XCTAssertEqual(live?.habitName, "Read")
    }

    func testIdleTimelineIsHabitsWithMidnightRollover() {
        let counts = ComplicationCounts(streak: 4, done: 1, total: 3, updatedAt: t0)
        let moments = WidgetTimeline.moments(focus: nil, counts: counts, now: t0, calendar: utc)
        XCTAssertEqual(moments.count, 2)
        XCTAssertEqual(moments[0].face, .habits(ComplicationEntry(streak: 4, done: 1, total: 3)))
        XCTAssertEqual(moments[0].score, 0)
        XCTAssertEqual(moments[1].face, .habits(ComplicationEntry(streak: 4, done: 0, total: 3)))
        XCTAssertEqual(utc.component(.hour, from: moments[1].date), 0)
    }

    func testRunningTimelineCountsDownThenDoneThenHabits() {
        let end = t0.addingTimeInterval(1500)
        let counts = ComplicationCounts(streak: 2, done: 0, total: 1, updatedAt: t0)
        let moments = WidgetTimeline.moments(
            focus: running(end: end), counts: counts, now: t0, calendar: utc)
        XCTAssertEqual(
            moments[0],
            WidgetMoment(
                date: t0, face: .running(start: t0, end: end, planned: 1500, habit: "Reading"),
                score: WidgetTimeline.runningScore, duration: 1500))
        XCTAssertEqual(
            moments[1],
            WidgetMoment(
                date: end, face: .finished(habit: "Reading"), score: WidgetTimeline.finishedScore,
                duration: WidgetTimeline.doneHold))
        XCTAssertEqual(moments[2].date, end.addingTimeInterval(WidgetTimeline.doneHold))
        XCTAssertEqual(moments[2].face, .habits(ComplicationEntry(streak: 2, done: 0, total: 1)))
        XCTAssertEqual(moments[2].score, 0)
        XCTAssertEqual(moments.count, 4)
        XCTAssertGreaterThan(moments[3].date, moments[2].date)
        XCTAssertEqual(WidgetTimeline.face(moments, at: t0.addingTimeInterval(1499))?.isFocus, true)
        XCTAssertEqual(WidgetTimeline.face(moments, at: end.addingTimeInterval(61))?.isFocus, false)
    }

    func testPausedTimelineHoldsFrozenTime() {
        let paused = FocusLive(
            state: .paused, plannedSeconds: 1500, endDate: nil, remainingSeconds: 700,
            habitName: nil)
        let moments = WidgetTimeline.moments(focus: paused, counts: nil, now: t0, calendar: utc)
        XCTAssertEqual(moments.count, 1)
        XCTAssertEqual(moments[0].face, .paused(remaining: 700, planned: 1500, habit: nil))
        XCTAssertEqual(moments[0].score, WidgetTimeline.pausedScore)
    }

    func testFinishedTimelineShowsDoneBriefly() {
        let done = FocusLive.finished(plannedSeconds: 1500, at: t0, habitName: "Reading")
        let soon = WidgetTimeline.moments(
            focus: done, counts: nil, now: t0.addingTimeInterval(20), calendar: utc)
        XCTAssertEqual(soon[0].face, .finished(habit: "Reading"))
        XCTAssertEqual(soon[0].duration, 40, accuracy: 0.001)
        XCTAssertEqual(soon[1].date, t0.addingTimeInterval(WidgetTimeline.doneHold))
        XCTAssertFalse(soon[1].face.isFocus)
        let later = WidgetTimeline.moments(
            focus: done, counts: nil, now: t0.addingTimeInterval(120), calendar: utc)
        XCTAssertFalse(later[0].face.isFocus)
    }

    func testStaleRunningSnapshotFallsBackToDoneThenHabits() {
        let live = running(end: t0)
        let justOver = WidgetTimeline.moments(
            focus: live, counts: nil, now: t0.addingTimeInterval(10), calendar: utc)
        XCTAssertEqual(justOver[0].face, .finished(habit: "Reading"))
        let longAgo = WidgetTimeline.moments(
            focus: live, counts: nil, now: t0.addingTimeInterval(3600), calendar: utc)
        XCTAssertFalse(longAgo[0].face.isFocus)
    }

    func testRelevantWindowCoversSession() {
        let end = t0.addingTimeInterval(1500)
        let w = WidgetTimeline.relevantWindow(focus: running(end: end), now: t0.addingTimeInterval(60))
        XCTAssertEqual(w?.start, t0)
        XCTAssertEqual(w?.end, end.addingTimeInterval(WidgetTimeline.doneHold))
        XCTAssertNil(WidgetTimeline.relevantWindow(focus: nil, now: t0))
        XCTAssertNil(
            WidgetTimeline.relevantWindow(focus: running(end: t0), now: t0.addingTimeInterval(3600)))
        let paused = FocusLive(
            state: .paused, plannedSeconds: 1500, endDate: nil, remainingSeconds: 700,
            habitName: nil)
        XCTAssertEqual(
            WidgetTimeline.relevantWindow(focus: paused, now: t0)?.duration,
            WidgetTimeline.pausedWindow)
    }

    func testFocusLinkIsRecognised() {
        XCTAssertTrue(WidgetLinks.isFocus(WidgetLinks.focus))
        XCTAssertFalse(WidgetLinks.isFocus(URL(string: "upfler-watch://habits")!))
        XCTAssertFalse(WidgetLinks.isFocus(URL(string: "https://focus")!))
    }
}

@MainActor
final class FocusPublishTests: XCTestCase {
    final class Clock: @unchecked Sendable { var date = Date(timeIntervalSince1970: 2_000_000) }
    final class Sink: @unchecked Sendable { var published: [FocusLive?] = [] }

    private func make(habit: UUID? = nil) -> (FocusModel, Clock, Sink) {
        let (_, api) = makeKit()
        let queue = MutationQueue(fileURL: tempURL(), client: api)
        let d = UserDefaults(suiteName: UUID().uuidString)!
        if let habit,
            let data = try? Coding.makeEncoder().encode(
                FocusSettings(focusMinutes: 25, autoLog: false, defaultTemplateId: habit))
        {
            d.set(data, forKey: "focus.settings")
        }
        let clock = Clock()
        let sink = Sink()
        let fx = FocusEffects(publish: { sink.published.append($0) })
        let m = FocusModel(
            api: api, queue: queue, defaults: d, effects: fx, now: { clock.date },
            habitName: { $0 == habit ? "Deep work" : nil })
        return (m, clock, sink)
    }

    func testLifecyclePublishesRunningPausedAndClear() async {
        let id = UUID()
        let (m, clock, sink) = make(habit: id)
        StubProtocol.handler = { _ in (200, "{}") }
        let t0 = clock.date
        m.start()
        XCTAssertEqual(sink.published.last??.state, .running)
        XCTAssertEqual(sink.published.last??.endDate, t0.addingTimeInterval(1500))
        XCTAssertEqual(sink.published.last??.habitName, "Deep work")
        clock.date.addTimeInterval(300)
        await m.pause()
        XCTAssertEqual(sink.published.last??.state, .paused)
        XCTAssertEqual(sink.published.last??.remainingSeconds, 1200)
        clock.date.addTimeInterval(100)
        m.resume()
        XCTAssertEqual(sink.published.last??.endDate, t0.addingTimeInterval(1600))
        clock.date.addTimeInterval(200)
        await m.stop()
        XCTAssertEqual(sink.published.count, 4)
        XCTAssertNil(sink.published.last!)
    }

    func testFinishPublishesDoneAtEndDate() async {
        let (m, clock, sink) = make()
        StubProtocol.handler = { _ in (200, "{}") }
        let t0 = clock.date
        m.start()
        clock.date.addTimeInterval(1600)
        await m.tick()
        XCTAssertEqual(
            sink.published.last!,
            FocusLive.finished(plannedSeconds: 1500, at: t0.addingTimeInterval(1500), habitName: nil))
    }

    func testResetClearsPublishedState() {
        let (m, _, sink) = make()
        m.start()
        m.reset()
        XCTAssertNil(sink.published.last!)
    }

    func testRelaunchRepublishesActiveSession() async {
        let (m, _, sink) = make()
        m.start()
        await m.resumeIfNeeded()
        XCTAssertEqual(sink.published.count, 2)
        XCTAssertEqual(sink.published.last??.state, .running)
    }
}
