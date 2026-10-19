import Foundation
import UpflerWatchKit
import WatchConnectivity

final class PhoneLink: NSObject, WCSessionDelegate, @unchecked Sendable {
    private let store: SessionStore
    private let onChange: @Sendable () -> Void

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
    }

    func session(_ session: WCSession, didReceiveApplicationContext applicationContext: [String: Any])
    {
        ingest(applicationContext)
    }
}
