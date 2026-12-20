import SwiftUI

/// Every photo, small and side by side to slide through, each with a button to remove it, and one more to add.
struct PhotoStrip: View {
    let model: ScanModel
    let sources: FridgePhotoSources

    var body: some View {
        ScrollView(.horizontal) {
            HStack(spacing: Spacing.medium) {
                ForEach(Array(model.photos.enumerated()), id: \.element.id) { position, photo in
                    PhotoThumb(model: model, photo: photo, number: position + 1)
                }
                AddPhotoTile(model: model, sources: sources)
            }
            .padding(FridgePhotoSize.stripInset)
        }
        .scrollIndicators(.hidden)
        .padding(.horizontal, -FridgePhotoSize.stripInset)
    }
}
