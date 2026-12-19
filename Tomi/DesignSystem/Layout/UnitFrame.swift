import CoreGraphics

/// A rectangle given as fractions of its container, from the top left corner, turned into points.
nonisolated enum UnitFrame {
    static func place(_ unit: CGRect, in bounds: CGRect) -> CGRect {
        CGRect(
            x: bounds.minX + unit.minX * bounds.width,
            y: bounds.minY + unit.minY * bounds.height,
            width: unit.width * bounds.width,
            height: unit.height * bounds.height
        )
    }
}
