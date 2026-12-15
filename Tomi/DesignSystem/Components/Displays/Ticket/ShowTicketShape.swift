import SwiftUI

/// A printed ticket's outline: a rounded card with a half-moon notch cut from each side at its middle. Filled
/// even-odd, the notches are holes the stage shows through.
nonisolated struct ShowTicketShape: Shape {
    func path(in rect: CGRect) -> Path {
        var outline = Path(roundedRect: rect, cornerRadius: Radius.showCard)
        for edge in [rect.minX, rect.maxX] {
            outline.addEllipse(in: notch(centredAt: CGPoint(x: edge, y: rect.midY)))
        }
        return outline
    }

    private func notch(centredAt centre: CGPoint) -> CGRect {
        let radius = ShowSize.ticketNotch
        return CGRect(x: centre.x - radius, y: centre.y - radius, width: radius * 2, height: radius * 2)
    }
}
