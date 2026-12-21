import SwiftUI
import TomiCore

/// Starts cooking the dish, which every suggested dish can be. Pinned under the recipe, with the recipe fading into
/// the stage behind it, so it is in reach of a thumb wherever the cook has scrolled.
struct SuggestionTeachingAction: View {
    let suggestion: Suggestion
    let flow: AppFlowModel
    @Binding var path: [HomeRoute]

    var body: some View {
        SuggestionTeachingButton(suggestion: suggestion, flow: flow, path: $path)
            .padding(.horizontal, ShowSize.edge)
            .padding(.top, ShowSize.rowGap)
            .padding(.bottom, ShowSize.gap)
            .background { PinnedActionFade() }
    }
}

#Preview {
    if let suggestion = PreviewSuggestion.make() {
        let path: [HomeRoute] = [.suggestion(suggestion)]
        Color.clear
            .safeAreaInset(edge: .bottom) {
                SuggestionTeachingAction(suggestion: suggestion, flow: .preview(), path: .constant(path))
            }
            .background { ShowStage() }
    }
}
