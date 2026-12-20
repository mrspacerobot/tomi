import CoreGraphics
import Foundation
import TomiCore

/// One photo of the fridge, door or cupboard, and what Tomi saw in it.
struct FridgePhoto: Identifiable {
    let id = UUID()
    /// The photo as sent, small enough to show; nil when it could not be drawn.
    let preview: CGImage?
    var reading = FridgePhotoReading.reading

    /// The foods Tomi can cook with, numbered as they are marked on the photo; none until it is read.
    var marks: [PhotoMark] {
        guard case .read(let result) = reading else {
            return []
        }
        return PhotoMark.marks(for: result.items)
    }
}
