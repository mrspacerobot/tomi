import SwiftUI
import TomiCore

/// Opens introduction only when teaching exactly matches the checked adapted recipe. Pinned under the recipe, with the
/// recipe fading into the stage behind it, so it is in reach of a thumb wherever the cook has scrolled.
struct SuggestionTeachingAction: View {
    let suggestion: Suggestion
    @Binding var path: [HomeRoute]

    var body: some View {
        if suggestion.canOfferTeaching {
            SuggestionTeachingButton(suggestion: suggestion, path: $path)
                .padding(.horizontal, ShowSize.edge)
                .padding(.top, ShowSize.rowGap)
                .padding(.bottom, ShowSize.gap)
                .background { PinnedActionFade() }
        }
    }
}

#Preview {
    if let suggestion = PreviewSuggestion.make() {
        Color.clear
            .safeAreaInset(edge: .bottom) { SuggestionTeachingAction(suggestion: suggestion, path: .constant([])) }
            .background { ShowStage() }
    }
}
