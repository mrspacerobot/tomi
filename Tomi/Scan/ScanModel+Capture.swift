import Foundation

extension ScanModel {
    /// What a captured photo does: Tomi reads it in place; a camera the cook turned off says how to turn it on.
    var captureActions: FridgeCaptureActions {
        FridgeCaptureActions(
            photo: { jpeg in Task { await self.add(jpeg: jpeg) } },
            failure: photoFailed,
            cameraOff: { self.isCameraOff = true }
        )
    }
}
