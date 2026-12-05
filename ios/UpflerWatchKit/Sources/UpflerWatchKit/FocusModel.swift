import Foundation

public enum FocusOutcome: Sendable, Equatable {
    case saved, queued, tooShort
}

public struct FocusEffects {
    public var scheduleEnd: (Date) -> Void
    public var cancelEnd: () -> Void
    public var beginRuntime: () -> Void
    public var endRuntime: () -> Void
    public var finishHaptic: () -> Void
    public var stopHaptic: () -> Void
    public var publish: (FocusLive?) -> Void

    public init(
        scheduleEnd: @escaping (Date) -> Void = { _ in },
        cancelEnd: @escaping () -> Void = {},
        beginRuntime: @escaping () -> Void = {},
        endRuntime: @escaping () -> Void = {},
        finishHaptic: @escaping () -> Void = {},
        stopHaptic: @escaping () -> Void = {},
        publish: @escaping (FocusLive?) -> Void = { _ in }
    ) {
        self.scheduleEnd = scheduleEnd
        self.cancelEnd = cancelEnd
        self.beginRuntime = beginRuntime
        self.endRuntime = endRuntime
        self.finishHaptic = finishHaptic
        self.stopHaptic = stopHaptic
        self.publish = publish
    }
}

@MainActor
public final class FocusModel: ObservableObject {
    struct Active: Codable, Equatable {
        var timer: FocusTimer
        var settings: FocusSettings
        var sessionId: UUID
    }

    @Published public private(set) var timer: FocusTimer
    @Published public private(set) var settings: FocusSettings
    @Published public private(set) var justFinished = false
    @Published public private(set) var lastOutcome: FocusOutcome?

    private var sessionId = UUID()
    private var customMinutes: Int?
    private var concluding = false
    private var habitEdits = 0
    private var endTask: Task<Void, Never>?
    private var dismissTask: Task<Void, Never>?
    private var outcomeTask: Task<Void, Never>?
    private let api: APIClient
    private let queue: MutationQueue
    private let defaults: UserDefaults
    private let effects: FocusEffects
    private let now: () -> Date
    private let habitName: @MainActor (UUID) -> String?
    private let sleep: @Sendable (TimeInterval) async throws -> Void

    static let activeKey = "focus.active"
    static let settingsKey = "focus.settings"
    static let fallback = FocusSettings(focusMinutes: 25, autoLog: false)

    public init(
        api: APIClient, queue: MutationQueue, defaults: UserDefaults,
        effects: FocusEffects = FocusEffects(), now: @escaping () -> Date = { Date() },
        habitName: @escaping @MainActor (UUID) -> String? = { _ in nil },
        sleep: @escaping @Sendable (TimeInterval) async throws -> Void = {
            try await Task.sleep(nanoseconds: UInt64($0 * 1_000_000_000))
        }
    ) {
        self.sleep = sleep
        self.api = api
        self.queue = queue
        self.defaults = defaults
        self.effects = effects
        self.now = now
        self.habitName = habitName
        let cached =
            defaults.data(forKey: Self.settingsKey).flatMap {
                try? Coding.makeDecoder().decode(FocusSettings.self, from: $0)
            } ?? Self.fallback
        settings = cached
        timer = FocusTimer(plannedSeconds: cached.focusMinutes * 60)
        if let data = defaults.data(forKey: Self.activeKey),
            let active = try? JSONDecoder().decode(Active.self, from: data), active.timer.isStarted
        {
            timer = active.timer
            settings = active.settings
            sessionId = active.sessionId
        }
    }

    public var isActive: Bool { timer.isStarted }

    public func resumeIfNeeded() async {
        guard timer.isStarted else { return }
        if timer.isRunning {
            effects.beginRuntime()
            armEndTask()
        }
        publishLive()
        await tick()
    }

    public func reset() {
        endTask?.cancel()
        endTask = nil
        dismissTask?.cancel()
        dismissTask = nil
        outcomeTask?.cancel()
        outcomeTask = nil
        justFinished = false
        lastOutcome = nil
        customMinutes = nil
        defaults.removeObject(forKey: Self.activeKey)
        defaults.removeObject(forKey: Self.settingsKey)
        effects.cancelEnd()
        effects.endRuntime()
        effects.publish(nil)
        settings = Self.fallback
        timer = FocusTimer(plannedSeconds: settings.focusMinutes * 60)
    }

