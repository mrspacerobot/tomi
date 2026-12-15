import SwiftUI

/// The name with its amount under it, for text sizes where the one-line row does not fit.
struct StackedAmountRow: View {
    let name: String
    let amount: String?
    let toBuy: Bool

    var body: some View {
        VStack(alignment: .leading, spacing: Spacing.xxSmall) {
            Text(verbatim: name)
                .textStyle(.showText)
            if let amount {
                Text(verbatim: amount)
                    .textStyle(.showText)
            }
            if toBuy {
                ToBuyTag()
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}

#Preview {
    if let line = PreviewSuggestion.make()?.recipe.ingredients.first {
        ShowCard {
            StackedAmountRow(name: line.food.name, amount: RecipeAmountFormat.text(for: line.amount), toBuy: true)
        }
        .padding()
        .background { ShowStage() }
    }
}
