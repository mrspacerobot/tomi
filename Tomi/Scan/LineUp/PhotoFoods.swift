import SwiftUI

/// The foods of the photo shown, numbered as on the photo: tap one to find it, tick what is really there.
struct PhotoFoods: View {
    let model: ScanModel
    let photo: FridgePhoto
    @Binding var focused: Int?

    var body: some View {
        VStack(alignment: .leading, spacing: Spacing.xSmall) {
            PhotoFoodsHeading(number: number, hasFoods: !photo.marks.isEmpty)
            switch photo.reading {
            case .reading: PhotoFoodsNote(text: .scanPhotoReadingNote)
            case .failed: PhotoFoodsNote(text: .scanPhotoFailedNote)
            case .read: list
            }
        }
    }

    @ViewBuilder private var list: some View {
        if photo.marks.isEmpty {
            PhotoFoodsNote(text: .scanFoodsNone)
        } else {
            ShowCard {
                VStack(spacing: Spacing.none) {
                    ForEach(photo.marks) { mark in PhotoFoodRow(model: model, mark: mark, focused: $focused) }
                }
            }
        }
    }

    private var number: Int {
        (model.photos.firstIndex { $0.id == photo.id } ?? 0) + 1
    }
}
