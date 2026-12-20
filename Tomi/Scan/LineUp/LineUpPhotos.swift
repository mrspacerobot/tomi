import SwiftUI

/// The photo shown large with its foods marked, the strip of every photo, and the numbered foods of the one shown.
struct LineUpPhotos: View {
    let model: ScanModel
    let sources: FridgePhotoSources
    @Binding var focused: Int?

    var body: some View {
        if let photo = model.shownPhoto {
            PhotoDisplay(photo: photo, position: position(of: photo), focused: focused)
                .id(PhotoDisplay.anchor)
            PhotoStrip(model: model, sources: sources)
            PhotoFoods(model: model, photo: photo, focused: $focused)
        }
    }

    private func position(of photo: FridgePhoto) -> PhotoPosition {
        let index = model.photos.firstIndex { $0.id == photo.id } ?? 0
        return PhotoPosition(number: index + 1, total: model.photos.count)
    }
}
