import Foundation

extension ScanModel {
    /// What a captured photo does: Tomi reads it in place once it arrives; a camera the cook turned off says how to
    /// turn it on.
    var captureActions: FridgeCaptureActions {
        FridgeCaptureActions(
            photo: { arriving in Task { await self.add(arriving) } },
            cameraOff: { self.isCameraOff = $0 }
        )
    }
}
