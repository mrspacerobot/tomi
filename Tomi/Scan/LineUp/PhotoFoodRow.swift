import SwiftUI
import TomiCore

/// One numbered food: its number and name find it on the photo, the tick says the cook has it tonight.
struct PhotoFoodRow: View {
    let model: ScanModel
    let mark: PhotoMark
    @Binding var focused: Int?

    private var item: ConfirmItem? { model.list.item(for: mark.item) }

    var body: some View {
        if let item {
            HStack(spacing: Spacing.small) {
                Button(action: find) { PhotoFoodName(number: mark.number, item: item) }
                    .buttonStyle(.plain)
                    .accessibilityLabel(Text(.scanFoodsFind(item.label)))
                    .accessibilityAddTraits(traits)
                    .accessibilityIdentifier("scan-food-\(mark.number)")
                FoodTick(item: item) { model.list.toggle(item.id) }
            }
            .padding(.vertical, Spacing.xxSmall)
            .background { if focused == mark.number { focusGround } }
        }
    }

    private var traits: AccessibilityTraits {
        if focused == mark.number { return .isSelected }
        return []
    }

    private var focusGround: some View {
        ColorRole.showChipFill.color
            .clipShape(.rect(cornerRadius: Radius.showSmall))
            .padding(.horizontal, -Spacing.xSmall)
    }

    private func find() {
        if focused == mark.number {
            focused = nil
        } else {
            focused = mark.number
        }
    }
}
