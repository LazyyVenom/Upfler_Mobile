import Foundation

public enum AddTaskResult: Sendable, Equatable {
    case added, offline, checkOnIPhone, invalid
}

public enum TodayHaptic: Sendable, Equatable {
    case click, failure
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
        }
        session.onSignOut = { [weak self] in
            Task { @MainActor in await self?.handleSignOut() }
        }
    }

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
        let (newHabits, newTasks, newGoals) = await (h, t, g)
        guard session.credentials != nil else {
            await handleSignOut()
            return
        }
        defer {
            loaded = true
            loadFailed =
                newHabits == nil && newTasks == nil && newGoals == nil && habits.isEmpty
                && tasks.isEmpty && goals.isEmpty
        }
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
        guard inFlightHabits[id] == nil,
            let i = habits.firstIndex(where: { $0.templateId == id })
        else { return }
        let before = habits[i]
        let target: Double = before.isDone ? 0 : (before.targetValue > 0 ? before.targetValue : 1)
        habits[i].value = target
        inFlightHabits[id] = target
        persist()
        let requestId = UUID()
        let day = APIClient.dayString(now())
        defer { inFlightHabits[id] = nil }
        let mutation = Mutation.habit(
            templateId: id, value: target, requestId: requestId, day: day)
        if await queue.pending.contains(where: { $0.habitId == id }) {
            await queue.enqueue(mutation)
            await queue.flush()
            await refreshPending()
            haptic(.click)
            return
        }
        do {
            try await api.setHabit(id, value: target, requestId: requestId, day: day)
            haptic(.click)
        } catch let e as APIError where Self.keepsOptimistic(e) {
            await queue.enqueue(mutation)
            await refreshPending()
            haptic(.click)
        } catch {
            if let j = habits.firstIndex(where: { $0.templateId == id }) {
                habits[j].value = before.value
                persist()
            }
            haptic(.failure)
        }
    }

    public func toggleTask(_ id: UUID) async {
        guard inFlightTasks[id] == nil, let i = tasks.firstIndex(where: { $0.id == id })
        else { return }
        let before = tasks[i].completed
        let target = !before
        tasks[i].completed = target
        inFlightTasks[id] = target
        persist()
        defer { inFlightTasks[id] = nil }
        if await queue.pending.contains(where: { $0.taskId == id }) {
            await queue.enqueue(.task(id: id, completed: target))
            await queue.flush()
            await refreshPending()
            haptic(.click)
            return
        }
        do {
            try await api.setTask(id, completed: target)
            haptic(.click)
        } catch let e as APIError where Self.keepsOptimistic(e) {
            await queue.enqueue(.task(id: id, completed: target))
            await refreshPending()
            haptic(.click)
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
            persist()
            return .added
        } catch APIError.offline {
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
        let snapshot = WatchSnapshot(habits: habits, tasks: tasks, goals: goals, updatedAt: Date())
        SnapshotStore.save(snapshot, to: snapshotURL)
        if let complicationURL {
            ComplicationStore.save(ComplicationCounts(snapshot: snapshot), to: complicationURL)
        }
        reloadWidgets()
    }
}
