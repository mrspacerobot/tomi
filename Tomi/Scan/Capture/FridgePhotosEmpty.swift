import SwiftUI

/// Where the photos will go, before the first: what to photograph. No host card, only the frame and a camera.
struct FridgePhotosEmpty: View {
    var body: some View {
        VStack(spacing: Spacing.small) {
            Image(systemName: "camera.fill")
                .resizable()
                .scaledToFit()
                .frame(width: FridgePhotoSize.glyph)
                .foregroundStyle(ColorRole.showRed.color)
                .accessibilityHidden(true)
            Text(.scanEmptyTitle).textStyle(.cardTitle, color: .stageInk)
            Text(.scanEmptyMessage).textStyle(.showLede, color: .stageMuted)
        }
        .multilineTextAlignment(.center)
        .padding(Spacing.xLarge)
        .frame(maxWidth: .infinity, minHeight: FridgePhotoSize.emptyHeight)
        .background { dashedFrame }
        .accessibilityElement(children: .combine)
    }

    private var dashedFrame: some View {
        RoundedRectangle(cornerRadius: Radius.showMonitor)
            .strokeBorder(
                ColorRole.stageMuted.color,
                style: StrokeStyle(lineWidth: RuleWeight.double, dash: [FridgePhotoSize.dash])
            )
    }
}

#Preview { FridgePhotosEmpty().padding().background { ShowStage() } }
