/// The part of a whole thing a recipe counts in, as a cook reads it on a printed recipe: ½ a lemon, not 0.5.
nonisolated enum CountFraction: CaseIterable, Sendable {
    case quarter
    case third
    case half
    case twoThirds
    case threeQuarters

    /// How close a count must come to a fraction to be written as it: a third arrives as 0.333.
    private static let tolerance = 0.01

    /// The fraction the part of a count after its whole number is, or nil when it is none of these.
    init?(remainder: Double) {
        let match = Self.allCases.first { fraction in abs(fraction.value - remainder) < Self.tolerance }
        guard let match else {
            return nil
        }
        self = match
    }

    var value: Double {
        switch self {
        case .quarter: 0.25
        case .third: 1.0 / 3.0
        case .half: 0.5
        case .twoThirds: 2.0 / 3.0
        case .threeQuarters: 0.75
        }
    }

    /// The Unicode vulgar fraction, which every language writes the same.
    var glyph: String {
        switch self {
        case .quarter: "\u{00BC}"
        case .third: "\u{2153}"
        case .half: "\u{00BD}"
        case .twoThirds: "\u{2154}"
        case .threeQuarters: "\u{00BE}"
        }
    }
}
