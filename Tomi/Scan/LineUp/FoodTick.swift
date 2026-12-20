import SwiftUI
import TomiCore

/// A round tick: filled when the cook has the food tonight, an empty ring when not.
struct FoodTick: View {
    let item: ConfirmItem
    let action: () -> Void

    var body: some View {
        Button(action: action) { face }
            .buttonStyle(.plain)
            .frame(width: TouchTarget.minimum, height: TouchTarget.minimum)
            .contentShape(.rect)
            .accessibilityLabel(Text(verbatim: item.label))
            .accessibilityAddTraits(traits)
            .accessibilityIdentifier("confirm-item-" + item.label)
    }

    private var traits: AccessibilityTraits {
        if item.isTicked { return .isSelected }
        return []
    }

    @ViewBuilder private var face: some View {
        if item.isTicked {
            Text(Image(systemName: "checkmark"))
                .textStyle(.showPill, color: .showWhite)
                .frame(width: FridgePhotoSize.tick, height: FridgePhotoSize.tick)
                .background(ColorRole.showRed.color, in: .circle)
        } else {
            Circle()
                .strokeBorder(ColorRole.showMuted.color, lineWidth: RuleWeight.double)
                .frame(width: FridgePhotoSize.tick, height: FridgePhotoSize.tick)
        }
    }
}
