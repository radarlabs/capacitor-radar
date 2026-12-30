import XCTest
import Capacitor
@testable import RadarPlugin

final class RadarPluginTests: XCTestCase {
    func testPluginIdentity() {
        let plugin = RadarPlugin()
        XCTAssertEqual(plugin.jsName, "Radar")
        XCTAssertEqual(plugin.identifier, "RadarPlugin")
    }

    func testRegistersPublicMethodsExactlyOnce() throws {
        // npm run test:ios generates this file before running the simulator tests.
        let url = URL(fileURLWithPath: "../../../build/RadarMethods.txt", relativeTo: URL(fileURLWithPath: #filePath))
        let expected = try String(contentsOf: url, encoding: .utf8).split(separator: "\n").map(String.init)
        let registered = try RadarPlugin().pluginMethods.map { try XCTUnwrap($0.name) }
        XCTAssertEqual(registered.sorted(), expected.sorted())
    }

    func testRegisteredMethodsAreCallableAsPromises() throws {
        let plugin = RadarPlugin()
        for method in plugin.pluginMethods {
            let name = try XCTUnwrap(method.name)
            XCTAssertEqual(method.returnType, CAPPluginReturnPromise, name)
            XCTAssertEqual(method.selector, NSSelectorFromString(name + ":"), name)
            XCTAssertTrue(plugin.responds(to: method.selector), name)
        }
    }
}
