import XCTest
@testable import UpflerWatchKit

final class DayProgressTests: XCTestCase {
    private func habit(_ value: Double, _ target: Double, streak: Int = 0, name: String = "H")
        -> Habit
    {
        Habit(templateId: UUID(), name: name, value: value, targetValue: target, streak: streak)
    }

    func testCountsAndFlags() {
        let p = DayProgress(habits: [habit(1, 1, streak: 4), habit(0, 1, streak: 9), habit(3, 8)])
        XCTAssertEqual(p.done, 1)
        XCTAssertEqual(p.total, 3)
        XCTAssertEqual(p.streak, 9)
        XCTAssertEqual(p.remaining, 2)
        XCTAssertEqual(p.fraction, 1.0 / 3.0, accuracy: 0.0001)
        XCTAssertFalse(p.isAllDone)
        XCTAssertFalse(p.isEmpty)
        XCTAssertEqual(p.headline, "2 to go")
    }

    func testAllDoneAndEmpty() {
        let done = DayProgress(habits: [habit(1, 1), habit(8, 8)])
        XCTAssertTrue(done.isAllDone)
        XCTAssertEqual(done.fraction, 1)
        XCTAssertEqual(done.headline, "All done")
        let empty = DayProgress(habits: [])
        XCTAssertTrue(empty.isEmpty)
        XCTAssertFalse(empty.isAllDone)
        XCTAssertEqual(empty.fraction, 0)
        XCTAssertEqual(empty.headline, "All clear")
    }

    func testClampsBadCounts() {
        let p = DayProgress(done: 9, total: 3, streak: -2)
        XCTAssertEqual(p.done, 3)
        XCTAssertEqual(p.streak, 0)
        XCTAssertTrue(p.isAllDone)
    }

    func testOrderedPutsPendingFirstAndKeepsOrder() {
        let a = habit(1, 1, name: "a")
        let b = habit(0, 1, name: "b")
        let c = habit(2, 2, name: "c")
        let d = habit(0, 3, name: "d")
        XCTAssertEqual(Habit.ordered([a, b, c, d]).map(\.name), ["b", "d", "a", "c"])
    }

    func testStepAndCrownRange() {
        XCTAssertEqual(habit(0, 1).step, 1)
        XCTAssertEqual(habit(0, 8).step, 1)
        XCTAssertEqual(habit(0, 30).step, 2)
        XCTAssertEqual(habit(0, 60).step, 5)
        XCTAssertEqual(habit(0, 2000).step, 200)
        XCTAssertEqual(habit(0, 10000).step, 1000)
        XCTAssertEqual(habit(0, 0).step, 1)
        XCTAssertEqual(habit(0, 8).crownRange, 0...20)
        XCTAssertEqual(habit(0, 2000).crownRange, 0...4000)
    }

    func testQuantityFractionAndText() {
        var h = habit(3, 8)
        h.unitAbbreviation = "gl"
        XCTAssertTrue(h.isQuantity)
        XCTAssertEqual(h.fraction, 0.375)
        XCTAssertEqual(h.progressText, "3/8 gl")
        XCTAssertEqual(habit(2.5, 5).progressText, "2.5/5")
        XCTAssertEqual(habit(12, 8).fraction, 1)
        XCTAssertFalse(habit(0, 1).isQuantity)
        XCTAssertEqual(habit(1, 0).fraction, 1)
    }

