import SwiftUI
import TomiCore

/// "What changed for you", only when the server swapped something or left something out: a card edged in gold so
/// the cook sees their version differs from the dish they may know.
struct RecipeChangesNote: View {
    let changes: RecipeChanges

    var body: some View {
        if !changes.isEmpty {
            ShowCard {
                VStack(alignment: .leading, spacing: Spacing.small) {
                    Text(.suggestionChangesTitle)
                        .textStyle(.cardTitle)
                        .accessibilityAddTraits(.isHeader)
                    ChangeRows(changes: changes)
                }
            }
            .overlay {
                RoundedRectangle(cornerRadius: Radius.showCard)
                    .strokeBorder(ColorRole.showGold.color, lineWidth: RuleWeight.double)
            }
        }
    }
}

#Preview {
    if let suggestion = PreviewSuggestion.make() {
        RecipeChangesNote(changes: suggestion.changes)
            .padding()
            .background { ShowStage() }
    }
}
