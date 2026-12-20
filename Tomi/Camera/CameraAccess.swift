import AVFoundation

/// Whether the cook lets Tomi use the camera. iOS asks once, the first time the cook taps to take a photo; after a
/// refusal only Settings can change it.
enum CameraAccess {
    /// The cook refused the camera before, or a restriction keeps it off.
    static var isTurnedOff: Bool {
        switch AVCaptureDevice.authorizationStatus(for: .video) {
        case .denied, .restricted: true
        default: false
        }
    }

    /// True when the camera may be used, asking the cook first if iOS has not asked yet.
    static func granted() async -> Bool {
        switch AVCaptureDevice.authorizationStatus(for: .video) {
        case .authorized: true
        case .notDetermined: await AVCaptureDevice.requestAccess(for: .video)
        default: false
        }
    }
}
