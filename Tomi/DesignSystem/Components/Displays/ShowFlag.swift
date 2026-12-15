import SwiftUI

/// A small red flag in show type: the label of a lower third ("4 of 7", "Starring") or a card's flag ("On air").
struct ShowFlag: View {
    let words: LocalizedStringResource

    init(_ words: LocalizedStringResource) {
        self.words = words
    }

    var body: some View {
        Text(words)
            .textStyle(.lowerThird, color: .showWhite)
            .multilineTextAlignment(.center)
            .padding(.horizontal, ShowSize.lowerThirdHorizontal)
            .padding(.vertical, ShowSize.lowerThirdVertical)
            .background(ColorRole.showRed.color, in: .rect(cornerRadius: Radius.showSmall))
            .shadow(
                color: ColorRole.showScrim.color,
                radius: ShowShadow.lowerThirdRadius,
                y: ShowShadow.lowerThirdOffset
            )
    }
}

#Preview("Morning") { ShowFlag(.showGalleryOnAir).padding().background { ShowStage() } }
#Preview("Evening, largest text") {
    ShowFlag(.showGalleryOnAir).padding().background { ShowStage() }
        .preferredColorScheme(.dark).dynamicTypeSize(.accessibility5)
}
