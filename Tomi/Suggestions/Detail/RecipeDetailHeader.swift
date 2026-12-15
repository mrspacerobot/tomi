import SwiftUI
import TomiCore

/// The dish on the stage: its name as the headline, its technique, level and yield, what the server checked it
/// for, and the reason Tomi gives for it.
struct RecipeDetailHeader: View {
    let suggestion: Suggestion
    let options: LibraryOptions

    var body: some View {
        VStack(alignment: .leading, spacing: ShowSize.gap) {
            Text(verbatim: suggestion.title)
                .textStyle(.showTitle)
                .accessibilityAddTraits(.isHeader)
                .accessibilityIdentifier("suggestion-title-" + suggestion.recipeID.rawValue)
            RecipeMetaLine(suggestion: suggestion)
            RecipeCheckedMark(checked: suggestion.checked, options: options)
            if let reason = suggestion.reason {
                RecipeReason(reason: reason)
            }
        }
    }
}

#Preview {
    if let suggestion = PreviewSuggestion.make() {
        RecipeDetailHeader(suggestion: suggestion, options: LibraryOptions())
            .padding()
            .background { ShowStage() }
    }
}
