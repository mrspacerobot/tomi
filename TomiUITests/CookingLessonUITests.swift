import XCTest

/// Cooking a dish starts with its technique lesson: Tomi teaches the move, then the cook cooks, then the quiz.
final class CookingLessonUITests: XCTestCase {
    override func setUp() { continueAfterFailure = false }

    @MainActor
    func testTheLessonComesFirstThenTheCookThenTheQuiz() {
        let (app, _) = cookingLesson(extra: FakeQuizLaunch.arguments)
        assertTheLesson(app)
        attachScreenshot(of: app, named: "lesson-light")
        passLesson(app)
        XCTAssertTrue(app.staticTexts["Gentle curds"].waitForExistence(timeout: 5))
        beginAndWalkAllSteps(app)
        app.buttons["cooking-quiz-open"].tap()
        XCTAssertTrue(app.element("cooking-quiz").waitForExistence(timeout: 5))
    }

    @MainActor
    func testTheLessonInDarkAppearance() {
        let (app, _) = cookingLesson(extra: ["--appearance-dark"])
        assertTheLesson(app)
        attachScreenshot(of: app, named: "lesson-dark")
        app.scroll(to: app.element("cooking-lesson-watch-for"))
        attachScreenshot(of: app, named: "lesson-dark-middle")
        app.scroll(to: app.element("cooking-lesson-how-5"))
        app.scroll(to: app.element("cooking-lesson-mistakes"))
        for _ in 0..<3 { app.swipeUp() }
        attachScreenshot(of: app, named: "lesson-dark-end")
    }

    @MainActor
    func testTheLessonAtTheLargestTextReachesItsButton() {
        let (app, _) = cookingLesson(extra: GalleryLayoutUITests.largestTextSize)
        assertTheLesson(app)
        attachScreenshot(of: app, named: "lesson-light-largest-text")
        passLesson(app)
        XCTAssertTrue(app.staticTexts["Gentle curds"].waitForExistence(timeout: 5))
    }

    @MainActor
    func testGoingBackFromTheDishReturnsToTheLesson() {
        let (app, _) = cookingLesson()
        passLesson(app)
        XCTAssertTrue(app.staticTexts["Gentle curds"].waitForExistence(timeout: 5))
        app.navigationBars.buttons.firstMatch.tap()
        XCTAssertTrue(app.element("cooking-lesson").waitForExistence(timeout: 5))
    }

    /// The technique, its method in order, what to watch for and the mistakes, as the server sent them.
    @MainActor private func assertTheLesson(_ app: XCUIApplication) {
        XCTAssertTrue(app.element("cooking-lesson").waitForExistence(timeout: 5))
        XCTAssertTrue(app.staticTexts["Scramble"].exists)
        XCTAssertTrue(app.element("cooking-lesson-how").exists)
        app.assertCanBeTapped(app.buttons["cooking-lesson-continue"])
        let first = app.element("cooking-lesson-how-1")
        XCTAssertTrue(first.label.contains("Whisk the eggs with salt until no streaks of white are left."))
        assertTheRestOfTheLesson(app)
    }

    /// Scrolls through the cues and mistakes, then back to the top for the screenshot.
    @MainActor private func assertTheRestOfTheLesson(_ app: XCUIApplication) {
        app.scroll(to: app.element("cooking-lesson-how-5"))
        app.scroll(to: app.element("cooking-lesson-watch-for"))
        app.scroll(to: app.element("cooking-lesson-mistakes"))
        for _ in 0..<12 { app.swipeDown() }
    }
}
