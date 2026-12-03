import Flutter
import WatchConnectivity

final class WatchSessionBridge: NSObject, WCSessionDelegate {
    private let channel = "upfler/watch"
    private var pendingContext: [String: Any]?
    private var lastContext: [String: Any]?
    private var availabilityWaiters: [FlutterResult] = []

    func register(with messenger: FlutterBinaryMessenger) {
        let methodChannel = FlutterMethodChannel(name: channel, binaryMessenger: messenger)
        methodChannel.setMethodCallHandler { [weak self] call, result in
            self?.handle(call, result: result)
        }
        activate()
    }

    private func activate() {
        guard WCSession.isSupported() else { return }
        let session = WCSession.default
        session.delegate = self
        session.activate()
    }

    private func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
        switch call.method {
        case "isAvailable":
            reportAvailability(result)
        case "setSession":
            guard
                let args = call.arguments as? [String: Any],
                let access = args["access"] as? String,
                let refresh = args["refresh"] as? String,
                let baseUrl = args["baseUrl"] as? String
            else {
                result(FlutterError(code: "bad_args", message: "setSession needs access, refresh and baseUrl", details: nil))
                return
            }
            push(["access": access, "refresh": refresh, "baseUrl": baseUrl], result: result)
        case "clearSession":
            push(["signedOut": true], result: result)
        default:
            result(FlutterMethodNotImplemented)
        }
    }

    private func reportAvailability(_ result: @escaping FlutterResult) {
        guard WCSession.isSupported() else {
            result(false)
            return
        }
        let session = WCSession.default
        switch session.activationState {
        case .activated:
            result(session.isPaired && session.isWatchAppInstalled)
        case .notActivated:
            availabilityWaiters.append(result)
        default:
            result(false)
        }
    }

    private func push(_ context: [String: Any], result: @escaping FlutterResult) {
        lastContext = context
        guard WCSession.isSupported() else {
            result(nil)
            return
        }
        let session = WCSession.default
        guard session.activationState == .activated else {
            pendingContext = context
            result(nil)
            return
        }
        do {
            try session.updateApplicationContext(context)
            result(nil)
        } catch {
            result(FlutterError(code: "watch_unavailable", message: error.localizedDescription, details: nil))
        }
    }

    func session(_ session: WCSession, activationDidCompleteWith activationState: WCSessionActivationState, error: Error?) {
        DispatchQueue.main.async { [weak self] in
            guard let self else { return }
            let waiters = self.availabilityWaiters
            self.availabilityWaiters = []
            let available = error == nil && activationState == .activated
                && session.isPaired && session.isWatchAppInstalled
            waiters.forEach { $0(available) }
            guard error == nil, activationState == .activated, let context = self.pendingContext else { return }
            self.pendingContext = nil
            try? session.updateApplicationContext(context)
        }
    }

    func sessionWatchStateDidChange(_ session: WCSession) {
        DispatchQueue.main.async { [weak self] in
            guard session.activationState == .activated, session.isWatchAppInstalled,
                let context = self?.lastContext
            else { return }
            try? session.updateApplicationContext(context)
        }
    }

    func sessionDidBecomeInactive(_ session: WCSession) {}

    func sessionDidDeactivate(_ session: WCSession) {
        session.activate()
    }
}
