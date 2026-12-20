import SwiftUI
import UIKit

/// The phone's own camera, full screen. It hands back the photo taken with its details, or nil when the cook cancels.
struct CameraPicker: UIViewControllerRepresentable {
    let onShot: (CameraShot?) -> Void

    func makeUIViewController(context: Context) -> UIImagePickerController {
        let picker = UIImagePickerController()
        picker.sourceType = .camera
        picker.cameraCaptureMode = .photo
        picker.delegate = context.coordinator
        return picker
    }

    func updateUIViewController(_ controller: UIImagePickerController, context: Context) {}

    func makeCoordinator() -> Coordinator { Coordinator(onShot: onShot) }

    final class Coordinator: NSObject, UIImagePickerControllerDelegate, UINavigationControllerDelegate {
        let onShot: (CameraShot?) -> Void

        init(onShot: @escaping (CameraShot?) -> Void) { self.onShot = onShot }

        func imagePickerController(
            _ picker: UIImagePickerController,
            didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey: Any]
        ) {
            guard let image = info[.originalImage] as? UIImage else {
                onShot(nil)
                return
            }
            onShot(CameraShot(image: image, metadata: info[.mediaMetadata] as? [String: Any] ?? [:]))
        }

        func imagePickerControllerDidCancel(_ picker: UIImagePickerController) { onShot(nil) }
    }
}
