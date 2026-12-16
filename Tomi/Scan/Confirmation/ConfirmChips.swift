import SwiftUI

/// The items as chips: ticked ones on, the others off. What no recipe uses follows in one quiet line.
struct ConfirmChips: View {
    let model: ScanModel

    var body: some View {
        VStack(alignment: .leading, spacing: Spacing.small) {
            FlowLayout {
                ForEach(model.list.items.filter { $0.ingredient != nil }) { item in
                    ConfirmChip(item: item, action: { model.list.toggle(item.id) })
                        .accessibilityIdentifier("confirm-item-" + item.label)
                }
            }
            NotUsedTonight(labels: model.list.unusedLabels)
        }
    }
}
