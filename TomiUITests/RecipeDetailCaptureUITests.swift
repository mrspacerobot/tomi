import XCTest

/// Captures the recipe of a dish that can be cooked step by step, with "Learn the technique" pinned at the bottom.
final class RecipeDetailCaptureUITests: XCTestCase {
    override func setUp() { continueAfterFailure = false }

    @MainActor
    func testTheRecipeWithItsPinnedActionInLightAppearance() {
        captureTheRecipe(in: "light")
    }

    @MainActor
    func testTheRecipeWithItsPinnedActionInDarkAppearance() {
        captureTheRecipe(in: "dark")
    }

    @MainActor private func captureTheRecipe(in appearance: String) {
        let app = XCUIApplication.launched(
            XCUIApplication.returningCook + [
                "--store-in-memory", "--fake-guided-cooking", "--appearance-\(appearance)",
            ]
        )
        enterCookingMenu(app)
        openFirstSuggestion(app)
        app.assertCanBeTapped(app.buttons["cooking-introduction-open"])
        attachScreenshot(of: app, named: "recipe-teaching-" + appearance)
    }

    @MainActor private func openFirstSuggestion(_ app: XCUIApplication) {
        let suggestion = app.buttons.matching(NSPredicate(format: "identifier BEGINSWITH 'suggestion-open-'"))
        XCTAssertTrue(suggestion.firstMatch.waitForExistence(timeout: 5))
        suggestion.firstMatch.tap()
    }
}
