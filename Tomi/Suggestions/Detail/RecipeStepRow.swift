import SwiftUI
import TomiCore

/// One step of the recipe: its number in the margin, its text as the server wrote it, and its time, heat and safety
/// points. VoiceOver reads "Step 1" before the text.
struct RecipeStepRow: View {
    let step: AdaptedStep

    var body: some View {
        HStack(alignment: .firstTextBaseline, spacing: Spacing.small) {
            Text(step.number, format: .number)
                .textStyle(.cardTitle, color: .showRed)
                .frame(minWidth: ShowSize.stepNumberWidth, alignment: .leading)
                .accessibilityLabel(Text(.playerStep(step.number)))
            VStack(alignment: .leading, spacing: Spacing.xxSmall) {
                Text(verbatim: step.text)
                    .textStyle(.showText)
                RecipeStepNotes(step: step)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .accessibilityElement(children: .combine)
        .accessibilityIdentifier("suggestion-step-\(step.number)")
    }
}

#Preview {
    if let step = PreviewSuggestion.make()?.recipe.steps.first {
        ShowCard { RecipeStepRow(step: step) }
            .padding()
            .background { ShowStage() }
    }
}
