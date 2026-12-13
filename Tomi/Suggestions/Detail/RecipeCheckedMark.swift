import SwiftUI
import TomiCore

/// What the server checked the dish against, at the top of the recipe where the cook decides to cook it, with a
/// seal so the check is seen before it is read.
struct RecipeCheckedMark: View {
    let checked: CheckedRestrictions
    let options: LibraryOptions

    var body: some View {
        HStack(alignment: .firstTextBaseline, spacing: Spacing.xSmall) {
            Image(systemName: "checkmark.seal.fill")
                .foregroundStyle(ColorRole.stageGold.color)
                .accessibilityHidden(true)
            SuggestionCheckedLine(checked: checked, options: options, color: .stageInk)
        }
    }
}

#Preview {
    if let suggestion = PreviewSuggestion.make() {
        RecipeCheckedMark(checked: suggestion.checked, options: LibraryOptions())
            .padding()
            .background { ShowStage() }
    }
}
