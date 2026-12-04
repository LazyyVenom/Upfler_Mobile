import Foundation

public enum AddTaskResult: Sendable, Equatable {
    case added, offline, checkOnIPhone, invalid
}

public enum TodayHaptic: Sendable, Equatable {
    case click, success, celebrate, failure
}

public struct HabitUndo: Equatable, Sendable {
    public let id: UUID
    public let habitId: UUID
    public let name: String
    public let previous: Double
    public let completed: Bool
}

@MainActor
public final class TodayModel: ObservableObject {
    @Published public var habits: [Habit] = []
    @Published public var tasks: [TaskItem] = []
    @Published public var goals: [Goal] = []
    @Published public var isSignedIn: Bool
    @Published public private(set) var loaded = false
    @Published public private(set) var loadFailed = false
    @Published public private(set) var pendingSync = 0
    @Published public private(set) var pet: PetSummary?
    @Published public private(set) var isOffline = false
    @Published public private(set) var lastSyncedAt: Date?
    @Published public private(set) var undo: HabitUndo?

    private let session: SessionStore
    private let api: APIClient
    private let queue: MutationQueue
    private let snapshotURL: URL
    private let complicationURL: URL?
    private let reloadWidgets: () -> Void
    private let now: () -> Date
    private let haptic: (TodayHaptic) -> Void
    private var inFlightHabits: [UUID: Double] = [:]
    private var inFlightTasks: [UUID: Bool] = [:]
    private var refreshing = false

    public init(
        session: SessionStore, api: APIClient, queue: MutationQueue, snapshotURL: URL,
        complicationURL: URL? = nil, reloadWidgets: @escaping () -> Void = {}, now: @escaping () -> Date = { Date() },
        haptic: @escaping (TodayHaptic) -> Void = { _ in }
    ) {
        self.haptic = haptic
        self.now = now
        self.session = session
        self.api = api
        self.queue = queue
        self.snapshotURL = snapshotURL
        self.complicationURL = complicationURL
        self.reloadWidgets = reloadWidgets
        isSignedIn = session.credentials != nil
        if isSignedIn, let snap = SnapshotStore.load(from: snapshotURL) {
            let today = Calendar.current.isDate(snap.updatedAt, inSameDayAs: now())
            habits = today ? snap.habits : snap.habits.map { h in
                var h = h
                h.value = 0
                return h
            }
            tasks = snap.tasks
            goals = snap.goals
            pet = snap.pet
        }
        session.onSignOut = { [weak self] in
            Task { @MainActor in await self?.handleSignOut() }
        }
    }

    public var progress: DayProgress { DayProgress(habits: habits) }

    public var hasData: Bool { !habits.isEmpty || !tasks.isEmpty || !goals.isEmpty }

    public var reaction: PetReaction { PetReaction(progress: progress, pet: pet, now: now()) }

    public func sessionChanged() async {
        isSignedIn = session.credentials != nil
        if isSignedIn { await refresh() }
    }

    public func refresh() async {
        guard !refreshing else { return }
        refreshing = true
        defer { refreshing = false }
        guard session.credentials != nil else {
            isSignedIn = false
            return
        }
        isSignedIn = true
        await queue.flush()
        guard session.credentials != nil else {
            await handleSignOut()
            return
        }
        await refreshPending()
        async let h = try? api.habits()
        async let t = try? api.openTasks()
        async let g = try? api.goals()
        async let p = try? api.primaryPet()
        let (newHabits, newTasks, newGoals, newPet) = await (h, t, g, p)
        guard session.credentials != nil else {
            await handleSignOut()
            return
        }
        let reached = newHabits != nil || newTasks != nil || newGoals != nil
        defer {
            loaded = true
            isOffline = !reached
            if reached { lastSyncedAt = now() }
            loadFailed = !reached && !hasData
        }
        if let newPet { pet = newPet }
        let pending = await queue.pending
        pendingSync = pending.count
        if var fresh = newHabits {
            for case .habit(let id, let value, _, _) in pending {
                if let i = fresh.firstIndex(where: { $0.templateId == id }) {
                    fresh[i].value = value
                }
            }
            for (id, value) in inFlightHabits {
                if let i = fresh.firstIndex(where: { $0.templateId == id }) {
                    fresh[i].value = value
                }
            }
            habits = fresh
        }
        if var fresh = newTasks {
            for case .task(let id, let completed) in pending {
                if let i = fresh.firstIndex(where: { $0.id == id }) {
                    fresh[i].completed = completed
                }
            }
            for (id, completed) in inFlightTasks {
                if let i = fresh.firstIndex(where: { $0.id == id }) {
                    fresh[i].completed = completed
                }
            }
            tasks = fresh
        }
        if let newGoals { goals = newGoals }
        persist()
    }

    public func toggleHabit(_ id: UUID) async {
        guard let habit = habits.first(where: { $0.templateId == id }) else { return }
        let target: Double = habit.isDone ? 0 : (habit.targetValue > 0 ? habit.targetValue : 1)
        await setHabit(id, value: target)
    }

