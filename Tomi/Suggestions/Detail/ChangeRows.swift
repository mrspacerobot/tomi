import SwiftUI
import TomiCore

/// The swaps and the left-out parts the server made for this cook.
struct ChangeRows: View {
    let changes: RecipeChanges

    var body: some View {
        ForEach(changes.swaps, id: \.id) { swap in
            ChangeSwapRow(swap: swap)
        }
        ForEach(changes.leftOut) { part in
            Text(.suggestionOmitted(part.name))
                .textStyle(.showText)
                .accessibilityIdentifier("suggestion-left-out")
        }
    }
}
