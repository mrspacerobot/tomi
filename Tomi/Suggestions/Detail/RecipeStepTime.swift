import SwiftUI
import TomiCore

/// How long a step takes and how hot it is, each when the server gave one, side by side.
struct RecipeStepTime: View {
    let step: AdaptedStep

    var body: some View {
        if let time = step.time, let words = StepTimeFormat.text(for: time) {
            Text(verbatim: words)
                .textStyle(.showNote)
        }
        if let temperature = step.temperature, let words = StepTemperatureFormat.text(for: temperature) {
            Text(verbatim: words)
                .textStyle(.showNote)
        }
    }
}

#Preview {
    if let step = PreviewSuggestion.make()?.recipe.steps.first {
        ShowCard { RecipeStepTime(step: step) }
            .padding()
            .background { ShowStage() }
    }
}
