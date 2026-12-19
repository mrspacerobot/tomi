import Foundation
import TomiCore

/// What the cook confirms: the scan's items and what they typed. Only ticked items with an ingredient count.
struct ConfirmList: Equatable {
    var items: [ConfirmItem] = []

    var confirmedIngredients: Set<OptionID> {
        var ids: Set<OptionID> = []
        for item in items where item.isTicked {
            if let ingredient = item.ingredient {
                ids.insert(ingredient.id)
            }
        }
        return ids
    }

    /// What matched no ingredient of the server, each named once in the order seen. No recipe can use it.
    var unusedLabels: [String] {
        var labels: [String] = []
        var seen: Set<String> = []
        for item in items where item.ingredient == nil {
            if seen.insert(item.label.lowercased()).inserted {
                labels.append(item.label)
            }
        }
        return labels
    }

    mutating func toggle(_ id: ConfirmItem.ID) {
        guard let position = items.firstIndex(where: { $0.id == id }), items[position].ingredient != nil else {
            return
        }
        items[position].isTicked.toggle()
    }

    /// Adds the ingredient ticked, or ticks it when it is already on the list.
    mutating func add(_ ingredient: NamedOption) {
        if let position = items.firstIndex(where: { $0.ingredient?.id == ingredient.id }) {
            items[position].isTicked = true
        } else {
            items.append(ConfirmItem(typed: ingredient))
        }
    }

    /// Adds what a photo saw. A food already on the list keeps the cook's tick and remembers this photo too.
    mutating func merge(_ seen: [ScanItem], from photo: UUID) {
        for item in seen {
            if let position = items.firstIndex(where: { $0.isSame(as: item) }) {
                items[position].photos.insert(photo)
            } else {
                items.append(ConfirmItem(item, from: photo))
            }
        }
    }

    /// Forgets a removed photo, and every food only it showed that the cook did not type.
    mutating func remove(photo: UUID) {
        for position in items.indices {
            items[position].photos.remove(photo)
        }
        items.removeAll { $0.photos.isEmpty && !$0.isTyped }
    }

    /// The list's line for a food a photo showed.
    func item(for seen: ScanItem) -> ConfirmItem? {
        items.first { $0.isSame(as: seen) }
    }
}
