import SwiftUI
import TomiCore

/// Fake graph suggestion for design previews, drawn from the bundled graph suggestion fixture.
struct CookingPlanPreview: View {
    enum Screen { case detail, lesson, introduction, preparation, steps }

    let screen: Screen
    @State private var path: [HomeRoute] = []
    @State private var suggestion: Suggestion?

    var body: some View {
        Group {
            if let suggestion {
                destination(suggestion)
            } else {
                ProgressView()
            }
        }
        .task { suggestion = PreviewSuggestion.make() }
    }

    @ViewBuilder private func destination(_ suggestion: Suggestion) -> some View {
        switch screen {
        case .detail:
            SuggestionDetailView(suggestion: suggestion, options: LibraryOptions(), path: $path)
        case .lesson, .introduction:
            beforeTheCook(suggestion)
        case .preparation:
            CookingPreparationView(suggestion: suggestion, flow: .preview(), path: $path)
        case .steps:
            CookingStepsView(session: CookingSession(suggestion: suggestion), flow: .preview(), path: $path)
        }
    }
}

extension CookingPlanPreview {
    /// The technique lesson, or the introduction that follows it.
    @ViewBuilder private func beforeTheCook(_ suggestion: Suggestion) -> some View {
        if screen == .lesson, let teaching = suggestion.teaching, let lesson = teaching.lesson {
            CookingLessonView(suggestion: suggestion, teaching: teaching, lesson: lesson, path: $path)
        } else {
            CookingIntroductionView(suggestion: suggestion, flow: .preview(), path: $path)
        }
    }
}

#Preview("Recipe details") { CookingPlanPreview(screen: .detail) }
#Preview("Technique lesson") { CookingPlanPreview(screen: .lesson) }
#Preview("Cooking introduction") { CookingPlanPreview(screen: .introduction) }
#Preview("Preparation") { CookingPlanPreview(screen: .preparation) }
#Preview("Cooking steps") { CookingPlanPreview(screen: .steps) }
