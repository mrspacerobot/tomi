import XCTest

extension XCUIApplication {
    /// Swipes up, at most eight times, until the element is on screen and can be tapped.
    @MainActor func scroll(to element: XCUIElement) {
        for _ in 0..<8 where !element.exists || !element.isHittable {
            swipeUp()
        }
        XCTAssertTrue(element.waitForExistence(timeout: 5))
        XCTAssertTrue(element.isHittable)
    }
}
