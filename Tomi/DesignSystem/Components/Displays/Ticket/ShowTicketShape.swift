import SwiftUI

/// A printed ticket's outline: a rounded card with a half-moon notch cut from each side at its middle, so the
/// stage shows through.
nonisolated struct ShowTicketShape: Shape {
    func path(in rect: CGRect) -> Path {
        let card = Path(roundedRect: rect, cornerRadius: Radius.showCard)
        var notches = Path()
        for edge in [rect.minX, rect.maxX] {
            notches.addEllipse(in: notch(centredAt: CGPoint(x: edge, y: rect.midY)))
        }
        return card.subtracting(notches)
    }

    private func notch(centredAt centre: CGPoint) -> CGRect {
        let radius = ShowSize.ticketNotch
        return CGRect(x: centre.x - radius, y: centre.y - radius, width: radius * 2, height: radius * 2)
    }
}
