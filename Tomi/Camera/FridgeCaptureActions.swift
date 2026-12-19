import Foundation

/// What happens with a fridge photo: JPEG bytes for the server, a photo that could not be read, or a camera the
/// cook has turned off.
struct FridgeCaptureActions {
    let photo: (Data) -> Void
    let failure: () -> Void
    var cameraOff: () -> Void = {}
}
