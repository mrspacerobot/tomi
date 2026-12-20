import Foundation
import ImageIO
import Testing
import UIKit

@testable import Tomi

/// A photo taken with the camera leaves the phone with the time and camera it was taken with, as a chosen photo does.
@MainActor
@Suite struct CameraShotTests {
    static let takenAt = "2026:12:20 18:30:00"

    @Test func aCameraPhotoKeepsTheTimeAndCameraItWasTakenWith() throws {
        let shot = CameraShot(image: try #require(UIImage(data: TestPhoto.make())), metadata: cameraDetails)
        let properties = TestPhoto.properties(of: try shot.jpeg())
        let exif = properties[kCGImagePropertyExifDictionary] as? [CFString: Any]
        let tiff = properties[kCGImagePropertyTIFFDictionary] as? [CFString: Any]
        #expect(exif?[kCGImagePropertyExifDateTimeOriginal] as? String == Self.takenAt)
        #expect(tiff?[kCGImagePropertyTIFFModel] as? String == "iPhone 17 Pro")
    }

    @Test func theCamerasOwnTurnDoesNotTurnThePhotoAgain() throws {
        var details = cameraDetails
        details[kCGImagePropertyOrientation as String] = 6
        let shot = CameraShot(image: try #require(UIImage(data: TestPhoto.make())), metadata: details)
        let properties = TestPhoto.properties(of: try shot.jpeg())
        #expect(properties[kCGImagePropertyPixelWidth] as? Int == 64)
        #expect(properties[kCGImagePropertyPixelHeight] as? Int == 48)
    }

    /// What the camera hands over beside the picture, ImageIO's way.
    private var cameraDetails: [String: Any] {
        [
            kCGImagePropertyExifDictionary as String: [kCGImagePropertyExifDateTimeOriginal as String: Self.takenAt],
            kCGImagePropertyTIFFDictionary as String: [kCGImagePropertyTIFFModel as String: "iPhone 17 Pro"],
        ]
    }
}
