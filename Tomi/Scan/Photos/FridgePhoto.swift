import CoreGraphics
import Foundation
import TomiCore

/// One photo of the fridge, door or cupboard, and what Tomi saw in it.
struct FridgePhoto: Identifiable {
    let id = UUID()
    /// The photo as sent, small enough to show; nil when it could not be drawn.
    let preview: CGImage?
    var reading = FridgePhotoReading.reading

    /// The foods Tomi can cook with, each once, numbered from 1 in the order seen, as marked on the photo.
    /// Several of one food, each boxed, are marked by the box around them all.
    var marks: [PhotoMark] {
        guard case .read(let result) = reading else {
            return []
        }
        var marks: [PhotoMark] = []
        for item in result.items {
            guard let ingredient = item.ingredient else { continue }
            if let position = marks.firstIndex(where: { $0.item.ingredient?.id == ingredient.id }) {
                marks[position].join(item.box)
            } else {
                marks.append(PhotoMark(number: marks.count + 1, item: item))
            }
        }
        return marks
    }
}
