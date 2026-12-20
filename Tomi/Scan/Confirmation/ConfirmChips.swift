import SwiftUI
import TomiCore

/// The items as chips: ticked ones on, the others off. With photos, only what the cook typed, since the photos'
/// foods are numbered under each photo. What no recipe uses follows in one quiet line.
struct ConfirmChips: View {
    let model: ScanModel

    var body: some View {
        VStack(alignment: .leading, spacing: Spacing.small) {
            FlowLayout {
                ForEach(chips) { item in
                    ConfirmChip(item: item, action: { model.list.toggle(item.id) })
                        .accessibilityIdentifier("confirm-item-" + item.label)
                }
            }
            NotUsedTonight(labels: model.list.unusedLabels)
        }
    }

    private var chips: [ConfirmItem] {
        let usable = model.list.items.filter { $0.ingredient != nil }
        if model.photos.isEmpty {
            return usable
        }
        return usable.filter(\.isTyped)
    }
}
