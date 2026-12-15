import SwiftUI

/// The show's caption at the top of a screen: the title in show type on the stage, after an optional red flag such
/// as "4 of 7". Inside a card, use a `ShowFlag` instead.
struct ShowLowerThird: View {
    var label: LocalizedStringResource?
    let title: LocalizedStringResource

    var body: some View {
        ViewThatFits(in: .horizontal) {
            HStack(spacing: ShowSize.gap) { words }.fixedSize()
            VStack(alignment: .leading, spacing: ShowSize.compact) { words }
        }
        .accessibilityElement(children: .combine)
    }

    private var words: ShowLowerThirdWords {
        ShowLowerThirdWords(label: label, title: title)
    }
}

#Preview("Morning") {
    ShowLowerThird(label: .showGalleryOnAir, title: .showGalleryEpisodeGuide)
        .padding().background { ShowStage() }.preferredColorScheme(.light)
}

#Preview("Evening, largest text") {
    ShowLowerThird(label: .showGalleryOnAir, title: .showGalleryEpisodeGuide)
        .padding().background { ShowStage() }.preferredColorScheme(.dark).dynamicTypeSize(.accessibility5)
}
