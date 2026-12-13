import SwiftUI
import TomiCore

/// The button that opens the introduction to cooking the dish step by step.
struct SuggestionTeachingButton: View {
    let suggestion: Suggestion
    @Binding var path: [HomeRoute]

    var body: some View {
        Button {
            path.append(.introduction(suggestion))
        } label: {
            Text(.cookingIntroductionOpen).frame(maxWidth: .infinity)
        }
        .buttonStyle(ShowPrimaryButtonStyle())
        .accessibilityIdentifier("cooking-introduction-open")
    }
}

#Preview {
    if let suggestion = PreviewSuggestion.make() {
        SuggestionTeachingButton(suggestion: suggestion, path: .constant([]))
            .padding()
            .background { ShowStage() }
    }
}
