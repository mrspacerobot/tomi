import SwiftUI

/// The name, a dotted leader and the amount on one line. It does not fit when the name would need two lines.
struct LeaderAmountRow: View {
    let name: String
    let amount: String?
    let toBuy: Bool

    var body: some View {
        HStack(alignment: .firstTextBaseline, spacing: Spacing.xSmall) {
            Text(verbatim: name)
                .textStyle(.showText)
                .fixedSize(horizontal: true, vertical: false)
            if toBuy {
                ToBuyTag()
            }
            if let amount {
                LeaderAmount(amount: amount)
            }
        }
    }
}

#Preview {
    if let line = PreviewSuggestion.make()?.recipe.ingredients.first {
        ShowCard {
            LeaderAmountRow(name: line.food.name, amount: RecipeAmountFormat.text(for: line.amount), toBuy: true)
        }
        .padding()
        .background { ShowStage() }
    }
}
