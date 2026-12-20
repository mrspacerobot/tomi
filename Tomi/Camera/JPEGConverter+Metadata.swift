import Foundation
import ImageIO

nonisolated extension JPEGConverter {
    /// The photo's own properties (place, time, camera) and what the camera added, made to fit the shrunken picture.
    static func properties(of source: CGImageSource, adding taken: [String: Any]) -> [CFString: Any] {
        var all = CGImageSourceCopyPropertiesAtIndex(source, 0, nil) as? [CFString: Any] ?? [:]
        for (key, value) in taken {
            all[key as CFString] = merged(all[key as CFString], value)
        }
        for key in staleAfterResizing {
            all[key] = nil
        }
        removeStaleDetails(from: &all)
        return all
    }

    /// A dictionary of details is joined key by key, the camera's word winning; anything else is the camera's.
    private static func merged(_ own: Any?, _ taken: Any) -> Any {
        guard let own = own as? [CFString: Any], let taken = taken as? [String: Any] else {
            return taken
        }
        var details = own
        for (key, value) in taken {
            details[key as CFString] = value
        }
        return details
    }

    /// The shrunken picture is already turned upright and has its own size, so the original's no longer apply.
    private static var staleAfterResizing: [CFString] {
        [kCGImagePropertyOrientation, kCGImagePropertyPixelWidth, kCGImagePropertyPixelHeight]
    }

    private static var staleDetails: [(dictionary: CFString, keys: [CFString])] {
        [
            (kCGImagePropertyTIFFDictionary, [kCGImagePropertyTIFFOrientation]),
            (
                kCGImagePropertyExifDictionary,
                [kCGImagePropertyExifPixelXDimension, kCGImagePropertyExifPixelYDimension]
            ),
        ]
    }

    private static func removeStaleDetails(from properties: inout [CFString: Any]) {
        for (dictionary, keys) in staleDetails {
            guard var details = properties[dictionary] as? [CFString: Any] else {
                continue
            }
            for key in keys {
                details[key] = nil
            }
            properties[dictionary] = details
        }
    }
}