    public func loadSettings() async {
        guard !timer.isStarted else { return }
        let edits = habitEdits
        if let fresh = try? await api.focusSettings(), fresh.focusMinutes > 0 {
            let choice = await pendingHabitChoice()
            if let data = try? Coding.makeEncoder().encode(fresh) {
                defaults.set(data, forKey: Self.settingsKey)
            }
            if !timer.isStarted {
                var next = fresh
                if let customMinutes { next.focusMinutes = customMinutes }
                if edits != habitEdits {
                    next.defaultTemplateId = settings.defaultTemplateId
                } else if let choice {
                    next.defaultTemplateId = choice
                }
                if next.defaultTemplateId != fresh.defaultTemplateId {
                    cacheHabit(next.defaultTemplateId)
                }
                settings = next
                timer = FocusTimer(plannedSeconds: next.focusMinutes * 60)
            }
        }
    }

    public static let minuteRange = 5...120
    public static let minuteStep = 5

    public static func snapped(_ minutes: Double) -> Int {
        guard minutes.isFinite else { return minuteRange.lowerBound }
        let step = Double(minuteStep)
        let rounded = Int((minutes / step).rounded() * step)
        return min(max(rounded, minuteRange.lowerBound), minuteRange.upperBound)
    }

    public static func stepped(_ minutes: Int, by steps: Int) -> Int {
        let base =
            steps > 0
            ? (minutes / minuteStep) * minuteStep
            : ((minutes + minuteStep - 1) / minuteStep) * minuteStep
        let next = base + steps * minuteStep
        return min(max(next, minuteRange.lowerBound), minuteRange.upperBound)
    }

    public var crownMinutes: Double {
        Double(min(max(settings.focusMinutes, Self.minuteRange.lowerBound), Self.minuteRange.upperBound))
    }

    public var canShorten: Bool { !timer.isStarted && settings.focusMinutes > Self.minuteRange.lowerBound }

    public var canLengthen: Bool { !timer.isStarted && settings.focusMinutes < Self.minuteRange.upperBound }

    @discardableResult
    public func setMinutes(fromCrown value: Double) -> Bool {
        setMinutes(Self.snapped(value))
    }

    @discardableResult
    public func stepMinutes(by steps: Int) -> Bool {
        setMinutes(Self.stepped(settings.focusMinutes, by: steps))
    }

    @discardableResult
    public func setMinutes(_ minutes: Int) -> Bool {
        guard !timer.isStarted, !concluding else { return false }
        let clamped = min(max(minutes, Self.minuteRange.lowerBound), Self.minuteRange.upperBound)
        guard clamped != settings.focusMinutes else { return false }
        customMinutes = clamped
        settings.focusMinutes = clamped
        timer = FocusTimer(plannedSeconds: clamped * 60)
        return true
    }

    public var attachedHabitId: UUID? { settings.defaultTemplateId }

    public var canAttach: Bool { !timer.isRunning && !concluding }

    @discardableResult
    public func attach(_ habitId: UUID?) async -> Bool {
        guard canAttach, habitId != settings.defaultTemplateId else { return false }
        habitEdits += 1
        settings.defaultTemplateId = habitId
        if timer.isStarted {
            persist()
            publishLive()
        }
        cacheHabit(habitId)
        await queue.enqueue(.focusHabit(templateId: habitId))
        await queue.flush()
        return true
    }

    public func dropAttachment(unlessIn habits: [Habit]) {
        guard let id = settings.defaultTemplateId, !habits.isEmpty,
            !habits.contains(where: { $0.templateId == id })
        else { return }
        settings.defaultTemplateId = nil
        if timer.isStarted {
            persist()
            publishLive()
        }
    }

    private func pendingHabitChoice() async -> UUID?? {
        for case .focusHabit(let id) in await queue.pending.reversed() { return .some(id) }
        return nil
    }

    private func cacheHabit(_ habitId: UUID?) {
        var cached =
            defaults.data(forKey: Self.settingsKey).flatMap {
                try? Coding.makeDecoder().decode(FocusSettings.self, from: $0)
            } ?? Self.fallback
        cached.defaultTemplateId = habitId
        if let data = try? Coding.makeEncoder().encode(cached) {
            defaults.set(data, forKey: Self.settingsKey)
        }
    }

