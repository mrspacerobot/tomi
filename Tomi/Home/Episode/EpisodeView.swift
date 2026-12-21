import SwiftUI
import TomiCore

struct EpisodeView: View {
    let data: EpisodeData

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: ShowSize.rowGap) {
                EpisodeHeader(data: data)
                EpisodeLevels(data: data)
                HomeSkillDetails(skill: data.progress, ink: .stageMuted, showsSummary: false)
            }
            .padding(ShowSize.edge)
        }
        .background { ShowStage() }
    }
}

#Preview {
    if let first = HomeMenuPreviewData.options.first?.skills.first,
        let data = EpisodeData.find(
            first.id,
            options: HomeMenuPreviewData.options,
            snapshot: HomeMenuPreviewData.skills
        )
    {
        EpisodeView(data: data)
    }
}
