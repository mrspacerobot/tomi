import SwiftUI

/// The VIP ticket an email sign-up earns: a white ticket with a red kicker and gold perforations.
struct EmailTicketFace: View {
    let email: String

    var body: some View {
        VStack(spacing: ShowSize.compact) {
            Text(.openingTicketVIP).textStyle(.showLabel, color: .showRed)
            ShowTicketPerforation()
            Text(.openingTicketTitle).textStyle(.showStat)
            ShowTicketPerforation()
            Text(verbatim: email).textStyle(.showMeta, color: .showInk)
        }
        .padding(.vertical, ShowSize.cardVertical)
        .padding(.horizontal, ShowSize.cardHorizontal)
        .frame(maxWidth: .infinity)
        .background { ShowTicketGround() }
    }
}

#Preview("Morning") { EmailTicketFace(email: "cook@example.com").padding().background { ShowStage() } }
#Preview("Evening, largest text") {
    EmailTicketFace(email: "cook@example.com").padding().background { ShowStage() }
        .preferredColorScheme(.dark).dynamicTypeSize(.accessibility5)
}
