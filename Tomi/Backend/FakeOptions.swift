import Foundation
import TomiCore

/// What the fake server's option lists leave out on purpose. The lists themselves are the fixture
/// `fake-options.json`, with test words that are never shown to a real cook.
nonisolated enum FakeOptions {
    /// What the fake photo shows that no ingredient matches, as every real fridge holds things no recipe needs.
    static let unknownThings = ["a jar of something", "a squeezy bottle", "a small tub"]
    /// An avoid id the fake lists do not name, as one saved by a newer server would be.
    static let unlistedSavedItem: OptionID = "fake-from-a-newer-server"
}
