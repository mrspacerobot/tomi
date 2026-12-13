import Foundation
import TomiCore

/// Amounts written with Foundation's formatters, never by hand. A count of whole things, and a spoon or a cup, keep
/// a fraction a cook reads (½ lemon, ¼ tsp) through `CountFormat`, with Foundation's symbol for the unit.
nonisolated enum AmountFormat {
    static func text(for amount: Amount) -> String {
        guard let unit = dimension(of: amount.unit) else {
            return CountFormat.text(for: amount.value)
        }
        if keepsFractions(amount.unit), let fraction = CountFormat.fractionText(for: amount.value) {
            return String(localized: .suggestionAmountFraction(fraction, unit.symbol))
        }
        let style = Measurement<Dimension>.FormatStyle(width: .abbreviated, usage: .asProvided)
        return Measurement(value: amount.value, unit: unit).formatted(style)
    }

    /// The unit as Foundation knows it, or nil for a count of whole things.
    private static func dimension(of unit: AmountUnit) -> Dimension? {
        switch unit {
        case .gram: UnitMass.grams
        case .millilitre: UnitVolume.milliliters
        case .cup: UnitVolume.cups
        case .tablespoon: UnitVolume.tablespoons
        case .teaspoon: UnitVolume.teaspoons
        case .piece: nil
        }
    }

    /// Spoons and cups are measured in fractions in a kitchen; grams and millilitres in decimals.
    private static func keepsFractions(_ unit: AmountUnit) -> Bool {
        switch unit {
        case .cup, .tablespoon, .teaspoon: true
        case .gram, .millilitre, .piece: false
        }
    }
}
