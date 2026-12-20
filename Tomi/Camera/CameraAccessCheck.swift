import SwiftUI

/// Asks iOS whether the camera is on when the buttons appear and each time Tomi comes back, since the cook may have
/// turned it on or off in Settings meanwhile.
struct CameraAccessCheck: ViewModifier {
    let camera: CameraSource
    let cameraOff: (Bool) -> Void
    @Environment(\.scenePhase) private var scenePhase

    func body(content: Content) -> some View {
        content
            .onAppear(perform: check)
            .onChange(of: scenePhase) { _, phase in
                if phase == .active { check() }
            }
    }

    private func check() {
        guard camera == .device else { return }
        cameraOff(CameraAccess.isTurnedOff)
    }
}
