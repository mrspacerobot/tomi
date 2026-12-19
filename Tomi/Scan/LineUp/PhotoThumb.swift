import SwiftUI

/// One photo in the strip: tap to show it large, or remove it with the cross at its corner. The cross lies over the
/// photo's button and the ring around the shown photo stays out of both, so each is found where it is drawn.
struct PhotoThumb: View {
    let model: ScanModel
    let photo: FridgePhoto
    let number: Int

    private var isShown: Bool { model.selectedPhoto == photo.id }

    var body: some View {
        ZStack(alignment: .topTrailing) {
            picture
            remove
        }
        .background { if isShown { ring } }
        .dynamicTypeSize(...FridgePhotoSize.largestLabel)
    }

    private var picture: some View {
        Button {
            model.selectedPhoto = photo.id
        } label: {
            PhotoThumbPicture(photo: photo, number: number)
        }
        .buttonStyle(.plain)
        .accessibilityLabel(Text(.scanPhotoNumber(number)))
        .accessibilityShowsLargeContentViewer()
        .accessibilityAddTraits(traits)
        .accessibilityIdentifier("scan-photo-\(number)")
    }

    private var traits: AccessibilityTraits {
        if isShown { return .isSelected }
        return []
    }

    private var ring: some View {
        RoundedRectangle(cornerRadius: Radius.showSmall + Spacing.xxSmall)
            .strokeBorder(ColorRole.showRed.color, lineWidth: RuleWeight.double)
            .padding(-Spacing.xxSmall - RuleWeight.double)
            .accessibilityHidden(true)
    }

    private var remove: some View {
        Button {
            model.remove(photo: photo.id)
        } label: {
            RemoveCross()
        }
        .buttonStyle(.plain)
        .frame(width: TouchTarget.minimum, height: TouchTarget.minimum)
        .contentShape(.rect)
        .offset(x: FridgePhotoSize.crossOffset, y: -FridgePhotoSize.crossOffset)
        .accessibilityLabel(Text(.scanPhotoRemove(number)))
        .accessibilityShowsLargeContentViewer()
        .accessibilityIdentifier("scan-photo-remove-\(number)")
    }
}