    func testTaskDue() {
        var cal = Calendar(identifier: .gregorian)
        cal.timeZone = TimeZone(identifier: "UTC")!
        let now = cal.date(from: DateComponents(year: 2026, month: 3, day: 10, hour: 12))!
        func task(_ end: Date?, completed: Bool = false) -> TaskItem {
            TaskItem(id: UUID(), title: "t", completed: completed, endTime: end)
        }
        let endOfDay = cal.date(from: DateComponents(year: 2026, month: 3, day: 10, hour: 23, minute: 59))!
        let evening = cal.date(from: DateComponents(year: 2026, month: 3, day: 10, hour: 18))!
        let morning = cal.date(from: DateComponents(year: 2026, month: 3, day: 10, hour: 9))!
        let yesterday = cal.date(from: DateComponents(year: 2026, month: 3, day: 9, hour: 18))!
        let tomorrow = cal.date(from: DateComponents(year: 2026, month: 3, day: 11, hour: 9))!
        XCTAssertEqual(task(nil).due(now: now, calendar: cal), TaskDue.none)
        XCTAssertEqual(task(endOfDay).due(now: now, calendar: cal), TaskDue.none)
        XCTAssertEqual(task(evening).due(now: now, calendar: cal), .today(evening))
        XCTAssertEqual(task(morning).due(now: now, calendar: cal), .overdue)
        XCTAssertEqual(task(yesterday).due(now: now, calendar: cal), .overdue)
        XCTAssertEqual(task(tomorrow).due(now: now, calendar: cal), .later(tomorrow))
        XCTAssertEqual(task(yesterday, completed: true).due(now: now, calendar: cal), TaskDue.none)
    }
}

final class PetTests: XCTestCase {
    private let now = Date(timeIntervalSince1970: 1_800_000_000)

    private func pet(vitality: Int = 60, wisdom: Int = 0, idleHours: Double = 1) -> PetSummary {
        PetSummary(
            speciesId: "kitty", nickname: "Mochi", level: 3, vitality: vitality,
            wisdomPoints: wisdom, lastInteractedAt: now.addingTimeInterval(-idleHours * 3600))
    }

    func testStageFromLevel() {
        XCTAssertEqual(PetStage(level: 1), .baby)
        XCTAssertEqual(PetStage(level: 9), .baby)
        XCTAssertEqual(PetStage(level: 10), .companion)
        XCTAssertEqual(PetStage(level: 24), .companion)
        XCTAssertEqual(PetStage(level: 25), .awakened)
    }

    func testBaseMoodMatchesPhoneRules() {
        XCTAssertEqual(pet(idleHours: 19).baseMood(now: now), .sleepy)
        XCTAssertEqual(pet(vitality: 20).baseMood(now: now), .hungry)
        XCTAssertEqual(pet(vitality: 90, wisdom: 1).baseMood(now: now), .ecstatic)
        XCTAssertEqual(pet(vitality: 90).baseMood(now: now), .content)
        let fresh = PetSummary(speciesId: "fox", nickname: "", unlockedAt: now.addingTimeInterval(-60))
        XCTAssertEqual(fresh.baseMood(now: now), .content)
    }

    func testReactionFollowsProgressThenPetMood() {
        let none = DayProgress(done: 0, total: 4, streak: 0)
        let half = DayProgress(done: 2, total: 4, streak: 0)
        let all = DayProgress(done: 4, total: 4, streak: 0)
        let empty = DayProgress(done: 0, total: 0, streak: 0)
        XCTAssertEqual(PetReaction(progress: all, pet: pet(idleHours: 30), now: now), .celebrating)
        XCTAssertEqual(PetReaction(progress: empty, pet: pet(vitality: 5), now: now), .happy)
        XCTAssertEqual(PetReaction(progress: half, pet: pet(vitality: 5), now: now), .happy)
        XCTAssertEqual(PetReaction(progress: none, pet: pet(idleHours: 30), now: now), .sleepy)
        XCTAssertEqual(PetReaction(progress: none, pet: pet(vitality: 5), now: now), .hungry)
        XCTAssertEqual(PetReaction(progress: none, pet: pet(vitality: 90, wisdom: 2), now: now), .happy)
        XCTAssertEqual(PetReaction(progress: none, pet: pet(), now: now), .content)
        XCTAssertEqual(PetReaction(progress: none, pet: nil, now: now), .content)
    }

