import SwiftUI

/// The tile after the photos: add another, of a shelf, the door or the cupboard. With a camera the cook chooses
/// between taking one and choosing one; without, it opens their photos.
struct AddPhotoTile: View {
    let model: ScanModel
    let sources: FridgePhotoSources
    @State private var request: CaptureWay?
    @State private var isAsking = false

    private var canTake: Bool { sources.camera.isAvailable && !model.isCameraOff }

    var body: some View {
        Button(action: add) { AddPhotoTileFace() }
            .buttonStyle(.plain)
            .accessibilityLabel(Text(.scanAddPhotoLabel))
            .accessibilityIdentifier("scan-add-photo")
            .confirmationDialog(Text(.scanAddPhotoLabel), isPresented: $isAsking, titleVisibility: .hidden) {
                Button {
                    request = .camera
                } label: {
                    Text(.scanTakePhoto)
                }
                Button {
                    request = .library
                } label: {
                    Text(.scanPickPhoto)
                }
            }
            .fridgeCapture($request, sources: sources, actions: model.captureActions)
    }

    private func add() {
        if canTake {
            isAsking = true
        } else {
            request = .library
        }
    }
}
