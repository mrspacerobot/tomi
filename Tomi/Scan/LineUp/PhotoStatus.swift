import SwiftUI

/// What Tomi is doing with the photo, over its bottom edge: looking, or unable to read it.
struct PhotoStatus: View {
    let reading: FridgePhotoReading

    var body: some View {
        switch reading {
        case .reading: PhotoPill(text: .scanReading).accessibilityIdentifier("fridge-photo-reading")
        case .failed: PhotoPill(text: .scanPhotoFailed).accessibilityIdentifier("fridge-photo-failed")
        case .read: EmptyView()
        }
    }
}
