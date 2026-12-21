import XCTest

/// A dish without a lesson goes straight to its preparation, so the cook's latest profile is read again before it
/// opens: the ingredient checklist is never shown for answers that have changed.
final class CookingWithoutTeachingRecheckUITests: XCTestCase {
    override func setUp() { continueAfterFailure = false }

    @MainActor
    func testLetsCookItRefusesWhenRestrictionsChanged() {
        refuseCooking(extra: ["--fake-profile-refresh-changes"], screenshot: "cook-refusal-restrictions-changed")
    }

    @MainActor
    func testLetsCookItRefusesWhenFreshProfileReadFails() {
        refuseCooking(extra: ["--fake-profile-refresh-fails"], screenshot: "cook-refusal-refresh-failed")
    }

    @MainActor private func refuseCooking(extra: [String], screenshot: String) {
        let app = XCUIApplication.launched(XCUIApplication.returningCook + ["--store-in-memory"] + extra)
        enterCookingMenu(app)
        app.buttons.matching(NSPredicate(format: "identifier BEGINSWITH 'suggestion-open-'")).firstMatch.tap()
        app.buttons["cooking-introduction-open"].tap()
        XCTAssertTrue(app.alerts.staticTexts["Please check tonight's dishes again"].waitForExistence(timeout: 5))
        attachScreenshot(of: app, named: screenshot)
        XCTAssertFalse(app.buttons["cooking-steps-begin"].exists)
        app.alerts.buttons["OK"].tap()
        XCTAssertTrue(app.buttons["home-scan"].waitForExistence(timeout: 5))
    }
}
