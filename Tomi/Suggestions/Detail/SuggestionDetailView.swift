import SwiftUI
import TomiCore

/// A dish on suggestion in full, as the approved running order lays it out (`round13-cooking-show-all.html`):
/// the dish on the stage with what it was checked for, the ingredients with what to buy, what changed for this
/// cook when anything did, and the steps. "Let's cook it" stays in reach at the bottom: every dish can be cooked step
/// by step, with its lesson first when it can be taught.
struct SuggestionDetailView: View {
    let suggestion: Suggestion
    let flow: AppFlowModel
    @Binding var path: [HomeRoute]

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: ShowSize.rowGap) {
                RecipeDetailHeader(suggestion: suggestion, options: flow.profile.listedOptions)
                ShowCard { RecipeIngredients(suggestion: suggestion) }
                RecipeChangesNote(changes: suggestion.changes)
                ShowCard { RecipeMethod(steps: suggestion.recipe.steps) }
            }
            .padding(ShowSize.edge)
        }
        .accessibilityIdentifier("suggestion-detail")
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .safeAreaInset(edge: .bottom) { SuggestionTeachingAction(suggestion: suggestion, flow: flow, path: $path) }
        .background { ShowStage() }
    }
}
