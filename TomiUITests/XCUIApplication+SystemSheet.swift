import XCTest

extension XCUIApplication {
    /// iOS may put its own sheet over the app: "Save Password?" after an email sign-up, or the Apple Account check
    /// at launch. Both are answered "Not Now", so the app's screen under them can be tested and captured.
    @MainActor func dismissSystemSheet(timeout: TimeInterval = 3) {
        guard let notNow = systemSheetNotNow(within: timeout) else { return }
        notNow.tap()
        XCTAssertTrue(notNow.waitForNonExistence(timeout: 5))
    }

    /// The sheet sits in the app's tree or in SpringBoard's, depending on the iOS version, so both are watched.
    @MainActor private func systemSheetNotNow(within timeout: TimeInterval) -> XCUIElement? {
        let springboard = XCUIApplication(bundleIdentifier: "com.apple.springboard")
        let candidates = [buttons["Not Now"], springboard.buttons["Not Now"]]
        let deadline = Date().addingTimeInterval(timeout)
        while Date() < deadline {
            if let shown = candidates.first(where: \.exists) { return shown }
            RunLoop.current.run(until: Date().addingTimeInterval(0.2))
        }
        return nil
    }
}
