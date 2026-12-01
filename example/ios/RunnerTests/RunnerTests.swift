import Flutter
import UIKit
import XCTest

@testable import cw_app_badger

class RunnerTests: XCTestCase {
  func testIsAppBadgeSupported() {
    let plugin = CwAppBadgerPlugin()
    let call = FlutterMethodCall(methodName: "isAppBadgeSupported", arguments: nil)
    let resultExpectation = expectation(description: "result")
    var received: Any?
    plugin.handle(call) { result in
      received = result
      resultExpectation.fulfill()
    }
    waitForExpectations(timeout: 1)
    XCTAssertEqual(received as? Bool, true)
  }
}
