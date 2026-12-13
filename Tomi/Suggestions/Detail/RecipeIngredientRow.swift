import SwiftUI
import TomiCore

/// One ingredient line of the recipe: the food to use, how much, whether it still has to be bought, and the forms
/// it is prepared in.
struct RecipeIngredientRow: View {
    let line: AdaptedIngredient
    var toBuy = false

    var body: some View {
        VStack(alignment: .leading, spacing: Spacing.xxSmall) {
            AmountRow(
                name: line.food.name,
                amount: RecipeAmountFormat.text(for: line.amount),
                toBuy: toBuy
            )
            RecipeIngredientDetails(forms: line.forms)
        }
        .accessibilityElement(children: .combine)
    }
}

#Preview {
    if let line = PreviewSuggestion.make()?.recipe.ingredients.first {
        ShowCard { RecipeIngredientRow(line: line, toBuy: true) }
            .padding()
            .background { ShowStage() }
    }
}
