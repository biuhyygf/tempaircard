import XCTest
@testable import AirCard_iOS

final class AirliftCompatibilityTests: XCTestCase {
    func testPatchedVersionsAreBlocked() {
        XCTAssertFalse(AirliftCompatibility.blocksSystemWrites(major: 26, minor: 6))
        XCTAssertFalse(AirliftCompatibility.blocksSystemWrites(major: 27, minor: 0))
        XCTAssertTrue(AirliftCompatibility.blocksSystemWrites(major: 27, minor: 2))
        XCTAssertTrue(AirliftCompatibility.blocksSystemWrites(major: 27, minor: 3))
        XCTAssertTrue(AirliftCompatibility.blocksSystemWrites(major: 28, minor: 0))
    }
}
