import SwiftUI

/// A name and, when there is one, its amount, with the dotted leader of a printed menu between them, and the
/// "To buy" tag after the name when the cook still has to buy it.
/// When the name and amount do not fit on one line (the largest text sizes) the amount goes under the name,
/// so a word is never broken in the middle.
struct AmountRow: View {
    let name: String
    let amount: String?
    var toBuy = false

    var body: some View {
        ViewThatFits(in: .horizontal) {
            LeaderAmountRow(name: name, amount: amount, toBuy: toBuy)
            StackedAmountRow(name: name, amount: amount, toBuy: toBuy)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .accessibilityElement(children: .combine)
    }
}

#Preview {
    if let line = PreviewSuggestion.make()?.recipe.ingredients.first {
        ShowCard { AmountRow(name: line.food.name, amount: RecipeAmountFormat.text(for: line.amount), toBuy: true) }
            .padding()
            .background { ShowStage() }
    }
}
