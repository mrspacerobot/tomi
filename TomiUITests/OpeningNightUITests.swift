import XCTest

final class OpeningNightUITests: XCTestCase {
    override func setUp() { continueAfterFailure = false }

    @MainActor func testOpeningNightInMorningLighting() {
        visit(appearance: "light")
    }

    @MainActor func testOpeningNightInEveningLighting() {
        visit(appearance: "dark")
    }

    @MainActor func testEmptyEmailFieldsAtTheLargestTextSize() {
        let arguments = XCUIApplication.newCook + ["--appearance-dark"] + GalleryLayoutUITests.largestTextSize
        let app = XCUIApplication.launched(arguments)
        openEmail(in: app)
        app.assertCanBeTapped(app.secureTextFields["auth-password"])
        let from = app.coordinate(withNormalizedOffset: CGVector(dx: 0.5, dy: 0.3))
        let to = app.coordinate(withNormalizedOffset: CGVector(dx: 0.5, dy: 0.46))
        from.press(forDuration: 0.05, thenDragTo: to, withVelocity: .slow, thenHoldForDuration: 0.1)
        XCTAssertTrue(app.textFields["auth-email"].isHittable)
        XCTAssertTrue(app.secureTextFields["auth-password"].isHittable)
        capture("backstage-pass", appearance: "largest-dark", in: app)
    }

    @MainActor private func visit(appearance: String) {
        let app = XCUIApplication.launched(XCUIApplication.newCook + ["--appearance-\(appearance)"])
        XCTAssertTrue(app.buttons["open-email-auth"].waitForExistence(timeout: 5))
        capture("opening-titles", appearance: appearance, in: app)
        openEmail(in: app)
        capture("backstage-pass", appearance: appearance, in: app)
        app.buttons["close-email-auth"].tap()
        app.buttons["sign-in-fake"].tap()
        captureOnboarding(in: app, appearance: appearance)
    }

    @MainActor private func openEmail(in app: XCUIApplication) {
        let entry = app.buttons["open-email-auth"]
        app.scroll(to: entry)
        entry.tap()
        XCTAssertTrue(app.textFields["auth-email"].waitForExistence(timeout: 5))
    }

    @MainActor private func captureOnboarding(in app: XCUIApplication, appearance: String) {
        XCTAssertTrue(app.buttons["onboarding-start"].waitForExistence(timeout: 5))
        capture("meet-your-host", appearance: appearance, in: app)
        app.buttons["onboarding-start"].tap()
        for question in ["diet", "avoid", "kitchen", "cupboard", "cuisines", "experience", "table"] {
            captureQuestion(question, appearance: appearance, in: app)
        }
        XCTAssertTrue(app.buttons["home-scan"].waitForExistence(timeout: 5))
    }

    @MainActor private func captureQuestion(_ question: String, appearance: String, in app: XCUIApplication) {
        XCTAssertTrue(app.element("question-\(question)").waitForExistence(timeout: 5))
        capture(question, appearance: appearance, in: app)
        checkControls(for: question, appearance: appearance, in: app)
        let next = app.buttons["onboarding-next"]
        if next.exists {
            next.tap()
        } else {
            app.buttons["onboarding-done"].tap()
        }
    }

    @MainActor private func checkControls(for question: String, appearance: String, in app: XCUIApplication) {
        if question == "avoid" { addKnownAllergy(in: app, appearance: appearance) }
        if question == "cupboard" {
            app.assertCanBeTapped(app.textFields["cupboard-type"])
            app.assertCanBeTapped(app.buttons["cupboard-add"])
        }
    }

    @MainActor private func addKnownAllergy(in app: XCUIApplication, appearance: String) {
        let search = app.textFields["avoid-search"]
        app.scrollGalleryDown()
        app.assertCanBeTapped(search)
        capture("avoid-empty-field", appearance: appearance, in: app)
        search.tap()
        search.typeText("Nuts")
        let add = app.buttons["avoid-add-fake-nuts"]
        app.assertCanBeTapped(add)
        add.tap()
        XCTAssertTrue(app.element("choice-fake-nuts").isSelected)
    }

    @MainActor private func capture(_ state: String, appearance: String, in app: XCUIApplication) {
        let attachment = XCTAttachment(screenshot: app.screenshot())
        attachment.name = "\(state)-\(appearance)"
        attachment.lifetime = .keepAlways
        add(attachment)
    }
}
