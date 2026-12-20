import CoreGraphics
import Testing

@testable import Tomi

/// A box given as fractions of a photo lands on the same part of the photo however large it is drawn.
@Suite struct UnitFrameTests {
    @Test func fractionsBecomePointsInsideTheBounds() {
        let bounds = CGRect(x: 10, y: 20, width: 400, height: 300)
        let frame = UnitFrame.place(CGRect(x: 0.25, y: 0.1, width: 0.5, height: 0.5), in: bounds)
        #expect(frame == CGRect(x: 110, y: 50, width: 200, height: 150))
    }

    @Test func theWholeUnitIsTheWholeBounds() {
        let bounds = CGRect(x: 0, y: 0, width: 390, height: 520)
        #expect(UnitFrame.place(CGRect(x: 0, y: 0, width: 1, height: 1), in: bounds) == bounds)
    }
}