    func testCaptions() {
        let empty = DayProgress(done: 0, total: 0, streak: 0)
        let some = DayProgress(done: 1, total: 2, streak: 0)
        XCTAssertEqual(PetReaction.celebrating.caption(for: "Mochi", progress: some), "Mochi is over the moon")
        XCTAssertEqual(PetReaction.happy.caption(for: "Mochi", progress: empty), "Mochi is chilling")
        XCTAssertEqual(PetReaction.sleepy.caption(for: "Mochi", progress: some), "Log a habit to wake Mochi")
        XCTAssertEqual(PetSummary(speciesId: "fox", nickname: "  ").displayName, "Your pet")
    }

    func testPrimaryPick() {
        let a = PetSummary(speciesId: "fox", nickname: "a", isPrimary: false)
        let b = PetSummary(speciesId: "owl", nickname: "b", isPrimary: true)
        XCTAssertEqual(PetSummary.primary(in: [a, b])?.nickname, "b")
        XCTAssertEqual(PetSummary.primary(in: [a])?.nickname, "a")
        XCTAssertNil(PetSummary.primary(in: []))
    }

    func testEverySpriteParsesInsideGrid() {
        XCTAssertEqual(PetArt.species, ["dragon", "fox", "kitty", "owl", "shiba", "tabby"])
        for species in PetArt.species {
            for stage in PetStage.allCases {
                let sprite = PetArt.sprite(species, stage: stage)
                XCTAssertFalse(sprite.runs.isEmpty, "\(species) \(stage)")
                XCTAssertFalse(sprite.eyes.isEmpty, "\(species) \(stage)")
                for run in sprite.runs {
                    XCTAssertGreaterThanOrEqual(run.x, 0)
                    XCTAssertLessThanOrEqual(run.x + run.w, 32)
                    XCTAssertLessThan(run.y, 32)
                }
                XCTAssertGreaterThan(sprite.shadow.w, 0)
            }
        }
    }

    func testPoseForReaction() {
        XCTAssertEqual(PetPose(.celebrating), .hop)
        XCTAssertEqual(PetPose(.happy), .smile)
        XCTAssertEqual(PetPose(.content), .idle)
        XCTAssertEqual(PetPose(.hungry), .idle)
        XCTAssertEqual(PetPose(.sleepy), .sleeping)
        XCTAssertEqual(PetPose.hop.frameCount, 4)
        XCTAssertEqual(PetPose.idle.frameCount, 2)
    }

    func testUnknownSpeciesFallsBackToFox() {
        XCTAssertEqual(PetArt.palette("unicorn"), PetArt.palette("fox"))
        XCTAssertEqual(
            PetArt.sprite("unicorn", stage: .baby).runs, PetArt.sprite("fox", stage: .baby).runs)
    }

    func testSpriteRunsMergeRepeatedPixels() {
        let s = PetSprite(
            rows: ["..ooo.bb", "pp.u...."], inks: ["b": 0xFF112233], eyes: [], legY: 1,
            mouth: PetPoint(x: 0, y: 0), crown: PetPoint(x: 0, y: 0), shadow: PetSpan(x: 0, y: 2, w: 3))
        XCTAssertEqual(
            s.runs,
            [
                PetRun(x: 2, y: 0, w: 3, fill: .tone(.dark)),
                PetRun(x: 6, y: 0, w: 2, fill: .ink(0xFF112233)),
                PetRun(x: 0, y: 1, w: 2, fill: .tone(.primary)),
                PetRun(x: 3, y: 1, w: 1, fill: .tone(.aura)),
            ])
    }
}

@MainActor
final class WatchExperienceModelTests: XCTestCase {
    private func makeModel(habits: [Habit] = [], snapshotURL: URL = tempURL()) -> (
        TodayModel, MutationQueue, SessionStore
    ) {
        let (store, api) = makeKit()
        let queue = MutationQueue(fileURL: tempURL(), client: api)
        let model = TodayModel(session: store, api: api, queue: queue, snapshotURL: snapshotURL)
        model.habits = habits
        return (model, queue, store)
    }

