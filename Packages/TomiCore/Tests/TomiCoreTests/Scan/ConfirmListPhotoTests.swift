import Foundation
import Testing

@testable import TomiCore

/// Several fridge photos on one list: each adds what is new, and removing one takes away only what it alone showed.
@Suite struct ConfirmListPhotoTests {
    let egg = NamedOption(id: "egg-test", name: "Egg")
    let butter = NamedOption(id: "butter-test", name: "Butter")

    @Test func anotherPhotoAddsWhatIsNewAndLeavesWhatIsThere() {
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
        let (first, second) = (UUID(), UUID())
        var list = ConfirmList()
        list.merge([seen("eggs", egg)], from: first)
        list.merge([seen("eggs", egg), seen("butter", butter)], from: second)
        list.add(NamedOption(id: "typed-test", name: "Rice"))
        list.remove(photo: second)
        #expect(list.items.map(\.label) == ["eggs", "Rice"])
    }

    @Test func aFoodThePhotoShowedAndTheCookTypedStaysWhenThePhotoGoes() {
        let photo = UUID()
        var list = ConfirmList()
        list.merge([seen("butter", butter)], from: photo)
        list.add(butter)
        list.remove(photo: photo)
        #expect(list.items.map(\.label) == ["butter"])
        #expect(list.confirmedIngredients == ["butter-test"])
    }

    @Test func aTypedFoodAPhotoThenShowsStaysWhenThePhotoGoes() {
        let photo = UUID()
        var list = ConfirmList()
        list.add(butter)
        list.merge([seen("butter", butter)], from: photo)
        list.remove(photo: photo)
        #expect(list.items.map(\.label) == ["Butter"])
    }

    private func seen(_ label: String, _ ingredient: NamedOption) -> ScanItem {
        ScanItem(label: label, ingredient: ingredient, confidence: 1)
    }
}
