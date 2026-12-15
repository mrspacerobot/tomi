import SwiftUI

/// The ground of a show ticket: a white card, notched like a ticket, with the cards' own shadow.
struct ShowTicketGround: View {
    var body: some View {
        ShowTicketShape()
            .fill(ColorRole.showSurface.color, style: FillStyle(eoFill: true))
            .shadow(color: ColorRole.showShadow.color, radius: ShowShadow.cardRadius, y: ShowShadow.cardOffset)
    }
}

#Preview("Morning") {
    ShowTicketGround().frame(height: 160).padding().background { ShowStage() }.preferredColorScheme(.light)
}

#Preview("Evening") {
    ShowTicketGround().frame(height: 160).padding().background { ShowStage() }.preferredColorScheme(.dark)
}
