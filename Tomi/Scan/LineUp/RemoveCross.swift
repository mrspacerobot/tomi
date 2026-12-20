import SwiftUI

/// The small dark cross at a photo's corner.
struct RemoveCross: View {
    var body: some View {
        Text(Image(systemName: "xmark"))
            .textStyle(.showPill, color: .showWhite)
            .frame(width: FridgePhotoSize.badge, height: FridgePhotoSize.badge)
            .background(ColorRole.showInk.color, in: .circle)
            .overlay { Circle().strokeBorder(ColorRole.stage.color, lineWidth: RuleWeight.leader) }
    }
}
