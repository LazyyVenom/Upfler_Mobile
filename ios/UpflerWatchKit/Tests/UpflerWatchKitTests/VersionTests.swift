import XCTest
@testable import UpflerWatchKit

final class VersionTests: XCTestCase {
    func testVersion() {
        XCTAssertEqual(UpflerWatchKit.version, "1")
    }
}