    private func habit(target: Double = 1, value: Double = 0, name: String = "Read") -> Habit {
        Habit(templateId: UUID(), name: name, value: value, targetValue: target, streak: 3)
    }

    private static let petsJSON = """
        {"pets":[{"id":"1","species_id":"owl","nickname":"Hoot","is_primary":false,"level":3,"vitality":50,"unlocked_at":"2026-01-01T00:00:00Z"},
        {"id":"2","species_id":"dragon","nickname":"Ember","is_primary":true,"level":12,"vitality":85,"wisdom_points":4,"last_interacted_at":"2026-12-01T10:00:00Z","unlocked_at":"2026-01-01T00:00:00Z"}],
        "treats":3,"visited_today":false}
        """

    func testRefreshLoadsPrimaryPetAndPersistsIt() async {
        let url = tempURL()
        let (model, _, store) = makeModel(snapshotURL: url)
        let pets = Self.petsJSON
        StubProtocol.handler = { c in
            if c.path.hasPrefix("/v1/pets/me") { return (200, pets) }
            if c.path.hasPrefix("/v1/habits/me") { return (200, "[]") }
            return (200, "{\"items\":[]}")
        }
        await model.refresh()
        XCTAssertEqual(model.pet?.nickname, "Ember")
        XCTAssertEqual(model.pet?.speciesId, "dragon")
        XCTAssertEqual(model.pet?.stage, .companion)
        XCTAssertNotNil(model.pet?.lastInteractedAt)
        XCTAssertEqual(SnapshotStore.load(from: url)?.pet, model.pet)

        let api = APIClient(session: store)
        let reloaded = TodayModel(
            session: store, api: api, queue: MutationQueue(fileURL: tempURL(), client: api),
            snapshotURL: url)
        XCTAssertEqual(reloaded.pet?.nickname, "Ember")
    }

    func testPetKeptWhenPetsFetchFailsAndClearedOnSignOut() async {
        let (model, _, store) = makeModel()
        let pets = Self.petsJSON
        StubProtocol.handler = { c in
            if c.path.hasPrefix("/v1/pets/me") { return (200, pets) }
            return (200, "[]")
        }
        await model.refresh()
        XCTAssertNotNil(model.pet)
        StubProtocol.handler = { c in
            if c.path.hasPrefix("/v1/pets/me") { return (500, "{}") }
            return (200, "[]")
        }
        await model.refresh()
        XCTAssertEqual(model.pet?.nickname, "Ember")
        store.signOut()
        for _ in 0..<100 where model.pet != nil {
            try? await Task.sleep(nanoseconds: 5_000_000)
        }
        XCTAssertNil(model.pet)
    }

    func testNoPetsMeansNoPet() async {
        let (model, _, _) = makeModel()
        StubProtocol.handler = { c in
            if c.path.hasPrefix("/v1/pets/me") { return (200, "{\"pets\":[],\"treats\":0}") }
            return (200, "[]")
        }
        await model.refresh()
        XCTAssertNil(model.pet)
    }

    func testOfflineRefreshKeepsCacheAndFlagsOffline() async {
        let (model, _, _) = makeModel(habits: [habit()])
        StubProtocol.handler = { _ in throw URLError(.notConnectedToInternet) }
        await model.refresh()
        XCTAssertTrue(model.isOffline)
        XCTAssertFalse(model.loadFailed)
        XCTAssertNil(model.lastSyncedAt)
        XCTAssertEqual(model.habits.count, 1)
        StubProtocol.handler = { _ in (200, "[]") }
        await model.refresh()
        XCTAssertFalse(model.isOffline)
        XCTAssertNotNil(model.lastSyncedAt)
    }

