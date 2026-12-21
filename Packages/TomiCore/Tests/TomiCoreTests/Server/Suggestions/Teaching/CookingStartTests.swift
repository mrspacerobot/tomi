import Testing

@testable import TomiCore

/// Every suggested dish can be cooked: the lesson first when there is one, the introduction when the teaching has
/// no lesson, and the preparation at once when there is no teaching the dish can use.
@Suite struct CookingStartTests {
    @Test func aDishWithALessonStartsWithTheLesson() throws {
        let suggestion = try ServerJSON.decode(Suggestion.self, from: TeachingJSON.liveSuggestion)
        #expect(suggestion.teaching?.lesson != nil)
        #expect(suggestion.cookingStart == .lesson)
    }

    @Test func teachingWithoutALessonStartsWithTheIntroduction() throws {
        let suggestion = try ServerJSON.decode(Suggestion.self, from: try #require(TeachingLessonJSON.malformed.first))
        #expect(suggestion.teaching?.lesson == nil)
        #expect(suggestion.cookingStart == .introduction)
    }

    @Test func aDishWithoutTeachingStartsWithItsPreparation() {
        let suggestion = Suggestion.sample(checked: CheckedRestrictions(diet: nil, avoid: []))
        #expect(suggestion.teaching == nil)
        #expect(suggestion.cookingStart == .preparation)
    }

    @Test func aDishWithALeftOutPartStartsWithItsPreparation() throws {
        let shorter = TeachingJSON.liveSuggestion.replacingOccurrences(
            of: #""leftOut": []"#,
            with: "\"leftOut\": [\(GraphJSON.leftOut)]"
        )
        let suggestion = try ServerJSON.decode(Suggestion.self, from: shorter)
        #expect(suggestion.cookingStart == .preparation)
    }
}
