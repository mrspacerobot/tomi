import SwiftUI

/// The photo cut to the thumbnail, its number, and a spinner while Tomi reads it.
struct PhotoThumbPicture: View {
    let photo: FridgePhoto
    let number: Int

    var body: some View {
        Color.clear
            .frame(width: FridgePhotoSize.thumbWidth, height: FridgePhotoSize.thumbHeight)
            .overlay { picture }
            .overlay { if photo.reading == .reading { spinner } }
            .clipShape(.rect(cornerRadius: Radius.showSmall))
            .overlay(alignment: .bottomLeading) {
                PhotoPill(text: .scanPhotoShortNumber(number)).padding(Spacing.xxSmall)
            }
    }

    @ViewBuilder private var picture: some View {
        if let preview = photo.preview {
            Image(decorative: preview, scale: 1).resizable().scaledToFill()
        }
    }

    private var spinner: some View {
        ColorRole.showInk.color.opacity(0.55)
            .overlay { ProgressView().tint(ColorRole.showWhite.color) }
            .accessibilityHidden(true)
    }
}
