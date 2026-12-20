import XCTest

extension XCUIApplication {
    /// Waits until Tomi has read every photo, when the find button can be tapped.
    @MainActor func waitForTheLineUp(timeout: TimeInterval = 15) {
        let find = buttons["confirm-find"]
        XCTAssertTrue(find.waitForExistence(timeout: timeout))
        let enabled = NSPredicate(format: "isEnabled == true")
        let expectation = XCTNSPredicateExpectation(predicate: enabled, object: find)
        XCTAssertEqual(XCTWaiter.wait(for: [expectation], timeout: timeout), .completed)
    }

    /// Adds another photo from the tile after the photos, with the fake camera, and waits for Tomi to read it.
    @MainActor func takeAnotherPhoto() {
        scroll(to: buttons["scan-add-photo"])
        buttons["scan-add-photo"].tap()
        let take = sheets.buttons.element(boundBy: 0)
        XCTAssertTrue(take.waitForExistence(timeout: 5))
        take.tap()
        waitForTheLineUp()
    }

    /// Scrolls until the element is clear of the pinned footer. A row under the footer counts as hittable to the test,
    /// since the footer's ground is hidden from VoiceOver, yet a tap there lands on the footer.
    @MainActor func scrollAboveTheFooter(_ element: XCUIElement) {
        let footer = staticTexts["confirm-ticked-count"]
        for _ in 0..<8 where !element.exists || element.frame.maxY > footer.frame.minY - Self.footerFade {
            scrollGalleryDown()
        }
        XCTAssertLessThan(element.frame.maxY, footer.frame.minY - Self.footerFade)
    }

    /// The height of the fade above the pinned footer, where rows show through but are not yet clear of it.
    private static let footerFade: CGFloat = 24
}
