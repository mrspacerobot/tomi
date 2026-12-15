import XCTest

/// Captures the recipe of a dish that can be cooked step by step, with "Learn the technique" pinned at the bottom,
/// in light, in dark and at the largest text size.
final class RecipeDetailCaptureUITests: XCTestCase {
    override func setUp() { continueAfterFailure = false }

    @MainActor
    func testTheRecipeWithItsPinnedActionInLightAppearance() {
        captureTheRecipe(named: "recipe-teaching-light", arguments: ["--appearance-light"])
    }

    @MainActor
    func testTheRecipeWithItsPinnedActionInDarkAppearance() {
        captureTheRecipe(named: "recipe-teaching-dark", arguments: ["--appearance-dark"])
    }

    @MainActor
    func testTheRecipeAtTheLargestTextSizeInDarkAppearance() {
        let arguments = GalleryLayoutUITests.largestTextSize + ["--appearance-dark"]
        captureTheRecipe(named: "recipe-teaching-largest-dark", arguments: arguments)
    }

    @MainActor private func captureTheRecipe(named name: String, arguments: [String]) {
        let app = XCUIApplication.launched(
            XCUIApplication.returningCook + ["--store-in-memory", "--fake-guided-cooking"] + arguments
        )
        enterCookingMenu(app)
        openFirstSuggestion(app)
        app.assertCanBeTapped(app.buttons["cooking-introduction-open"])
        attachScreenshot(of: app, named: name)
    }

    @MainActor private func openFirstSuggestion(_ app: XCUIApplication) {
        let suggestion = app.buttons.matching(NSPredicate(format: "identifier BEGINSWITH 'suggestion-open-'"))
        XCTAssertTrue(suggestion.firstMatch.waitForExistence(timeout: 5))
        app.scroll(to: suggestion.firstMatch)
        suggestion.firstMatch.tap()
    }
}
