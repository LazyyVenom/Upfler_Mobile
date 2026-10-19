import Foundation

public struct Credentials: Codable, Equatable, Sendable {
    public var access: String
    public var refresh: String
    public var baseURL: URL

    public init(access: String, refresh: String, baseURL: URL) {
        self.access = access
        self.refresh = refresh
        self.baseURL = baseURL
    }
}

public final class SessionStore: @unchecked Sendable {
    static let key = "upfler.watch.credentials"

    private let defaults: UserDefaults
    private let lock = NSLock()
    private var _onSignOut: (() -> Void)?

    public init(defaults: UserDefaults) {
        self.defaults = defaults
    }

    public var onSignOut: (() -> Void)? {
        get { lock.withLock { _onSignOut } }
        set { lock.withLock { _onSignOut = newValue } }
    }

    public var credentials: Credentials? {
        lock.withLock { load() }
    }

    public func apply(_ context: [String: Any]) {
        if (context["signedOut"] as? Bool) != true,
            let access = context["access"] as? String, !access.isEmpty,
            let refresh = context["refresh"] as? String, !refresh.isEmpty,
            let base = context["baseUrl"] as? String, let url = URL(string: base),
            url.scheme != nil
        {
            lock.withLock {
                save(Credentials(access: access, refresh: refresh, baseURL: url))
            }
            return
        }
        signOut()
    }

    public func signOut() {
        let callback: (() -> Void)? = lock.withLock {
            defaults.removeObject(forKey: Self.key)
            return _onSignOut
        }
        callback?()
    }

    func update(access: String, refresh: String) {
        lock.withLock {
            guard var c = load() else { return }
            c.access = access
            c.refresh = refresh
            save(c)
        }
    }

    private func load() -> Credentials? {
        guard let data = defaults.data(forKey: Self.key) else { return nil }
        return try? JSONDecoder().decode(Credentials.self, from: data)
    }

    private func save(_ c: Credentials) {
        if let data = try? JSONEncoder().encode(c) {
            defaults.set(data, forKey: Self.key)
        }
    }
}
