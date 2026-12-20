import SwiftUI
import TomiCore

/// The button that starts cooking the dish: the technique's lesson or introduction when the dish can be taught,
/// otherwise its preparation and the guided steps.
struct SuggestionTeachingButton: View {
    let suggestion: Suggestion
    @Binding var path: [HomeRoute]

    var body: some View {
        Button {
            path.append(Self.route(for: suggestion))
        } label: {
            Text(Self.label(for: suggestion)).frame(maxWidth: .infinity)
        }
        .buttonStyle(ShowPrimaryButtonStyle())
        .accessibilityIdentifier("cooking-introduction-open")
    }

    /// "Learn the technique" when the dish is taught first, "Let's cook it" when it goes straight to its preparation.
    private static func label(for suggestion: Suggestion) -> LocalizedStringResource {
        if suggestion.cookingStart == .preparation {
            return .cookingDishOpen
        }
        return .cookingIntroductionOpen
    }

    private static func route(for suggestion: Suggestion) -> HomeRoute {
        switch suggestion.cookingStart {
        case .lesson: .lesson(suggestion)
        case .introduction: .introduction(suggestion)
        case .preparation: .preparation(suggestion)
        }
    }
}

#Preview {
    if let suggestion = PreviewSuggestion.make() {
        SuggestionTeachingButton(suggestion: suggestion, path: .constant([]))
            .padding()
            .background { ShowStage() }
    }
}
