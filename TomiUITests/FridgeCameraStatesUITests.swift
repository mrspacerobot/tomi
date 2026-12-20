import XCTest

/// Screenshots of the photos' states for the pull request: the line-up after two photos with a food found on the
/// photo, Tomi reading a second photo, and both screens at the largest text size.
final class FridgeCameraStatesUITests: XCTestCase {
    override func setUp() { continueAfterFailure = false }

    @MainActor
    func testTheListAfterTwoPhotos() {
        for appearance in ["light", "dark"] {
            let app = twoPhotos(extra: ["--appearance-\(appearance)"])
            app.buttons["scan-photo-1"].tap()
            attachScreenshot(of: app, named: "two-photos-\(appearance)")
            app.scrollAboveTheFooter(app.buttons["scan-food-3"])
            app.buttons["scan-food-3"].tap()
            attachScreenshot(of: app, named: "two-photos-found-\(appearance)")
            app.terminate()
        }
    }

    @MainActor
    func testTomiReadingASecondPhoto() {
        let app = XCUIApplication.launched(
            XCUIApplication.returningCook + ["--store-in-memory", "--fake-camera", "--fake-slow-scan"]
        )
        app.buttons["home-scan"].tap()
        app.buttons["scan-take-photo"].tap()
        app.waitForTheLineUp(timeout: 20)
        app.buttons["scan-add-photo"].tap()
        app.sheets.buttons.element(boundBy: 0).tap()
        XCTAssertTrue(app.element("fridge-photo-reading").waitForExistence(timeout: 5))
        attachScreenshot(of: app, named: "reading-second-photo")
    }

    @MainActor
    func testTheFridgeScreenAtTheLargestTextSize() {
        let arguments =
            XCUIApplication.returningCook + ["--store-in-memory", "--fake-camera"]
            + GalleryLayoutUITests.largestTextSize
        let app = XCUIApplication.launched(arguments)
        app.buttons["home-scan"].tap()
        XCTAssertTrue(app.buttons["scan-take-photo"].waitForExistence(timeout: 5))
        attachScreenshot(of: app, named: "ready-largest-top")
        app.scroll(to: app.buttons["scan-type-instead"])
        attachScreenshot(of: app, named: "ready-largest-bottom")
        captureTheLineUpAtTheLargestText(app)
    }

    @MainActor private func captureTheLineUpAtTheLargestText(_ app: XCUIApplication) {
        app.buttons["scan-take-photo"].tap()
        app.waitForTheLineUp()
        attachScreenshot(of: app, named: "line-up-largest")
        app.assertCanBeTapped(app.buttons["confirm-find"])
    }

    @MainActor private func twoPhotos(extra: [String]) -> XCUIApplication {
        let app = XCUIApplication.launched(
            XCUIApplication.returningCook + ["--store-in-memory", "--fake-camera"] + extra
        )
        app.buttons["home-scan"].tap()
        app.buttons["scan-take-photo"].tap()
        app.waitForTheLineUp()
        app.takeAnotherPhoto()
        return app
    }
}
