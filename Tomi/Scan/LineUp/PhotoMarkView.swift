import SwiftUI

/// The box around one food on the photo, with its number inside its top left corner, so no edge of the photo cuts
/// it. The food the cook is looking for is gold; the others step back.
struct PhotoMarkView: View {
    let number: Int
    let focus: MarkFocus

    var body: some View {
        RoundedRectangle(cornerRadius: Radius.showSmall)
            .strokeBorder(ring, lineWidth: RuleWeight.double)
            .overlay(alignment: .topLeading) { badge }
            .opacity(opacity)
            .accessibilityHidden(true)
    }

    private var badge: some View {
        Text(number, format: .number)
            .textStyle(.showPill, color: badgeInk)
            .frame(width: FridgePhotoSize.badge, height: FridgePhotoSize.badge)
            .background(badgeGround.color, in: .circle)
            .overlay { Circle().strokeBorder(ColorRole.showWhite.color, lineWidth: RuleWeight.leader) }
            .padding(Spacing.xxSmall)
    }

    private var ring: Color {
        if focus == .this { return ColorRole.showGold.color }
        return ColorRole.showWhite.color
    }

    private var badgeGround: ColorRole {
        if focus == .this { return .showGold }
        return .showRed
    }

    private var badgeInk: ColorRole {
        if focus == .this { return .showInk }
        return .showWhite
    }

    private var opacity: Double {
        if focus == .another { return 0.35 }
        return 1
    }
}
