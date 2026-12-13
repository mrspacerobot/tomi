import SwiftUI

/// The ground of an action pinned to the bottom of a scrolling screen: the content above fades into the stage's own
/// colour, so it passes under the action instead of being cut off at a hard edge.
struct PinnedActionFade: View {
    var body: some View {
        LinearGradient(
            stops: [
                .init(color: ColorRole.stage.color.opacity(0), location: 0),
                .init(color: ColorRole.stage.color, location: 0.4),
            ],
            startPoint: .top,
            endPoint: .bottom
        )
        .ignoresSafeArea(edges: .bottom)
        .accessibilityHidden(true)
    }
}

#Preview("Morning") {
    PinnedActionFade().frame(height: ShowSize.tabHeight).background { ShowStage() }.preferredColorScheme(.light)
}

#Preview("Evening") {
    PinnedActionFade().frame(height: ShowSize.tabHeight).background { ShowStage() }.preferredColorScheme(.dark)
}
