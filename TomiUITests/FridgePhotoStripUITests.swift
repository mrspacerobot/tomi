import XCTest

/// The strip of photos under the large photo, and the numbered foods under it: scrolling from the strip never removes a
/// photo, and tapping a food marks it on the photo and brings the photo back into view.
final class FridgePhotoStripUITests: XCTestCase {
    override func setUp() { continueAfterFailure = false }

    @MainActor
    func testScrollingFromAPhotosCrossKeepsThePhoto() {
        let app = lineUp()
        let cross = app.buttons["scan-photo-remove-1"].coordinate(withNormalizedOffset: CGVector(dx: 0.5, dy: 0.5))
        cross.press(forDuration: 0.05, thenDragTo: cross.withOffset(CGVector(dx: 0, dy: -300)))
        XCTAssertTrue(app.buttons["scan-photo-1"].waitForExistence(timeout: 2))
    }

    @MainActor
    func testTappingAFoodMarksItOnThePhotoInView() {
        let app = lineUp()
        let eggs = app.buttons["scan-food-3"]
        app.scrollAboveTheFooter(eggs)
        eggs.tap()
        XCTAssertTrue(eggs.isSelected)
        let inView = XCTNSPredicateExpectation(
            predicate: NSPredicate(format: "isHittable == true"),
            object: app.element("fridge-photo-preview")
        )
        XCTAssertEqual(XCTWaiter.wait(for: [inView], timeout: 3), .completed)
    }

    @MainActor private func lineUp() -> XCUIApplication {
        let app = XCUIApplication.launched(XCUIApplication.returningCook + ["--store-in-memory"])
        app.buttons["home-scan"].tap()
        app.buttons["scan-pick-photo"].tap()
        app.waitForTheLineUp()
        return app
    }
}
