import SwiftUI

/// The footer pinned to the bottom of the line-up, on the stage's own colour: the list fades out just above it and
/// never shows through the count.
struct PinnedLineUpFooter: View {
    let model: ScanModel

    var body: some View {
        LineUpFooter(model: model)
            .padding(.horizontal, ShowSize.edge)
            .padding(.top, ShowSize.gap)
            .padding(.bottom, ShowSize.gap)
            .background(alignment: .top) { ground }
    }

    private var ground: some View {
        VStack(spacing: Spacing.none) {
            LinearGradient(
                colors: [ColorRole.stage.color.opacity(0), ColorRole.stage.color],
                startPoint: .top,
                endPoint: .bottom
            )
            .frame(height: Spacing.xLarge)
            ColorRole.stage.color
        }
        .padding(.top, -Spacing.xLarge)
        .ignoresSafeArea(edges: .bottom)
        .accessibilityHidden(true)
    }
}

#Preview {
    PinnedLineUpFooter(model: .preview()).background { ShowStage() }
}
