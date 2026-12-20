import Foundation

/// What happens with a fridge photo: its JPEG bytes for the server, which may take a moment to arrive, and whether
/// the cook has turned the camera off.
struct FridgeCaptureActions {
    let photo: (@escaping PhotoArrival) -> Void
    var cameraOff: (Bool) -> Void = { _ in }
}
