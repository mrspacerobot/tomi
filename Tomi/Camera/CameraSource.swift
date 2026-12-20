import Foundation
import UIKit

/// Where a fridge photo taken now comes from: the phone's camera, a fixed photo for UI tests, a camera the cook has
/// turned off (for UI tests of that state), or no camera at all, as in the simulator.
nonisolated enum CameraSource: Equatable {
    case device
    case fixed(Data)
    case turnedOff
    case unavailable

    var isAvailable: Bool { self != .unavailable }
}

extension CameraSource {
    /// The phone's camera when it has one.
    @MainActor static var live: CameraSource {
        UIImagePickerController.isSourceTypeAvailable(.camera) ? .device : .unavailable
    }
}
