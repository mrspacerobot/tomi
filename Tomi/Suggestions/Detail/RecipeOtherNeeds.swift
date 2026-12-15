import SwiftUI
import TomiCore

/// Under the ingredients: anything to buy that no ingredient line names, and the equipment the recipe asks for.
struct RecipeOtherNeeds: View {
    let suggestion: Suggestion

    var body: some View {
        let toBuy = suggestion.toBuyOutsideRecipe
        if !toBuy.isEmpty {
            Text(.suggestionMissing(toBuy.map(\.name).formatted(.list(type: .and))))
                .textStyle(.showNote, color: .showRed)
                .accessibilityIdentifier("suggestion-missing")
        }
        if !suggestion.safePlan.equipment.isEmpty {
            Text(.suggestionEquipment(suggestion.safePlan.equipment.map(\.name).formatted(.list(type: .and))))
                .textStyle(.showNote)
                .padding(.top, Spacing.xSmall)
        }
    }
}

#Preview {
    if let suggestion = PreviewSuggestion.make() {
        ShowCard { RecipeOtherNeeds(suggestion: suggestion) }
            .padding()
            .background { ShowStage() }
    }
}
