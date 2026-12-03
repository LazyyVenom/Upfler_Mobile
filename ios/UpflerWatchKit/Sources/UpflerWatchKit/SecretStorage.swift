import Foundation
import Security

public protocol SecretStorage: Sendable {
    func read() -> Data?
    func write(_ data: Data)
    func delete()
}

public final class KeychainSecretStorage: SecretStorage {
    private let service: String
    private let account = "credentials"

    public init(service: String = "com.upfler.app.watch") {
        self.service = service
    }

    private var query: [String: Any] {
        [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrService as String: service,
            kSecAttrAccount as String: account,
        ]
    }

    public func read() -> Data? {
        var q = query
        q[kSecReturnData as String] = true
        q[kSecMatchLimit as String] = kSecMatchLimitOne
        var out: AnyObject?
        guard SecItemCopyMatching(q as CFDictionary, &out) == errSecSuccess else { return nil }
        return out as? Data
    }

    public func write(_ data: Data) {
        let update: [String: Any] = [kSecValueData as String: data]
        let status = SecItemUpdate(query as CFDictionary, update as CFDictionary)
        if status == errSecItemNotFound {
            var add = query
            add[kSecValueData as String] = data
            add[kSecAttrAccessible as String] = kSecAttrAccessibleAfterFirstUnlockThisDeviceOnly
            SecItemAdd(add as CFDictionary, nil)
        }
    }

    public func delete() {
        SecItemDelete(query as CFDictionary)
    }
}

public final class MemorySecretStorage: SecretStorage, @unchecked Sendable {
    private let lock = NSLock()
    private var data: Data?

    public init() {}

    public func read() -> Data? { lock.withLock { data } }
    public func write(_ data: Data) { lock.withLock { self.data = data } }
    public func delete() { lock.withLock { data = nil } }
}
