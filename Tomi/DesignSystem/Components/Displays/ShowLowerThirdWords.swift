import SwiftUI

struct ShowLowerThirdWords: View {
    let label: LocalizedStringResource?
    let title: LocalizedStringResource

    var body: some View {
        if let label {
            ShowFlag(label)
        }
        Text(title).textStyle(.lowerThird, color: .stageInk)
    }
}

#Preview("Morning") {
    HStack { ShowLowerThirdWords(label: .showGalleryOnAir, title: .showGalleryEpisodeGuide) }
        .padding().background { ShowStage() }
}
#Preview("Evening, largest text") {
    VStack { ShowLowerThirdWords(label: .showGalleryOnAir, title: .showGalleryEpisodeGuide) }
        .padding().background { ShowStage() }
        .preferredColorScheme(.dark).dynamicTypeSize(.accessibility5)
}
