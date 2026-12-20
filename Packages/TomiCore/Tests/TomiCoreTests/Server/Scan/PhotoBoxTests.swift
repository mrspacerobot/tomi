import Testing

@testable import TomiCore

/// Several of one food, such as four onions each boxed, are marked once, by the box around them all.
@Suite struct PhotoBoxTests {
    @Test func twoBoxesJoinIntoTheBoxAroundBoth() {
        let left = PhotoBox(left: 0.25, top: 0.25, width: 0.125, height: 0.125)
        let right = PhotoBox(left: 0.5, top: 0.5, width: 0.25, height: 0.25)
        #expect(left.joined(with: right) == PhotoBox(left: 0.25, top: 0.25, width: 0.5, height: 0.5))
    }
}
