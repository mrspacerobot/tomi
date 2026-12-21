import XCTest

/// A swipe from the left edge goes back, as the back button does, on the screens pushed from home.
final class SwipeBackUITests: XCTestCase {
    override func setUp() { continueAfterFailure = false }

    @MainActor
    func testSwipingBackFromSettingsAndAQuestion() {
        let app = XCUIApplication.launched(XCUIApplication.returningCook + ["--store-in-memory"])
        app.buttons["home-settings"].tap()
        XCTAssertTrue(app.element("show-settings-title").waitForExistence(timeout: 5))
        app.element("settings-question-avoid").tap()
        XCTAssertTrue(app.buttons["settings-save"].waitForExistence(timeout: 5))
        app.swipeBack()
        XCTAssertTrue(app.element("show-settings-title").waitForExistence(timeout: 5))
        app.swipeBack()
        XCTAssertTrue(app.staticTexts["home-title"].waitForExistence(timeout: 5))
    }

    @MainActor
    func testSwipingBackFromAnEpisodeAndAllSeasons() {
        let app = XCUIApplication.launched(XCUIApplication.returningCook + ["--store-in-memory"])
        app.buttons["guide-seasons-tab"].tap()
        XCTAssertTrue(app.staticTexts["all-seasons-title"].waitForExistence(timeout: 5))
        app.buttons.matching(NSPredicate(format: "identifier BEGINSWITH 'home-skill-'")).firstMatch.tap()
        XCTAssertTrue(app.staticTexts["episode-title"].waitForExistence(timeout: 5))
        app.swipeBack()
        XCTAssertTrue(app.staticTexts["all-seasons-title"].waitForExistence(timeout: 5))
        app.swipeBack()
        XCTAssertTrue(app.staticTexts["home-title"].waitForExistence(timeout: 5))
    }

    @MainActor
    func testSwipingBackFromTheFridgeAndTheCookingScreens() {
        let (app, _) = cookingIntroduction()
        XCTAssertTrue(app.buttons["cooking-start"].waitForExistence(timeout: 5))
        app.swipeBack()
        XCTAssertTrue(app.element("cooking-lesson").waitForExistence(timeout: 5))
        app.swipeBack()
        XCTAssertTrue(app.buttons["cooking-introduction-open"].waitForExistence(timeout: 5))
        assertSwipesBackFromTheDishToHome(app)
    }

    @MainActor private func assertSwipesBackFromTheDishToHome(_ app: XCUIApplication) {
        app.swipeBack()
        let menu = app.buttons.matching(NSPredicate(format: "identifier BEGINSWITH 'suggestion-open-'")).firstMatch
        XCTAssertTrue(menu.waitForExistence(timeout: 5))
        app.swipeBack()
        XCTAssertTrue(app.staticTexts["home-title"].waitForExistence(timeout: 5))
    }
}
