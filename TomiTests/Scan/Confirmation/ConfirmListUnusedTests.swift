import Testing
import TomiCore

@testable import Tomi

/// What the photo showed that no ingredient of the server matched: named once, quietly, never counted.
@MainActor
@Suite struct ConfirmListUnusedTests {
    let egg = NamedOption(id: "egg-test", name: "Egg")

    @Test func namesWhatMatchedNoIngredientInTheOrderSeen() {
        let list = ConfirmList(items: [unmatched("a squeezy bottle"), matched("eggs"), unmatched("a small tub")])
        #expect(list.unusedLabels == ["a squeezy bottle", "a small tub"])
    }

    @Test func namesEachThingOnceWhateverItsCase() {
        let list = ConfirmList(items: [unmatched("a small tub"), unmatched("A Small Tub")])
        #expect(list.unusedLabels == ["a small tub"])
    }

    @Test func namesNothingWhenEverythingMatched() {
        let list = ConfirmList(items: [matched("eggs")])
        #expect(list.unusedLabels.isEmpty)
    }

    private func unmatched(_ label: String) -> ConfirmItem {
        ConfirmItem(ScanItem(label: label, ingredient: nil, confidence: 1))
    }

    private func matched(_ label: String) -> ConfirmItem {
        ConfirmItem(ScanItem(label: label, ingredient: egg, confidence: 1))
    }
}