    func testOfflineToggleQueuesAndFlagsThenOnlineClears() async {
        let a = habit()
        let b = habit()
        let (model, queue, _) = makeModel(habits: [a, b])
        StubProtocol.handler = { _ in throw URLError(.notConnectedToInternet) }
        await model.toggleHabit(a.templateId)
        XCTAssertTrue(model.isOffline)
        XCTAssertTrue(model.habits[0].isDone)
        var pending = await queue.pending
        XCTAssertEqual(pending.count, 1)
        StubProtocol.handler = { _ in (200, "{}") }
        await model.toggleHabit(b.templateId)
        XCTAssertFalse(model.isOffline)
        pending = await queue.pending
        XCTAssertEqual(pending.count, 1)
        await model.refresh()
        pending = await queue.pending
        XCTAssertTrue(pending.isEmpty)
        XCTAssertEqual(model.pendingSync, 0)
    }

    func testUndoRevertsLastToggle() async {
        let h = habit()
        let (model, _, _) = makeModel(habits: [h])
        StubProtocol.handler = { _ in (200, "{}") }
        await model.toggleHabit(h.templateId)
        XCTAssertEqual(model.undo?.habitId, h.templateId)
        XCTAssertEqual(model.undo?.name, "Read")
        XCTAssertEqual(model.undo?.completed, true)
        await model.undoLast()
        XCTAssertNil(model.undo)
        XCTAssertFalse(model.habits[0].isDone)
        let posts = StubProtocol.log.filter { $0.method == "POST" }
        XCTAssertEqual(posts.map { $0.body?["value"] as? Double }, [1, 0])
        XCTAssertNotEqual(
            posts[0].body?["client_request_id"] as? String,
            posts[1].body?["client_request_id"] as? String)
    }

    func testUndoWhileOfflineQueuesRevertInOrder() async {
        let h = habit()
        let (model, queue, _) = makeModel(habits: [h])
        StubProtocol.handler = { _ in throw URLError(.notConnectedToInternet) }
        await model.toggleHabit(h.templateId)
        await model.undoLast()
        XCTAssertFalse(model.habits[0].isDone)
        let pending = await queue.pending
        XCTAssertEqual(pending.count, 2)
        if case .habit(_, let value, _, _) = pending[1] {
            XCTAssertEqual(value, 0)
        } else {
            XCTFail("expected habit mutation")
        }
    }

    func testUndoNotOfferedAfterRollbackAndDismissMatchesId() async {
        let h = habit()
        let (model, _, _) = makeModel(habits: [h])
        StubProtocol.handler = { _ in (422, "{}") }
        await model.toggleHabit(h.templateId)
        XCTAssertNil(model.undo)
        StubProtocol.handler = { _ in (200, "{}") }
        await model.toggleHabit(h.templateId)
        let undo = model.undo!
        model.dismissUndo(UUID())
        XCTAssertEqual(model.undo, undo)
        model.dismissUndo(undo.id)
        XCTAssertNil(model.undo)
        await model.undoLast()
        XCTAssertTrue(model.habits[0].isDone)
    }

    func testSetHabitQuantityValue() async {
        let h = habit(target: 8)
        let (model, _, _) = makeModel(habits: [h])
        StubProtocol.handler = { _ in (200, "{}") }
        await model.setHabit(h.templateId, value: 3)
        XCTAssertEqual(model.habits[0].value, 3)
        XCTAssertFalse(model.habits[0].isDone)
        XCTAssertEqual(model.undo?.completed, false)
        XCTAssertEqual(model.undo?.previous, 0)
        await model.setHabit(h.templateId, value: 3)
        XCTAssertEqual(StubProtocol.log.count, 1)
        await model.setHabit(h.templateId, value: -4)
        XCTAssertEqual(model.habits[0].value, 0)
        XCTAssertEqual(StubProtocol.log.last?.body?["value"] as? Double, 0)
        await model.setHabit(h.templateId, value: 8)
        XCTAssertTrue(model.habits[0].isDone)
        XCTAssertTrue(model.progress.isAllDone)
        XCTAssertEqual(model.reaction, .celebrating)
    }
}
