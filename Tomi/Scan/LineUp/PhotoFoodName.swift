import SwiftUI
import TomiCore

/// The number, as on the photo, and the food's name, with a word when Tomi is not sure.
struct PhotoFoodName: View {
    let number: Int
    let item: ConfirmItem

    var body: some View {
        HStack(spacing: Spacing.small) {
            Text(number, format: .number)
                .textStyle(.showPill, color: .showWhite)
                .frame(width: FridgePhotoSize.badge, height: FridgePhotoSize.badge)
                .background(ColorRole.showRed.color, in: .circle)
            VStack(alignment: .leading, spacing: Spacing.none) {
                Text(verbatim: item.label).textStyle(.showBodyStrong, color: .showInk)
                if !item.isTicked { Text(.scanFoodsUnsure).textStyle(.showNote, color: .showMuted) }
            }
        }
        .frame(maxWidth: .infinity, minHeight: TouchTarget.minimum, alignment: .leading)
        .contentShape(.rect)
    }
}
