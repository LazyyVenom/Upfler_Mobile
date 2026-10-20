import Foundation
import UpflerWatchKit
import WatchConnectivity

final class PhoneLink: NSObject, WCSessionDelegate, @unchecked Sendable {
    private let store: SessionStore
    private let onChange: @Sendable () -> Void
    private let lock = NSLock()
    private var activated = false
    private var waiters: [UUID: CheckedContinuation<Void, Never>] = [:]

    init(session: SessionStore, onChange: @escaping @Sendable () -> Void) {
        store = session
        self.onChange = onChange
        super.init()
    }

    func activate() {
        guard WCSession.isSupported() else { return }
        let s = WCSession.default
        s.delegate = self
        s.activate()
    }

    func waitUntilActivated(timeout: TimeInterval) async {
        guard WCSession.isSupported() else { return }
        await withCheckedContinuation { (c: CheckedContinuation<Void, Never>) in
            let id = UUID()
            let ready: Bool = lock.withLock {
                if activated { return true }
                waiters[id] = c
                return false
            }
            if ready {
                c.resume()
                return
            }
            Task { [weak self] in
                try? await Task.sleep(nanoseconds: UInt64(timeout * 1_000_000_000))
                self?.release(id)
            }
        }
    }

    private func release(_ id: UUID) {
        let c = lock.withLock { waiters.removeValue(forKey: id) }
        c?.resume()
    }

    private func markActivated() {
        let pending: [CheckedContinuation<Void, Never>] = lock.withLock {
            activated = true
            let all = Array(waiters.values)
            waiters = [:]
            return all
        }
        pending.forEach { $0.resume() }
    }

    private func ingest(_ context: [String: Any]) {
        guard !context.isEmpty else { return }
        store.apply(context)
        onChange()
    }

    func session(
        _ session: WCSession, activationDidCompleteWith activationState: WCSessionActivationState,
        error: Error?
    ) {
        if activationState == .activated { ingest(session.receivedApplicationContext) }
        markActivated()
    }

    func session(_ session: WCSession, didReceiveApplicationContext applicationContext: [String: Any])
    {
        ingest(applicationContext)
    }
}
