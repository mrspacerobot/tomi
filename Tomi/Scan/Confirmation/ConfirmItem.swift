import Foundation
import TomiCore

/// One line of what the cook has tonight: something a photo showed or the cook typed.
struct ConfirmItem: Identifiable, Equatable {
    let id = UUID()
    let label: String
    /// The ingredient of the server it is, or nil when it matched none and cannot be used.
    let ingredient: NamedOption?
    var isTicked: Bool
    /// The photos that showed it. It leaves the list when the last of them is removed, unless the cook typed it.
    var photos: Set<UUID> = []
    let isTyped: Bool

    init(_ item: ScanItem, from photo: UUID? = nil) {
        label = item.label
        ingredient = item.ingredient
        isTicked = item.startsTicked
        isTyped = false
        if let photo {
            photos = [photo]
        }
    }

    /// A typed ingredient the cook chose, ticked.
    init(typed ingredient: NamedOption) {
        label = ingredient.name
        self.ingredient = ingredient
        isTicked = true
        isTyped = true
    }

    /// The same food: the same ingredient, or for what matched none, the same words.
    func isSame(as item: ScanItem) -> Bool {
        if let mine = ingredient, let theirs = item.ingredient {
            return mine.id == theirs.id
        }
        return ingredient == nil && item.ingredient == nil && label.lowercased() == item.label.lowercased()
    }
}
