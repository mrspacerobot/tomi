import SwiftUI

/// The photo the cook picked, large and whole in its own shape, with its foods boxed and numbered. While Tomi reads
/// it, a line sweeps it.
struct PhotoDisplay: View {
    static let anchor = "fridge-photo-display"

    let photo: FridgePhoto
    let position: PhotoPosition
    let focused: Int?

    var body: some View {
        picture
            .overlay { if photo.reading == .reading { FridgeScanLine() } }
            .clipShape(.rect(cornerRadius: Radius.showMonitor))
            .overlay(alignment: .topTrailing) { PhotoPill(text: position.count).padding(Spacing.small) }
            .overlay(alignment: .bottom) { PhotoStatus(reading: photo.reading).padding(Spacing.medium) }
            .dynamicTypeSize(...FridgePhotoSize.largestLabel)
            .frame(maxWidth: .infinity)
            .accessibilityElement(children: .combine)
            .accessibilityLabel(Text(.fridgePhotoLabel))
            .accessibilityIdentifier("fridge-photo-preview")
    }

    @ViewBuilder private var picture: some View {
        if let preview = photo.preview {
            Image(decorative: preview, scale: 1)
                .resizable()
                .scaledToFit()
                .overlay { PhotoMarks(marks: photo.marks, focused: focused) }
                .frame(maxHeight: FridgePhotoSize.display)
        } else {
            ColorRole.showInk.color.frame(height: FridgePhotoSize.display)
        }
    }
}
