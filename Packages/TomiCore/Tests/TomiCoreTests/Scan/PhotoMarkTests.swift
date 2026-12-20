import Testing

@testable import TomiCore

/// The foods on one photo, numbered as the list under the photo numbers them.
@Suite struct PhotoMarkTests {
    let onion = NamedOption(id: "onion-test", name: "Onion")
    let egg = NamedOption(id: "egg-test", name: "Egg")

    @Test func eachFoodIsNumberedOnceInTheOrderSeenLeavingOutWhatNoRecipeUses() {
        let items = [seen("onion", onion), ScanItem(label: "a jar", ingredient: nil, confidence: 1), seen("egg", egg)]
        let marks = PhotoMark.marks(for: items)
        #expect(marks.map(\.number) == [1, 2])
        #expect(marks.map(\.item.label) == ["onion", "egg"])
    }

    @Test func severalOfOneFoodAreMarkedOnceByTheBoxAroundThemAll() {
        let first = PhotoBox(left: 0.5, top: 0.25, width: 0.125, height: 0.125)
        let second = PhotoBox(left: 0.75, top: 0.375, width: 0.25, height: 0.125)
        let marks = PhotoMark.marks(for: [seen("onion", onion, first), seen("onion", onion, second)])
        #expect(marks.count == 1)
        #expect(marks.first?.box == first.joined(with: second))
    }

    @Test func aFoodWithoutABoxTakesTheBoxOfAnotherOfIt() {
        let box = PhotoBox(left: 0.5, top: 0.25, width: 0.125, height: 0.125)
        let marks = PhotoMark.marks(for: [seen("onion", onion), seen("onion", onion, box)])
        #expect(marks.first?.box == box)
    }

    private func seen(_ label: String, _ ingredient: NamedOption, _ box: PhotoBox? = nil) -> ScanItem {
        ScanItem(label: label, ingredient: ingredient, confidence: 1, box: box)
    }
}
