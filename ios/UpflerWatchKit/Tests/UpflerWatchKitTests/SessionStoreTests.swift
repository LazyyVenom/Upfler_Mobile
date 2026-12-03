import XCTest
@testable import UpflerWatchKit

final class SessionStoreTests: XCTestCase {
    func testSessionApplySetsCredentialsAndPersists() {
        let d = UserDefaults(suiteName: UUID().uuidString)!
        let secrets = MemorySecretStorage()
        let s = SessionStore(defaults: d, secrets: secrets)
        XCTAssertNil(s.credentials)
        s.apply(["access": "a", "refresh": "r", "baseUrl": "https://x.test"])
        XCTAssertEqual(s.credentials, Credentials(access: "a", refresh: "r", baseURL: URL(string: "https://x.test")!))
        XCTAssertEqual(SessionStore(defaults: d, secrets: secrets).credentials?.access, "a")
    }

    func testSessionApplySignedOutClears() {
        let s = SessionStore(defaults: UserDefaults(suiteName: UUID().uuidString)!, secrets: MemorySecretStorage())
        nonisolated(unsafe) var fired = 0
        s.onSignOut = { fired += 1 }
        s.apply(["access": "a", "refresh": "r", "baseUrl": "https://x.test"])
        s.apply(["signedOut": true])
        XCTAssertNil(s.credentials)
        XCTAssertEqual(fired, 1)
        s.apply(["access": "a", "refresh": "r", "baseUrl": "https://x.test"])
        s.apply(["access": "a"])
        XCTAssertNil(s.credentials)
        XCTAssertEqual(fired, 2)
    }

    func testSignedOutFalseDoesNotClear() {
        let s = SessionStore(defaults: UserDefaults(suiteName: UUID().uuidString)!, secrets: MemorySecretStorage())
        s.apply(["signedOut": false, "access": "a", "refresh": "r", "baseUrl": "https://x.test"])
        XCTAssertEqual(s.credentials?.access, "a")
    }

    private func ctx(_ access: String, _ refresh: String) -> [String: Any] {
        ["access": access, "refresh": refresh, "baseUrl": "https://x.test"]
    }

    func testDifferentAccountSignsOutBeforeSaving() {
        let s = SessionStore(defaults: UserDefaults(suiteName: UUID().uuidString)!, secrets: MemorySecretStorage())
        nonisolated(unsafe) var seenDuringSignOut: Credentials? = Credentials(access: "x", refresh: "x", baseURL: URL(string: "https://x.test")!)
        nonisolated(unsafe) var fired = 0
        s.onSignOut = {
            fired += 1
            seenDuringSignOut = s.credentials
        }
        s.apply(ctx(jwt(id: "u1"), "r1"))
        XCTAssertEqual(fired, 0)
        s.apply(ctx(jwt(id: "u2"), "r2"))
        XCTAssertEqual(fired, 1)
        XCTAssertNil(seenDuringSignOut)
        XCTAssertEqual(s.credentials?.refresh, "r2")
    }

    func testAccountIdReadsSubClaim() {
        XCTAssertEqual(SessionStore.accountId(jwt(id: "u1")), "u1")
        XCTAssertNil(SessionStore.accountId("not-a-jwt"))
    }

    func testSameAccountApplyDoesNotSignOut() {
        let s = SessionStore(defaults: UserDefaults(suiteName: UUID().uuidString)!, secrets: MemorySecretStorage())
        nonisolated(unsafe) var fired = 0
        s.onSignOut = { fired += 1 }
        s.apply(ctx(jwt(id: "u1"), "r1"))
        s.apply(ctx(jwt(id: "u1") + "2", "r2"))
        XCTAssertEqual(fired, 0)
        XCTAssertEqual(s.credentials?.refresh, "r2")
    }

    func testIdenticalContextRedeliveredKeepsRefreshedTokens() {
        let s = SessionStore(defaults: UserDefaults(suiteName: UUID().uuidString)!, secrets: MemorySecretStorage())
        s.apply(ctx("a1", "r1"))
        s.update(access: "a2", refresh: "r2")
        s.apply(ctx("a1", "r1"))
        XCTAssertEqual(s.credentials?.access, "a2")
        XCTAssertEqual(s.credentials?.refresh, "r2")
        s.apply(ctx("a3", "r3"))
        XCTAssertEqual(s.credentials?.access, "a3")
    }

    func testTokensLiveOutsideDefaultsAndLegacyMigrates() {
        let d = UserDefaults(suiteName: UUID().uuidString)!
        let secrets = MemorySecretStorage()
        let legacy = Credentials(access: "la", refresh: "lr", baseURL: URL(string: "https://x.test")!)
        d.set(try! JSONEncoder().encode(legacy), forKey: SessionStore.legacyKey)
        let s = SessionStore(defaults: d, secrets: secrets)
        XCTAssertEqual(s.credentials, legacy)
        XCTAssertNil(d.data(forKey: SessionStore.legacyKey))
        XCTAssertNotNil(secrets.read())
        s.apply(ctx("a", "r"))
        for (_, v) in d.dictionaryRepresentation() {
            XCTAssertFalse("\(v)".contains("\"r\"") && "\(v)".contains("access"))
        }
        XCTAssertNil(d.string(forKey: "access"))
        s.signOut()
        XCTAssertNil(secrets.read())
        XCTAssertNil(s.credentials)
    }
}
