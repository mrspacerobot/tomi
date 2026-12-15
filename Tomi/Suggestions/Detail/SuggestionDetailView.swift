import SwiftUI
import TomiCore

/// A dish on suggestion in full, as the approved running order lays it out (`round13-cooking-show-all.html`):
/// the dish on the stage with what it was checked for, the ingredients with what to buy, what changed for this
/// cook when anything did, and the steps. "Let's cook it" stays in reach at the bottom when the dish can be cooked
/// step by step; a dish that cannot is cooked from the steps here.
struct SuggestionDetailView: View {
    let suggestion: Suggestion
    let options: LibraryOptions
    @Binding var path: [HomeRoute]

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: ShowSize.rowGap) {
                RecipeDetailHeader(suggestion: suggestion, options: options)
                ShowCard { RecipeIngredients(suggestion: suggestion) }
                RecipeChangesNote(changes: suggestion.changes)
                ShowCard { RecipeMethod(steps: suggestion.recipe.steps) }
            }
            .padding(ShowSize.edge)
        }
        .accessibilityIdentifier("suggestion-detail")
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .safeAreaInset(edge: .bottom) { SuggestionTeachingAction(suggestion: suggestion, path: $path) }
        .background { ShowStage() }
    }
}
