import XCTest

/// Showing Tomi the fridge with the camera: one tap takes the photo and Tomi reads it. When the cook has turned the
/// camera off, the screen says how to turn it on, and choosing a photo or typing still work. The camera is a fake.
final class FridgeCameraUITests: XCTestCase {
    override func setUp() { continueAfterFailure = false }

    @MainActor
    func testTakingAPhotoLeadsToWhatTomiFound() {
        let app = XCUIApplication.launched(XCUIApplication.returningCook + ["--store-in-memory", "--fake-camera"])
        app.buttons["home-scan"].tap()
        XCTAssertTrue(app.buttons["scan-take-photo"].waitForExistence(timeout: 5))
        XCTAssertTrue(app.buttons["scan-pick-photo"].exists)
        attachScreenshot(of: app, named: "camera-ready-light")
        app.buttons["scan-take-photo"].tap()
        app.waitForTheLineUp()
        XCTAssertTrue(app.element("fridge-photo-preview").exists)
    }

    /// The first photo is the fridge; the second, another shelf, adds its new foods and not the eggs seen twice.
    /// Removing it takes away what only it showed.
    @MainActor
    func testAnotherPhotoAddsItsFoodsAndRemovingItTakesThemAway() {
        let app = XCUIApplication.launched(XCUIApplication.returningCook + ["--store-in-memory", "--fake-camera"])
        app.buttons["home-scan"].tap()
        app.buttons["scan-take-photo"].tap()
        app.waitForTheLineUp()
        XCTAssertTrue(app.buttons["scan-food-1"].exists)
        app.takeAnotherPhoto()
        assertTheSecondShelfJoinedTheList(app)
        app.buttons["scan-photo-remove-2"].tap()
        XCTAssertFalse(app.buttons["scan-photo-2"].exists)
        XCTAssertTrue(app.buttons["confirm-item-eggs"].exists)
    }

    @MainActor
    func testTheReadyScreenInDarkAppearance() {
        let arguments = XCUIApplication.returningCook + ["--store-in-memory", "--fake-camera", "--appearance-dark"]
        let app = XCUIApplication.launched(arguments)
        app.buttons["home-scan"].tap()
        XCTAssertTrue(app.buttons["scan-take-photo"].waitForExistence(timeout: 5))
        attachScreenshot(of: app, named: "camera-ready-dark")
    }

    @MainActor
    func testATurnedOffCameraSaysHowToTurnItOnAndOffersTheOtherWays() {
        showCameraOff(extra: [], screenshot: "camera-off-light")
    }

    @MainActor
    func testATurnedOffCameraInDarkAppearance() {
        showCameraOff(extra: ["--appearance-dark"], screenshot: "camera-off-dark")
    }

    @MainActor
    func testWithoutACameraChoosingAPhotoLeads() {
        let app = XCUIApplication.launched(XCUIApplication.returningCook + ["--store-in-memory"])
        app.buttons["home-scan"].tap()
        XCTAssertTrue(app.buttons["scan-pick-photo"].waitForExistence(timeout: 5))
        XCTAssertFalse(app.buttons["scan-take-photo"].exists)
    }

    @MainActor private func showCameraOff(extra: [String], screenshot: String) {
        let arguments = XCUIApplication.returningCook + ["--store-in-memory", "--fake-camera-off"] + extra
        let app = XCUIApplication.launched(arguments)
        app.buttons["home-scan"].tap()
        app.buttons["scan-take-photo"].tap()
        XCTAssertTrue(app.buttons["scan-camera-settings"].waitForExistence(timeout: 5))
        XCTAssertTrue(app.staticTexts["The camera is off"].exists)
        XCTAssertTrue(app.buttons["scan-pick-photo"].exists)
        XCTAssertTrue(app.buttons["scan-type-instead"].exists)
        attachScreenshot(of: app, named: screenshot)
    }

    @MainActor private func assertTheSecondShelfJoinedTheList(_ app: XCUIApplication) {
        XCTAssertTrue(app.buttons["scan-photo-2"].isSelected)
        XCTAssertTrue(app.buttons["confirm-item-garlic"].exists)
        XCTAssertTrue(app.buttons["confirm-item-a lemon"].exists)
        XCTAssertEqual(app.buttons.matching(identifier: "confirm-item-eggs").count, 1)
    }
}
