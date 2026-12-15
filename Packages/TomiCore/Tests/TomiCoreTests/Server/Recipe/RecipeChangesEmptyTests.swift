import Testing

@testable import TomiCore

/// "What changed for you" is shown only when the server changed something.
@Suite struct RecipeChangesEmptyTests {
    @Test func changesWithASwapAreNotEmpty() throws {
        let changes = try ServerJSON.decode(
            RecipeChanges.self,
            from: #"{"swaps": ["# + GraphJSON.swap + #"], "leftOut": []}"#
        )
        #expect(!changes.isEmpty)
    }

    @Test func changesWithAPartLeftOutAreNotEmpty() throws {
        let changes = try ServerJSON.decode(
            RecipeChanges.self,
            from: #"{"swaps": [], "leftOut": ["# + GraphJSON.leftOut + "]}"
        )
        #expect(!changes.isEmpty)
    }

    @Test func noSwapAndNothingLeftOutIsEmpty() throws {
        let changes = try ServerJSON.decode(RecipeChanges.self, from: #"{"swaps": [], "leftOut": []}"#)
        #expect(changes.isEmpty)
    }
}