    public func start() {
        guard !timer.isStarted, !concluding else { return }
        dismissFinished()
        outcomeTask?.cancel()
        outcomeTask = nil
        lastOutcome = nil
        sessionId = UUID()
        var t = FocusTimer(plannedSeconds: settings.focusMinutes * 60)
        t.start(at: now())
        timer = t
        persist()
        publishLive()
        effects.beginRuntime()
        if let end = t.endDate { effects.scheduleEnd(end) }
        armEndTask()
    }

    public func pause() async {
        guard timer.isRunning else { return }
        if timer.isFinished(at: now()) {
            await tick()
            return
        }
        endTask?.cancel()
        endTask = nil
        timer.pause(at: now())
        persist()
        publishLive()
        effects.cancelEnd()
        effects.endRuntime()
    }

    public func resume() {
        guard timer.isPaused else { return }
        timer.resume(at: now())
        persist()
        publishLive()
        effects.beginRuntime()
        if let end = timer.endDate { effects.scheduleEnd(end) }
        armEndTask()
    }

    public func stop() async {
        guard timer.isStarted else { return }
        if timer.isRunning, timer.isFinished(at: now()) {
            await tick()
            return
        }
        let upload = timer.upload(
            endedAt: now(), finished: false, settings: settings, sessionId: sessionId)
        effects.stopHaptic()
        await conclude(upload)
    }

    public func tick() async {
        guard timer.isRunning, timer.isFinished(at: now()) else { return }
        let end = timer.endDate ?? now()
        let upload = timer.upload(
            endedAt: end, finished: true, settings: settings, sessionId: sessionId)
        await conclude(upload, finished: true)
    }

    public func dismissFinished() {
        dismissTask?.cancel()
        dismissTask = nil
        justFinished = false
        lastOutcome = nil
    }

    private func armEndTask() {
        endTask?.cancel()
        guard let end = timer.endDate else { return }
        let sleep = self.sleep
        endTask = Task { [weak self] in
            while !Task.isCancelled {
                guard let wait = self?.seconds(until: end) else { return }
                if wait <= 0 { break }
                do { try await sleep(min(wait, 3600)) } catch { return }
            }
            if Task.isCancelled { return }
            await self?.endTaskFired()
        }
    }

    private func seconds(until end: Date) -> TimeInterval { end.timeIntervalSince(now()) }

    private func endTaskFired() async {
        endTask = nil
        await tick()
    }

    private func conclude(_ upload: FocusSessionUpload?, finished: Bool = false) async {
        guard !concluding else { return }
        concluding = true
        defer { concluding = false }
        let planned = timer.plannedSeconds
        let end = timer.endDate ?? now()
        let name = currentHabitName
        endTask?.cancel()
        endTask = nil
        effects.cancelEnd()
        effects.endRuntime()
        if let upload { await queue.enqueue(.focus(upload)) }
        defaults.removeObject(forKey: Self.activeKey)
        timer = FocusTimer(plannedSeconds: settings.focusMinutes * 60)
        effects.publish(finished ? .finished(plannedSeconds: planned, at: end, habitName: name) : nil)
        if finished {
            effects.finishHaptic()
            justFinished = true
            dismissTask?.cancel()
            dismissTask = Task { [weak self] in
                try? await Task.sleep(nanoseconds: 5_000_000_000)
                if !Task.isCancelled {
                    self?.justFinished = false
                    self?.lastOutcome = nil
                }
            }
        }
        guard let upload else {
            showOutcome(.tooShort, autoClear: true)
            return
        }
        await queue.flush()
        let stillQueued = await queue.pending.contains(.focus(upload))
        if finished && !justFinished {
            lastOutcome = nil
            return
        }
        showOutcome(stillQueued ? .queued : .saved, autoClear: !finished)
    }

    private func showOutcome(_ outcome: FocusOutcome, autoClear: Bool) {
        outcomeTask?.cancel()
        outcomeTask = nil
        lastOutcome = outcome
        guard autoClear else { return }
        outcomeTask = Task { [weak self] in
            try? await Task.sleep(nanoseconds: 3_000_000_000)
            if !Task.isCancelled { self?.lastOutcome = nil }
        }
    }

    private var currentHabitName: String? {
        settings.defaultTemplateId.flatMap(habitName)
    }

    public var live: FocusLive? {
        FocusLive(timer: timer, habitName: currentHabitName, at: now())
    }

    private func publishLive() {
        effects.publish(live)
    }

    private func persist() {
        let a = Active(timer: timer, settings: settings, sessionId: sessionId)
        if let data = try? JSONEncoder().encode(a) { defaults.set(data, forKey: Self.activeKey) }
    }
}
