import SwiftUI

/// The torn-off line of a ticket, in short gold dashes: one of the few places the show's gold stays (#222).
struct ShowTicketPerforation: View {
    var body: some View {
        let dashes = StrokeStyle(
            lineWidth: RuleWeight.leader,
            lineCap: .round,
            dash: [RuleWeight.showRing, RuleWeight.showRing]
        )
        LeaderLine()
            .stroke(ColorRole.showGold.color, style: dashes)
            .frame(height: RuleWeight.leader)
            .accessibilityHidden(true)
    }
}

#Preview {
    ShowCard { ShowTicketPerforation() }.padding().background { ShowStage() }
}
