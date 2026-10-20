import Foundation

public struct FocusEffects {
    public var scheduleEnd: (Date) -> Void
    public var cancelEnd: () -> Void
    public var beginRuntime: () -> Void
    public var endRuntime: () -> Void
    public var finishHaptic: () -> Void

    public init(
        scheduleEnd: @escaping (Date) -> Void = { _ in },
        cancelEnd: @escaping () -> Void = {},
        beginRuntime: @escaping () -> Void = {},
        endRuntime: @escaping () -> Void = {},
        finishHaptic: @escaping () -> Void = {}
    ) {
        self.scheduleEnd = scheduleEnd
        self.cancelEnd = cancelEnd
        self.beginRuntime = beginRuntime
        self.endRuntime = endRuntime
        self.finishHaptic = finishHaptic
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

    private var sessionId = UUID()
    private let api: APIClient
    private let queue: MutationQueue
    private let defaults: UserDefaults
    private let effects: FocusEffects
    private let now: () -> Date

    static let activeKey = "focus.active"
    static let settingsKey = "focus.settings"
    static let fallback = FocusSettings(focusMinutes: 25, autoLog: false)

    public init(
        api: APIClient, queue: MutationQueue, defaults: UserDefaults,
        effects: FocusEffects = FocusEffects(), now: @escaping () -> Date = { Date() }
    ) {
        self.api = api
        self.queue = queue
        self.defaults = defaults
        self.effects = effects
        self.now = now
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
        if timer.isRunning { effects.beginRuntime() }
        await tick()
    }

    public func loadSettings() async {
        guard !timer.isStarted else { return }
        if let fresh = try? await api.focusSettings(), fresh.focusMinutes > 0 {
            if let data = try? Coding.makeEncoder().encode(fresh) {
                defaults.set(data, forKey: Self.settingsKey)
            }
            if !timer.isStarted {
                settings = fresh
                timer = FocusTimer(plannedSeconds: fresh.focusMinutes * 60)
            }
        }
    }

    public func start() {
        guard !timer.isStarted else { return }
        justFinished = false
        sessionId = UUID()
        var t = FocusTimer(plannedSeconds: settings.focusMinutes * 60)
        let date = now()
        t.start(at: date)
        timer = t
        persist()
        effects.beginRuntime()
        if let end = t.endDate { effects.scheduleEnd(end) }
    }

    public func pause() {
        guard timer.isRunning else { return }
        timer.pause(at: now())
        persist()
        effects.cancelEnd()
        effects.endRuntime()
    }

    public func resume() {
        guard timer.isPaused else { return }
        timer.resume(at: now())
        persist()
        effects.beginRuntime()
        if let end = timer.endDate { effects.scheduleEnd(end) }
    }

    public func stop() async {
        guard timer.isStarted else { return }
        let date = now()
        let upload = timer.upload(
            endedAt: date, completed: false, settings: settings, sessionId: sessionId)
        await conclude(upload)
    }

    public func tick() async {
        guard timer.isRunning, timer.isFinished(at: now()) else { return }
        let end = timer.endDate ?? now()
        let upload = timer.upload(
            endedAt: end, completed: true, settings: settings, sessionId: sessionId)
        effects.finishHaptic()
        justFinished = true
        await conclude(upload)
    }

    public func dismissFinished() { justFinished = false }

    private func conclude(_ upload: FocusSessionUpload?) async {
        effects.cancelEnd()
        effects.endRuntime()
        defaults.removeObject(forKey: Self.activeKey)
        timer = FocusTimer(plannedSeconds: settings.focusMinutes * 60)
        if let upload {
            await queue.enqueue(.focus(upload))
            await queue.flush()
        }
    }

    private func persist() {
        let a = Active(timer: timer, settings: settings, sessionId: sessionId)
        if let data = try? JSONEncoder().encode(a) { defaults.set(data, forKey: Self.activeKey) }
    }
}
