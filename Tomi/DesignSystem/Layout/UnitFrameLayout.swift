import SwiftUI

/// Places each subview over the part of the container its `UnitRect` names, such as a box on a photo.
/// The container takes all the room it is offered.
nonisolated struct UnitFrameLayout: Layout {
    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout Void) -> CGSize {
        proposal.replacingUnspecifiedDimensions()
    }

    func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout Void) {
        for subview in subviews {
            let frame = UnitFrame.place(subview[UnitRect.self], in: bounds)
            subview.place(at: frame.origin, proposal: ProposedViewSize(frame.size))
        }
    }
}

/// The part of a `UnitFrameLayout` a subview covers, as fractions from the top left corner.
nonisolated struct UnitRect: LayoutValueKey {
    static let defaultValue = CGRect(x: 0, y: 0, width: 1, height: 1)
}
