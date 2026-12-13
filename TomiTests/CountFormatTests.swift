import Foundation
import Testing
import TomiCore

@testable import Tomi

/// Counts of whole things read like a printed recipe: ½ a lemon, 1½ onions, never 0.5 or 1.5.
@Suite struct CountFormatTests {
    @Test func aHalfIsWrittenAsAFraction() {
        #expect(CountFormat.text(for: 0.5) == "\u{00BD}")
    }

    @Test func aWholeNumberAndAHalfAreWrittenTogether() {
        #expect(CountFormat.text(for: 1.5) == "1\u{00BD}")
    }

    @Test func aThirdAsTheServerSendsItIsWrittenAsAThird() {
        #expect(CountFormat.text(for: 0.333) == "\u{2153}")
    }

    @Test func threeQuartersAreWrittenAsAFraction() {
        #expect(CountFormat.text(for: 2.75) == "2\u{00BE}")
    }

    @Test func aWholeCountStaysAWholeNumber() {
        #expect(CountFormat.text(for: 4) == 4.formatted())
    }

    @Test func aCountThatIsNoKnownFractionIsWrittenAsANumber() {
        #expect(CountFormat.text(for: 0.4) == 0.4.formatted())
    }

    @Test func aQuarterTeaspoonIsWrittenAsAFraction() {
        #expect(AmountFormat.text(for: Amount(0.25, .teaspoon)) == "\u{00BC} tsp")
    }

    @Test func aWholeTablespoonKeepsFoundationsFormat() {
        #expect(AmountFormat.text(for: Amount(1, .tablespoon)).hasPrefix("1"))
    }

    @Test func gramsAreNeverWrittenAsAFraction() {
        #expect(!AmountFormat.text(for: Amount(0.5, .gram)).contains("\u{00BD}"))
    }

    @Test func aPieceAmountIsWrittenWithItsFraction() {
        #expect(AmountFormat.text(for: Amount(0.5, .piece)) == "\u{00BD}")
    }
}
