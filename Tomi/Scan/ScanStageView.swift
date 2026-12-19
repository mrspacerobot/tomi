import SwiftUI

/// The screen for each stage of the scan.
struct ScanStageView: View {
    let model: ScanModel
    let flow: AppFlowModel
    @Binding var path: [HomeRoute]

    private var sources: FridgePhotoSources {
        FridgePhotoSources(photos: flow.services.photos, camera: flow.services.camera)
    }

    var body: some View {
        switch model.stage {
        case .finding: ScanWaitingView()
        case .ready: ScanReadyView(model: model, sources: sources)
        case .confirming: ConfirmView(model: model, sources: sources)
        case .menu(let menu): SuggestionsView(menu: menu, options: flow.profile.listedOptions, path: $path)
        case .nothingTonight: NothingTonightView(model: model, path: $path)
        }
    }
}