    public func setHabit(_ id: UUID, value: Double, recordUndo: Bool = true) async {
        guard inFlightHabits[id] == nil,
            let i = habits.firstIndex(where: { $0.templateId == id })
        else { return }
        let before = habits[i]
        let target = max(0, value)
        guard target != before.value else { return }
        habits[i].value = target
        let becameDone = !before.isDone && habits[i].isDone
        inFlightHabits[id] = target
        persist()
        if becameDone {
            haptic(progress.isAllDone ? .celebrate : .success)
        } else {
            haptic(.click)
        }
        let requestId = UUID()
        let day = APIClient.dayString(now())
        defer { inFlightHabits[id] = nil }
        let mutation = Mutation.habit(
            templateId: id, value: target, requestId: requestId, day: day)
        let applied: Bool
        if await queue.pending.contains(where: { $0.habitId == id }) {
            await queue.enqueue(mutation)
            await queue.flush()
            await refreshPending()
            applied = true
        } else {
            do {
                try await api.setHabit(id, value: target, requestId: requestId, day: day)
                isOffline = false
                applied = true
            } catch let e as APIError where Self.keepsOptimistic(e) {
                await queue.enqueue(mutation)
                await refreshPending()
                if e == .offline { isOffline = true }
                applied = true
            } catch {
                if let j = habits.firstIndex(where: { $0.templateId == id }) {
                    habits[j].value = before.value
                    persist()
                }
                applied = false
            }
        }
        guard applied else {
            haptic(.failure)
            return
        }
        if recordUndo {
            undo = HabitUndo(
                id: UUID(), habitId: id, name: before.name, previous: before.value,
                completed: becameDone)
        } else if undo?.habitId == id {
            undo = nil
        }
    }

    public func undoLast() async {
        guard let u = undo else { return }
        undo = nil
        await setHabit(u.habitId, value: u.previous, recordUndo: false)
    }

    public func dismissUndo(_ id: UUID) {
        if undo?.id == id { undo = nil }
    }

    public func toggleTask(_ id: UUID) async {
        guard inFlightTasks[id] == nil, let i = tasks.firstIndex(where: { $0.id == id })
        else { return }
        let before = tasks[i].completed
        let target = !before
        tasks[i].completed = target
        inFlightTasks[id] = target
        persist()
        haptic(target ? .success : .click)
        defer { inFlightTasks[id] = nil }
        if await queue.pending.contains(where: { $0.taskId == id }) {
            await queue.enqueue(.task(id: id, completed: target))
            await queue.flush()
            await refreshPending()
            return
        }
        do {
            try await api.setTask(id, completed: target)
            isOffline = false
        } catch let e as APIError where Self.keepsOptimistic(e) {
            await queue.enqueue(.task(id: id, completed: target))
            await refreshPending()
            if e == .offline { isOffline = true }
        } catch {
            if let j = tasks.firstIndex(where: { $0.id == id }) {
                tasks[j].completed = before
                persist()
            }
            haptic(.failure)
        }
    }

    public static let maxTitleLength = 200

    public func addTask(title: String) async -> AddTaskResult {
        let trimmed = title.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty, trimmed.count <= Self.maxTitleLength else { return .invalid }
        let end =
            Calendar.current.date(bySettingHour: 23, minute: 59, second: 59, of: now()) ?? now()
        do {
            let created = try await api.addTask(title: trimmed, endTime: end)
            tasks.insert(created, at: 0)
            isOffline = false
            persist()
            haptic(.success)
            return .added
        } catch APIError.offline {
            isOffline = true
            return .offline
        } catch {
            return .checkOnIPhone
        }
    }

    private func refreshPending() async {
        pendingSync = await queue.pending.count
    }

    private static func keepsOptimistic(_ e: APIError) -> Bool {
        switch e {
        case .offline, .maybeApplied: return true
        case .server(let code): return code == 0 || code >= 500
        case .signedOut: return false
        }
    }

    private func handleSignOut() async {
        habits = []
        tasks = []
        goals = []
        pet = nil
        undo = nil
        isOffline = false
        lastSyncedAt = nil
        pendingSync = 0
        loaded = false
        loadFailed = false
        isSignedIn = false
        try? FileManager.default.removeItem(at: snapshotURL)
        if let complicationURL { try? FileManager.default.removeItem(at: complicationURL) }
        await queue.clear()
        reloadWidgets()
    }

    private func persist() {
        let snapshot = WatchSnapshot(
            habits: habits, tasks: tasks, goals: goals, pet: pet, updatedAt: now())
        SnapshotStore.save(snapshot, to: snapshotURL)
        if let complicationURL {
            ComplicationStore.save(ComplicationCounts(snapshot: snapshot), to: complicationURL)
        }
        reloadWidgets()
    }
}
