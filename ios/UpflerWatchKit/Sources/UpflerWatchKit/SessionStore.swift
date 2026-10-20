import CryptoKit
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
    static let legacyKey = "upfler.watch.credentials"
    static let baseURLKey = "upfler.watch.baseURL"
    static let fingerprintKey = "upfler.watch.contextFingerprint"

    private struct Tokens: Codable {
        var access: String
        var refresh: String
    }

    private let defaults: UserDefaults
    private let secrets: SecretStorage
    private let lock = NSLock()
    private var _onSignOut: (() -> Void)?

    public init(defaults: UserDefaults, secrets: SecretStorage = KeychainSecretStorage()) {
        self.defaults = defaults
        self.secrets = secrets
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
            let print = Self.fingerprint(access, refresh, base)
            let decision: (duplicate: Bool, switched: Bool) = lock.withLock {
                if defaults.string(forKey: Self.fingerprintKey) == print { return (true, false) }
                guard let current = load(),
                    let old = Self.accountId(current.access), let new = Self.accountId(access)
                else { return (false, false) }
                return (false, old != new)
            }
            if decision.duplicate { return }
            if decision.switched { signOut() }
            lock.withLock {
                save(Credentials(access: access, refresh: refresh, baseURL: url))
                defaults.set(print, forKey: Self.fingerprintKey)
            }
            return
        }
        signOut()
        lock.withLock { defaults.removeObject(forKey: Self.fingerprintKey) }
    }

    public func signOut() {
        let callback: (() -> Void)? = lock.withLock {
            clear()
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

    func replaceTokens(
        ifRefreshToken expected: String, access: String, refresh: String
    ) -> Bool {
        lock.withLock {
            guard var c = load(), c.refresh == expected else { return false }
            c.access = access
            c.refresh = refresh
            save(c)
            return true
        }
    }

    func signOut(ifRefreshToken expected: String) -> Bool {
        let result: (matched: Bool, callback: (() -> Void)?) = lock.withLock {
            guard let c = load(), c.refresh == expected else { return (false, nil) }
            clear()
            return (true, _onSignOut)
        }
        result.callback?()
        return result.matched
    }

    static func accountId(_ jwt: String) -> String? {
        let parts = jwt.split(separator: ".")
        guard parts.count >= 2 else { return nil }
        var b64 = parts[1].replacingOccurrences(of: "-", with: "+")
            .replacingOccurrences(of: "_", with: "/")
        while b64.count % 4 != 0 { b64 += "=" }
        guard let data = Data(base64Encoded: b64),
            let obj = try? JSONSerialization.jsonObject(with: data) as? [String: Any]
        else { return nil }
        if let s = obj["id"] as? String { return s }
        if let n = obj["id"] as? NSNumber { return n.stringValue }
        return nil
    }

    private static func fingerprint(_ access: String, _ refresh: String, _ base: String) -> String {
        let digest = SHA256.hash(data: Data("\(access)\n\(refresh)\n\(base)".utf8))
        return digest.map { String(format: "%02x", $0) }.joined()
    }

    private func clear() {
        secrets.delete()
        defaults.removeObject(forKey: Self.baseURLKey)
        defaults.removeObject(forKey: Self.legacyKey)
    }

    private func load() -> Credentials? {
        if secrets.read() == nil, let legacy = defaults.data(forKey: Self.legacyKey) {
            if let c = try? JSONDecoder().decode(Credentials.self, from: legacy) { save(c) }
            defaults.removeObject(forKey: Self.legacyKey)
        }
        guard let data = secrets.read(),
            let tokens = try? JSONDecoder().decode(Tokens.self, from: data),
            let base = defaults.string(forKey: Self.baseURLKey), let url = URL(string: base)
        else { return nil }
        return Credentials(access: tokens.access, refresh: tokens.refresh, baseURL: url)
    }

    private func save(_ c: Credentials) {
        guard let data = try? JSONEncoder().encode(Tokens(access: c.access, refresh: c.refresh))
        else { return }
        secrets.write(data)
        defaults.set(c.baseURL.absoluteString, forKey: Self.baseURLKey)
    }
}
