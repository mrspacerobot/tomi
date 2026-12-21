import XCTest

extension XCUIApplication {
    /// The iPhone's back gesture: a drag from the left edge of the screen to the right.
    @MainActor func swipeBack() {
        let edge = coordinate(withNormalizedOffset: CGVector(dx: 0.01, dy: 0.5))
        edge.press(forDuration: 0.05, thenDragTo: coordinate(withNormalizedOffset: CGVector(dx: 0.85, dy: 0.5)))
    }
}
