import Foundation
import Testing

@testable import TomiCore

/// A suggestion asks its quiz only when its teaching may be offered, under the entry id made when cooking began.
@Suite struct SuggestionQuizTests {
    let entryID = UUID(uuidString: "4e2c2a0e-7e6b-4c7a-9c2b-6e0a3d1f9a11")!

    @Test func theTeachingQuizIsAskedForTheRecipeAndItsGraphVersion() throws {
        let suggestion = try ServerJSON.decode(Suggestion.self, from: TeachingJSON.liveSuggestion)
        let round = try #require(suggestion.quiz(entryID: entryID))
        #expect(round.sitting == QuizJSON.sitting)
        #expect(round.questions.map(\.id) == TeachingQuizExample.ids)
    }

    @Test func aSuggestionWithoutTeachingHasNoQuiz() {
        #expect(Suggestion.sample(checked: CheckedRestrictions(diet: nil, avoid: [])).quiz(entryID: entryID) == nil)
    }

    /// The quiz is written for the technique, so a stand-in swap keeps it (#237).
    @Test func aRecipeWithAStandInSwapKeepsItsQuiz() throws {
        let swapped = TeachingJSON.liveSuggestion.replacingOccurrences(
            of: #""swaps": []"#,
            with: "\"swaps\": [\(GraphJSON.swap)]"
        )
        let suggestion = try ServerJSON.decode(Suggestion.self, from: swapped)
        #expect(suggestion.canOfferTeaching)
        #expect(suggestion.quiz(entryID: entryID) != nil)
    }

    @Test func aRecipeWithALeftOutPartHasNoQuiz() throws {
        let shorter = TeachingJSON.liveSuggestion.replacingOccurrences(
            of: #""leftOut": []"#,
            with: "\"leftOut\": [\(GraphJSON.leftOut)]"
        )
        let suggestion = try ServerJSON.decode(Suggestion.self, from: shorter)
        #expect(!suggestion.canOfferTeaching)
        #expect(suggestion.quiz(entryID: entryID) == nil)
    }

    @Test func aProductionQuizWithADraftQuestionIsNotAsked() throws {
        let suggestion = try ServerJSON.decode(Suggestion.self, from: TeachingJSON.productionWithDraftQuestion)
        #expect(suggestion.quiz(entryID: entryID) == nil)
    }
}
