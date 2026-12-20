import Foundation
import UIKit

/// A photo the camera just took, with the time and camera details it hands over beside the picture.
struct CameraShot {
    let image: UIImage
    let metadata: [String: Any]

    /// The small JPEG for the server, carrying the camera's details as a chosen photo carries its own.
    func jpeg() throws -> Data {
        guard let data = image.jpegData(compressionQuality: 1) else {
            throw JPEGConversionError.unreadable
        }
        return try JPEGConverter.jpeg(from: data, adding: metadata)
    }
}
