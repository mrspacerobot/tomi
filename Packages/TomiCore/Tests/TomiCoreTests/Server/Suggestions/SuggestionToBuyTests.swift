import Testing

@testable import TomiCore

/// What to buy is marked on the recipe's own lines, and anything to buy without a line is still shown.
@Suite struct SuggestionToBuyTests {
    private func suggestion(missing: String) throws -> Suggestion {
        let plan = GraphJSON.plan.replacing(
            #""missing": [{"id": "ingredient/oil", "name": "Oil"}]"#,
            with: #""missing": "# + missing
        )
        return try ServerJSON.decode(Suggestion.self, from: GraphJSON.suggestion(plan: plan))
    }

    private func line(named name: String, in suggestion: Suggestion) throws -> AdaptedIngredient {
        try #require(suggestion.recipe.ingredients.first { line in line.food.name == name })
    }

    @Test func aLineWhoseFoodIsMissingNeedsBuying() throws {
        let suggestion = try suggestion(missing: #"[{"id": "ingredient/oil", "name": "Oil"}]"#)
        #expect(suggestion.needsBuying(try line(named: "Oil", in: suggestion)))
    }

    @Test func aLineWhoseFoodTheCookHasDoesNotNeedBuying() throws {
        let suggestion = try suggestion(missing: #"[{"id": "ingredient/oil", "name": "Oil"}]"#)
        #expect(!suggestion.needsBuying(try line(named: "Egg", in: suggestion)))
    }

    @Test func somethingToBuyThatNoLineNamesIsKeptToShowOnItsOwn() throws {
        let missing = #"[{"id": "ingredient/oil", "name": "Oil"}, {"id": "ingredient/lemon", "name": "Lemon"}]"#
        let suggestion = try suggestion(missing: missing)
        #expect(suggestion.toBuyOutsideRecipe.map(\.name) == ["Lemon"])
    }

    @Test func nothingIsLeftOverWhenEveryThingToBuyHasALine() throws {
        let suggestion = try suggestion(missing: #"[{"id": "ingredient/oil", "name": "Oil"}]"#)
        #expect(suggestion.toBuyOutsideRecipe.isEmpty)
    }

    @Test func nothingNeedsBuyingWhenNothingIsMissing() throws {
        let suggestion = try suggestion(missing: "[]")
        #expect(suggestion.recipe.ingredients.allSatisfy { line in !suggestion.needsBuying(line) })
    }
}
