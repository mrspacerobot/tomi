import Foundation

/// A count of whole things, such as lemons or eggs. A quarter, a third, a half, two thirds or three quarters is
/// written as a fraction (1½), any other count with Foundation's number format.
nonisolated enum CountFormat {
    static func text(for count: Double) -> String {
        guard let fraction = fractionText(for: count) else {
            return count.formatted()
        }
        return fraction
    }

    /// The count written with its fraction (½, 1¼), or nil when it is whole or no fraction a cook reads.
    static func fractionText(for count: Double) -> String? {
        let whole = count.rounded(.down)
        guard let fraction = CountFraction(remainder: count - whole) else {
            return nil
        }
        if whole == 0 {
            return fraction.glyph
        }
        return Int(whole).formatted() + fraction.glyph
    }
}
