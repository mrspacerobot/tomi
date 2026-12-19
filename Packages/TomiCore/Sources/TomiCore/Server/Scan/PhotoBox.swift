/// Where a food is in a fridge photo, as fractions of the photo's width and height from its top left corner.
public struct PhotoBox: Hashable, Codable, Sendable {
    public let left: Double
    public let top: Double
    public let width: Double
    public let height: Double

    public init(left: Double, top: Double, width: Double, height: Double) {
        self.left = left
        self.top = top
        self.width = width
        self.height = height
    }

    /// The smallest box around both.
    public func joined(with other: PhotoBox) -> PhotoBox {
        let newLeft = min(left, other.left)
        let newTop = min(top, other.top)
        let right = max(left + width, other.left + other.width)
        let bottom = max(top + height, other.top + other.height)
        return PhotoBox(left: newLeft, top: newTop, width: right - newLeft, height: bottom - newTop)
    }

    /// A box that encloses part of the photo and stays inside it. Anything else marks the wrong place.
    var isInsideThePhoto: Bool {
        let tolerance = 0.001
        guard width > 0, height > 0, left >= 0, top >= 0 else {
            return false
        }
        return left + width <= 1 + tolerance && top + height <= 1 + tolerance
    }

    enum CodingKeys: String, CodingKey {
        case left = "x"
        case top = "y"
        case width
        case height
    }
}
