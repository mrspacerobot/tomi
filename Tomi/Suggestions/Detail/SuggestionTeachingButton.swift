import SwiftUI
import TomiCore

/// The button that starts cooking the dish: the technique lesson first when the server sent one, otherwise the
/// introduction.
struct SuggestionTeachingButton: View {
    let suggestion: Suggestion
    @Binding var path: [HomeRoute]

    var body: some View {
        Button {
            path.append(suggestion.teaching?.lesson == nil ? .introduction(suggestion) : .lesson(suggestion))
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
