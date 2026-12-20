import SwiftUI

/// How many foods are ticked, and the way to tonight's special. Pinned under the line-up, except at the largest text
/// sizes, where it ends the list so the photos keep the screen.
struct LineUpFooter: View {
    let model: ScanModel

    var body: some View {
        VStack(spacing: Spacing.xSmall) {
            if !model.photos.isEmpty {
                Text(.confirmTickedCount(model.list.confirmedIngredients.count))
                    .textStyle(.showNote, color: .stageMuted)
                    .accessibilityIdentifier("confirm-ticked-count")
            }
            FindSuggestionsButton(model: model)
        }
    }
}

#Preview {
    LineUpFooter(model: .preview()).padding().background { ShowStage() }
}
