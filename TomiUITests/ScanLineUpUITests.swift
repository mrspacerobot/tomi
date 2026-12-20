import XCTest

/// After a fridge photo, what no recipe uses is named in one quiet line under the line-up, never one line of blame
/// per thing (#228). The fake photo shows several such things. Each run keeps captures of the line-up.
final class ScanLineUpUITests: XCTestCase {
    override func setUp() { continueAfterFailure = false }

    @MainActor func testWhatNoRecipeUsesIsOneQuietLineInMorningShow() {
        checkLineUp(appearance: "light")
    }

    @MainActor func testWhatNoRecipeUsesIsOneQuietLineInEveningShow() {
        checkLineUp(appearance: "dark")
    }

    @MainActor func testTheQuietLineAtLargestText() {
        let app = lineUp(["--appearance-dark"] + GalleryLayoutUITests.largestTextSize)
        app.scroll(to: app.buttons["confirm-add"])
        attachScreenshot(of: app, named: "line-up-largest-dark")
        XCTAssertTrue(app.staticTexts["confirm-not-used"].exists)
        app.assertCanBeTapped(app.buttons["confirm-find"])
    }

    @MainActor private func checkLineUp(appearance: String) {
        let app = lineUp(["--appearance-\(appearance)"])
        attachScreenshot(of: app, named: "line-up-\(appearance)")
        XCTAssertEqual(app.staticTexts.matching(identifier: "confirm-not-used").count, 1)
        app.assertCanBeTapped(app.buttons["confirm-find"])
    }

    @MainActor private func lineUp(_ extra: [String]) -> XCUIApplication {
        let app = XCUIApplication.launched(XCUIApplication.returningCook + ["--store-in-memory"] + extra)
        XCTAssertTrue(app.buttons["home-scan"].waitForExistence(timeout: 5))
        app.buttons["home-scan"].tap()
        XCTAssertTrue(app.buttons["scan-pick-photo"].waitForExistence(timeout: 5))
        app.buttons["scan-pick-photo"].tap()
        app.waitForTheLineUp()
        XCTAssertTrue(app.element("fridge-photo-preview").exists)
        return app
    }
}
