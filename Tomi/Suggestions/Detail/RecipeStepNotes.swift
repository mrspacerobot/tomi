import SwiftUI
import TomiCore

/// What a step adds to its text, when it has any: how long and how hot on one line, then the safety points the
/// server names. The safety points are the server's own, made readable; the app words none of them.
struct RecipeStepNotes: View {
    let step: AdaptedStep

    var body: some View {
        VStack(alignment: .leading, spacing: Spacing.xxSmall) {
            FlowLayout(spacing: Spacing.medium) {
                RecipeStepTime(step: step)
            }
            if !step.safetyPoints.isEmpty {
                Text(.suggestionStepSafety(step.safetyPointWords.formatted(.list(type: .and))))
                    .textStyle(.showNote)
            }
        }
    }
}

#Preview {
    if let step = PreviewSuggestion.make()?.recipe.steps.last {
        ShowCard { RecipeStepNotes(step: step) }
            .padding()
            .background { ShowStage() }
    }
}
