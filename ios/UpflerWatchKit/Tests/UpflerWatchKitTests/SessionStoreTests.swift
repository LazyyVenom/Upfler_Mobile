import XCTest
@testable import UpflerWatchKit

final class SessionStoreTests: XCTestCase {
    func testSessionApplySetsCredentialsAndPersists() {
        let d = UserDefaults(suiteName: UUID().uuidString)!
        let s = SessionStore(defaults: d)
        XCTAssertNil(s.credentials)
        s.apply(["access": "a", "refresh": "r", "baseUrl": "https://x.test"])
        XCTAssertEqual(s.credentials, Credentials(access: "a", refresh: "r", baseURL: URL(string: "https://x.test")!))
        XCTAssertEqual(SessionStore(defaults: d).credentials?.access, "a")
    }

    func testSessionApplySignedOutClears() {
        let s = SessionStore(defaults: UserDefaults(suiteName: UUID().uuidString)!)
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
        let s = SessionStore(defaults: UserDefaults(suiteName: UUID().uuidString)!)
        s.apply(["signedOut": false, "access": "a", "refresh": "r", "baseUrl": "https://x.test"])
        XCTAssertEqual(s.credentials?.access, "a")
    }
}
