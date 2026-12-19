import Foundation
import Testing
import TomiCore

@testable import Tomi

/// Several photos against the fake server: each read in place, its foods numbered, and removable.
@MainActor
@Suite struct ScanModelPhotoTests {
    func scan() async throws -> ScanModel {
        let api = FakeTomiAPI(configuration: FakeTomiAPIConfiguration())
        let profile = ProfileModel(api: api, store: InMemoryProgressStore())
        try await profile.load()
        return ScanModel(api: api, profile: profile)
    }

    @Test func anotherPhotoAddsItsNewFoodsToTheList() async throws {
        let model = try await scan()
        await model.add(jpeg: PhotoSource.fakePhoto)
        let first = model.list.items.compactMap(\.ingredient?.id)
        await model.add(jpeg: PhotoSource.fakePhoto)
        let both = model.list.items.compactMap(\.ingredient?.id)
        #expect(model.stage == .confirming)
        #expect(both.count == first.count + 2)
        #expect(Set(both).count == both.count)
        #expect(model.selectedPhoto == model.photos.last?.id)
    }

    /// The server labels a kept photo with what the cook confirms, so a list from several photos names none.
    @Test func aListFromSeveralPhotosIsSentWithoutAPhoto() async throws {
        let model = try await scan()
        await model.add(jpeg: PhotoSource.fakePhoto)
        #expect(model.scanID != nil)
        await model.add(jpeg: PhotoSource.fakePhoto)
        #expect(model.scanID == nil)
    }

    @Test func removingAPhotoTakesAwayOnlyTheFoodsItAloneShowed() async throws {
        let model = try await scan()
        await model.add(jpeg: PhotoSource.fakePhoto)
        let first = model.list.items.map(\.label)
        await model.add(jpeg: PhotoSource.fakePhoto)
        model.remove(photo: try #require(model.photos.last?.id))
        #expect(model.list.items.map(\.label) == first)
        #expect(model.scanID != nil)
    }

    @Test func removingTheLastPhotoStartsAgain() async throws {
        let model = try await scan()
        await model.add(jpeg: PhotoSource.fakePhoto)
        model.remove(photo: try #require(model.photos.first?.id))
        #expect(model.stage == .ready)
        #expect(model.list.items.isEmpty)
    }

    @Test func eachPhotoNumbersItsFoodsOnceAndLeavesOutWhatNoRecipeUses() async throws {
        let model = try await scan()
        await model.add(jpeg: PhotoSource.fakePhoto)
        let marks = try #require(model.photos.first).marks
        #expect(marks.map(\.number) == Array(1...marks.count))
        #expect(marks.allSatisfy { $0.item.ingredient != nil })
    }

    @Test func severalOfOneFoodAreMarkedOnceByTheBoxAroundThemAll() {
        let onion = NamedOption(id: "onion-test", name: "Onion")
        let first = PhotoBox(left: 0.5, top: 0.25, width: 0.125, height: 0.125)
        let second = PhotoBox(left: 0.75, top: 0.375, width: 0.25, height: 0.125)
        let items = [first, second].map { ScanItem(label: "onion", ingredient: onion, confidence: 1, box: $0) }
        let photo = FridgePhoto(preview: nil, reading: .read(ScanResult(scanID: "scan", kept: true, items: items)))
        #expect(photo.marks.count == 1)
        #expect(photo.marks.first?.box == first.joined(with: second))
    }
}
