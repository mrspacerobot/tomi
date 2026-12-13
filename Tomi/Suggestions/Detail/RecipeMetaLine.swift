import SwiftUI
import TomiCore

/// The line under the dish's name: its technique and level, both named by the server, and how much it makes.
struct RecipeMetaLine: View {
    let suggestion: Suggestion

    var body: some View {
        if let yields = RecipeYieldLine.words(for: suggestion.recipe.yields) {
            Text(.suggestionDetailMeta(suggestion.skill.name, suggestion.level.name, yields))
                .textStyle(.showLede, color: .stageMuted)
                .accessibilityIdentifier("suggestion-yield")
        } else {
            Text(.suggestionDetailMetaShort(suggestion.skill.name, suggestion.level.name))
                .textStyle(.showLede, color: .stageMuted)
        }
    }
}

#Preview {
    if let suggestion = PreviewSuggestion.make() {
        RecipeMetaLine(suggestion: suggestion)
            .padding()
            .background { ShowStage() }
    }
}
