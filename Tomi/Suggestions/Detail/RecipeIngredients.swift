import SwiftUI
import TomiCore

/// The ingredients of the recipe written for this cook, each marked when it still has to be bought, then anything
/// else to buy and the equipment.
struct RecipeIngredients: View {
    let suggestion: Suggestion

    var body: some View {
        VStack(alignment: .leading, spacing: Spacing.small) {
            ForEach(Array(suggestion.recipe.ingredients.enumerated()), id: \.offset) { _, line in
                RecipeIngredientRow(line: line, toBuy: suggestion.needsBuying(line))
            }
            RecipeOtherNeeds(suggestion: suggestion)
        }
    }
}

#Preview {
    if let suggestion = PreviewSuggestion.make() {
        ShowCard { RecipeIngredients(suggestion: suggestion) }
            .padding()
            .background { ShowStage() }
    }
}
