import SwiftUI
import TomiCore

/// The numbered steps of the recipe as the server wrote them, under the heading a cookbook gives them.
struct RecipeMethod: View {
    let steps: [AdaptedStep]

    var body: some View {
        VStack(alignment: .leading, spacing: Spacing.medium) {
            Text(.suggestionMethodTitle)
                .textStyle(.cardTitle)
                .accessibilityAddTraits(.isHeader)
            ForEach(steps, id: \.number) { step in
                RecipeStepRow(step: step)
            }
        }
    }
}

#Preview {
    if let suggestion = PreviewSuggestion.make() {
        ShowCard { RecipeMethod(steps: suggestion.recipe.steps) }
            .padding()
            .background { ShowStage() }
    }
}
