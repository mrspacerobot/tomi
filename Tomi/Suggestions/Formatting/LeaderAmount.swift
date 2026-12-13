import SwiftUI

/// The dotted leader of a printed menu and the amount it leads to, at the end of an ingredient's line.
struct LeaderAmount: View {
    let amount: String

    var body: some View {
        HStack(alignment: .firstTextBaseline, spacing: Spacing.xSmall) {
            DottedLeader()
            Text(verbatim: amount)
                .textStyle(.showText)
                .fixedSize(horizontal: true, vertical: false)
        }
    }
}
