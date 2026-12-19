import Foundation
import Testing
import TomiCore

@testable import Tomi

/// What the cook confirms for tonight.
@MainActor
@Suite struct ConfirmListTests {
    let egg = NamedOption(id: "egg-test", name: "Egg")

    @Test func aTypedIngredientIsAddedTicked() {
        var list = ConfirmList()
        list.add(egg)
        #expect(list.confirmedIngredients == ["egg-test"])
    }

    @Test func addingAnIngredientTwiceTicksTheOneAlreadyThere() {
        var list = ConfirmList(items: [ConfirmItem(ScanItem(label: "eggs", ingredient: egg, confidence: 0.1))])
        #expect(list.confirmedIngredients.isEmpty)
        list.add(egg)
        #expect(list.items.count == 1)
        #expect(list.confirmedIngredients == ["egg-test"])
    }

    @Test func somethingThatMatchedNoIngredientCannotBeTicked() {
        let jar = ConfirmItem(ScanItem(label: "a jar", ingredient: nil, confidence: 1))
        var list = ConfirmList(items: [jar])
        list.toggle(jar.id)
        #expect(!list.items[0].isTicked)
        #expect(list.confirmedIngredients.isEmpty)
    }

    @Test func anotherPhotoAddsWhatIsNewAndLeavesWhatIsThere() {
        let butter = NamedOption(id: "butter-test", name: "Butter")
        let (first, second) = (UUID(), UUID())
        var list = ConfirmList()
        list.merge([seen("eggs", egg)], from: first)
        list.toggle(list.items[0].id)
        list.merge([seen("egg box", egg), seen("butter", butter)], from: second)
        #expect(list.items.map(\.label) == ["eggs", "butter"])
        #expect(list.confirmedIngredients == ["butter-test"], "the egg the cook unticked stays unticked")
    }

    @Test func somethingUnknownSeenOnTwoPhotosIsListedOnce() {
        var list = ConfirmList()
        list.merge([ScanItem(label: "A jar", ingredient: nil, confidence: 1)], from: UUID())
        list.merge([ScanItem(label: "a jar", ingredient: nil, confidence: 1)], from: UUID())
        #expect(list.items.count == 1)
    }

    @Test func removingAPhotoKeepsWhatAnotherPhotoShowedOrTheCookTyped() {
        let butter = NamedOption(id: "butter-test", name: "Butter")
        let (first, second) = (UUID(), UUID())
        var list = ConfirmList()
        list.merge([seen("eggs", egg)], from: first)
        list.merge([seen("eggs", egg), seen("butter", butter)], from: second)
        list.add(NamedOption(id: "typed-test", name: "Rice"))
        list.remove(photo: second)
        #expect(list.items.map(\.label) == ["eggs", "Rice"])
    }

    private func seen(_ label: String, _ ingredient: NamedOption) -> ScanItem {
        ScanItem(label: label, ingredient: ingredient, confidence: 1)
    }
}
