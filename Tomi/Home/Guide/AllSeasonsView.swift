import SwiftUI
import TomiCore

struct AllSeasonsView: View {
    let options: [OptionCourse]
    let skills: [SnapshotSkill]?

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: ShowSize.rowGap) {
                HomeSkillMenu(options: options, skills: skills, titleIdentifier: "all-seasons-title")
            }
            .padding(ShowSize.edge)
        }
        .background { ShowStage() }
    }
}

#Preview {
    AllSeasonsView(options: HomeMenuPreviewData.options, skills: HomeMenuPreviewData.skills)
}
