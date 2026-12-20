import Foundation
import Testing
import TomiCore

@testable import Tomi

/// A chosen photo can take a moment to arrive, such as one still in iCloud. Tonight's menu waits for it, and a photo
/// that arrives late never takes the cook away from a menu already shown.
@MainActor
@Suite struct ScanModelArrivingPhotoTests {
    func scan() async throws -> ScanModel {
        let api = FakeTomiAPI(configuration: FakeTomiAPIConfiguration())
        let profile = ProfileModel(api: api, store: InMemoryProgressStore())
        try await profile.load()
        return ScanModel(api: api, profile: profile)
    }

    @Test func aPhotoStillArrivingHoldsBackTonightsMenu() async throws {
        let model = try await scan()
        let held = HeldPhoto()
        let adding = Task { await model.add(held.bytes) }
        await Self.waitUntil { model.isReading }
        #expect(model.isReading)
        #expect(model.photos.isEmpty)
        held.arrive()
        await adding.value
        #expect(model.photos.count == 1)
        #expect(!model.isReading)
    }

    @Test func aPhotoArrivingAfterTheMenuLeavesTheMenuShown() async throws {
        let model = try await scan()
        model.stage = .nothingTonight
        await model.add { PhotoSource.fakePhoto }
        #expect(model.stage == .nothingTonight)
    }

    @Test func aPhotoThatNeverArrivesSaysSoAndHoldsNothingBack() async throws {
        let model = try await scan()
        await model.add { throw URLError(.timedOut) }
        #expect(model.problem != nil)
        #expect(!model.isReading)
        #expect(model.photos.isEmpty)
    }

    private static func waitUntil(_ condition: () -> Bool) async {
        for _ in 0..<1_000 where !condition() {
            await Task.yield()
        }
    }
}

/// A photo whose bytes arrive only when the test says so, as one still downloading from iCloud.
private struct HeldPhoto {
    let stream: AsyncStream<Data>
    let arrival: AsyncStream<Data>.Continuation

    init() {
        (stream, arrival) = AsyncStream.makeStream(of: Data.self)
    }

    func arrive() {
        arrival.yield(PhotoSource.fakePhoto)
    }

    func bytes() async -> Data {
        var next = stream.makeAsyncIterator()
        return await next.next() ?? Data()
    }
}
