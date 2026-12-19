import Testing

@testable import TomiCore

/// The technique's lesson is taught before the cook. It is additive: a lesson that cannot be read is left out, and
/// the introduction and quiz are still taught.
@Suite struct TeachingLessonTests {
    @Test func theLessonKeepsTheGraphTextInOrder() throws {
        let suggestion = try ServerJSON.decode(Suggestion.self, from: TeachingJSON.liveSuggestion)
        let lesson = try #require(suggestion.teaching?.lesson)
        #expect(lesson.how.count == 5)
        #expect(lesson.how.first == "Whisk the eggs with salt until no streaks of white are left.")
        #expect(lesson.cues.map(\.sense) == [.see, .feel])
        #expect(lesson.cues.last?.text == "The spoon leaves a trail that closes slowly.")
        #expect(lesson.mistakes.first?.fix == "Keep the heat low and take the pan off it often.")
    }

    @Test(arguments: TeachingLessonJSON.malformed)
    func aMalformedLessonIsLeftOutAndTheRestIsTaught(_ payload: String) throws {
        let suggestion = try ServerJSON.decode(Suggestion.self, from: payload)
        #expect(suggestion.teaching?.lesson == nil)
        #expect(suggestion.teaching?.introduction.concept == "Gentle curds")
        #expect(suggestion.teaching?.quiz?.count == 4)
        #expect(suggestion.canOfferTeaching)
    }

    @Test func anOlderServerWithoutALessonStillTeaches() throws {
        let suggestion = try ServerJSON.decode(Suggestion.self, from: TeachingLessonJSON.withoutLesson)
        #expect(suggestion.teaching?.lesson == nil)
        #expect(suggestion.canOfferTeaching)
    }
}

enum TeachingLessonJSON {
    static var malformed: [String] {
        let live = TeachingJSON.liveSuggestion
        return [
            live.replacingOccurrences(of: #""sense": "feel""#, with: #""sense": "guess""#),
            live.replacingOccurrences(of: #""The spoon leaves a trail that closes slowly.""#, with: #"" ""#),
            live.replacingOccurrences(
                of: #""Keep the heat low and take the pan off it often.""#,
                with: #""""#
            ),
            live.replacingOccurrences(
                of: #""Whisk the eggs with salt until no streaks of white are left.""#,
                with: "7"
            ),
        ]
    }

    static var withoutLesson: String {
        let live = TeachingJSON.liveSuggestion
        guard let start = live.range(of: #""lesson": {"#), let end = live.range(of: #""quiz": ["#) else { return "{}" }
        var payload = live
        payload.removeSubrange(start.lowerBound..<end.lowerBound)
        return payload
    }
}
