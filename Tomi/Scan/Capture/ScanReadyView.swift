import SwiftUI

/// No photo yet: where the photos will go, then take one, choose one, or type instead. A camera the cook turned
/// off says how to turn it on in the photos' place.
struct ScanReadyView: View {
    let model: ScanModel
    let sources: FridgePhotoSources

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: ShowSize.rowGap) {
                ShowLowerThird(title: .fridgeLive).accessibilityIdentifier("fridge-live-label")
                ScanHeader(title: .scanReadyTitle, identifier: "scan-ready-title", problem: model.problem)
                if model.isCameraOff { CameraOffCard() } else { FridgePhotosEmpty() }
                ScanPhotoWays(model: model, sources: sources)
            }
            .padding(ShowSize.edge)
        }
        .onAppear { model.isCameraOff = sources.camera == .device && CameraAccess.isTurnedOff }
    }
}

#Preview {
    ScanReadyView(model: .preview(), sources: .preview).background { ShowStage() }
}
