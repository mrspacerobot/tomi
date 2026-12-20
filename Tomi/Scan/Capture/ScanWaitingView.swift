import SwiftUI

/// Tomi choosing tonight's dish from what the cook confirmed.
struct ScanWaitingView: View {
    var body: some View {
        ScrollView {
            VStack(spacing: ShowSize.rowGap) {
                ShowLowerThird(title: .fridgeLive)
                TomiHostHead(state: .thinking).frame(width: MascotSize.notice, height: MascotSize.notice)
                Text(.scanFinding).textStyle(.showTitle).accessibilityIdentifier("scan-waiting")
                ProgressView().tint(ColorRole.stageInk.color).accessibilityHidden(true)
            }
            .padding(ShowSize.edge)
        }
        .multilineTextAlignment(.center)
    }
}

#Preview {
    ScanWaitingView().background { ShowStage() }
}
