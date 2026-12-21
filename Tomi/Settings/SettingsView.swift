import SwiftUI
import TomiCore

struct SettingsView: View {
    let flow: AppFlowModel
    var currentProgress: ShownProgress?

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: ShowSize.rowGap) {
                SettingsHeader(currentProgress: currentProgress)
                QuestionLinks()
                SignOutButton(flow: flow)
            }
            .padding(ShowSize.edge)
        }
        .background { ShowStage() }
    }
}

#Preview { NavigationStack { SettingsView(flow: .preview()) } }
