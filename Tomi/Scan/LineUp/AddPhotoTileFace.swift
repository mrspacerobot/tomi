import SwiftUI

/// The dashed tile after the photos: a plus and "Add".
struct AddPhotoTileFace: View {
    var body: some View {
        VStack(spacing: Spacing.xxSmall) {
            Text(Image(systemName: "plus")).textStyle(.showButton, color: .stageInk).accessibilityHidden(true)
            Text(.scanAddPhoto).textStyle(.showPill, color: .stageInk)
        }
        .foregroundStyle(ColorRole.stageInk.color)
        .dynamicTypeSize(...FridgePhotoSize.largestLabel)
        .frame(width: FridgePhotoSize.thumbWidth, height: FridgePhotoSize.thumbHeight)
        .background {
            RoundedRectangle(cornerRadius: Radius.showSmall)
                .strokeBorder(
                    ColorRole.stageMuted.color,
                    style: StrokeStyle(lineWidth: RuleWeight.double, dash: [FridgePhotoSize.dash])
                )
        }
    }
}
