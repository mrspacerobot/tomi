import SwiftUI

/// The three ways to show Tomi the fridge: take a photo, choose one, or type. Without a camera, choosing leads.
struct ScanPhotoWays: View {
    let model: ScanModel
    let sources: FridgePhotoSources
    @State private var request: CaptureWay?

    var body: some View {
        VStack(alignment: .leading, spacing: Spacing.xSmall) {
            if canTake { takePhoto }
            choosePhoto
            Button(action: model.typeInstead) { Text(.scanTypeInstead) }
                .buttonStyle(ShowSecondaryButtonStyle())
                .accessibilityIdentifier("scan-type-instead")
        }
        .fridgeCapture($request, sources: sources, actions: model.captureActions)
    }

    private var canTake: Bool {
        sources.camera.isAvailable && !model.isCameraOff
    }

    private var takePhoto: some View {
        Button {
            request = .camera
        } label: {
            Label(.scanTakePhoto, systemImage: "camera.fill").frame(maxWidth: .infinity)
        }
        .buttonStyle(ShowPrimaryButtonStyle())
        .accessibilityIdentifier("scan-take-photo")
    }

    @ViewBuilder private var choosePhoto: some View {
        let button = Button {
            request = .library
        } label: {
            Text(.scanPickPhoto).frame(maxWidth: .infinity)
        }
        .accessibilityIdentifier("scan-pick-photo")
        if canTake {
            button.buttonStyle(ShowSecondaryButtonStyle())
        } else {
            button.buttonStyle(ShowPrimaryButtonStyle())
        }
    }
}
