import SwiftUI

/// A small dark label laid over a photo.
struct PhotoPill: View {
    let text: LocalizedStringResource

    var body: some View {
        Text(text)
            .textStyle(.showPill, color: .showWhite)
            .padding(.horizontal, Spacing.small)
            .padding(.vertical, Spacing.xxSmall)
            .background(ColorRole.showInk.color, in: .capsule)
    }
}
