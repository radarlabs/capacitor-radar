import XCTest
@testable import RadarPlugin

final class RadarPluginAccuracyTests: XCTestCase {
    func testMapsCommonAccuracyLevels() {
        XCTAssertEqual(RadarPlugin.parseDesiredAccuracy("low"), .low)
        XCTAssertEqual(RadarPlugin.parseDesiredAccuracy("medium"), .medium)
        XCTAssertEqual(RadarPlugin.parseDesiredAccuracy("high"), .high)
    }

    func testAcceptsMixedCase() {
        XCTAssertEqual(RadarPlugin.parseDesiredAccuracy("LoW"), .low)
        XCTAssertEqual(RadarPlugin.parseDesiredAccuracy("MEDIUM"), .medium)
        XCTAssertEqual(RadarPlugin.parseDesiredAccuracy("HIGH"), .high)
    }

    func testLeavesMissingAndInvalidValuesToTheCaller() {
        XCTAssertNil(RadarPlugin.parseDesiredAccuracy(nil))
        XCTAssertNil(RadarPlugin.parseDesiredAccuracy(""))
        XCTAssertNil(RadarPlugin.parseDesiredAccuracy(" high "))
        XCTAssertNil(RadarPlugin.parseDesiredAccuracy("highest"))
    }

    func testDoesNotAcceptNoneOnIOS() {
        XCTAssertNil(RadarPlugin.parseDesiredAccuracy("none"))
        XCTAssertNil(RadarPlugin.parseDesiredAccuracy("NONE"))
    }
}
