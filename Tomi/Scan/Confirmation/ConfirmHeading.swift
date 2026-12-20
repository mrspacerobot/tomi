import SwiftUI

/// "Tonight's line-up" over the photos, or, with none, Tomi asking what the cook has.
struct ConfirmHeading: View {
    let model: ScanModel

    var body: some View {
        if model.photos.isEmpty {
            ScanHeader(title: .fridgeTellMe, identifier: "confirm-title", problem: model.problem)
            ShowSpeechBubble { Text(.fridgeTypedInvitation) }
                .padding(.leading, ShowSize.gap)
        } else {
            ScanHeader(title: .fridgeLineUp, identifier: "confirm-title", problem: model.problem)
        }
    }
}

#Preview { ConfirmHeading(model: .preview()).padding().background { ShowStage() } }
