import SwiftUI
import TomiCore

/// The mistakes cooks make with the move, each with what to do instead.
struct CookingLessonMistakes: View {
    let mistakes: [TeachingMistake]

    var body: some View {
        ShowCard {
            VStack(alignment: .leading, spacing: ShowSize.gap) {
                SectionHeading(words: .cookingLessonMistakes)
                    .accessibilityIdentifier("cooking-lesson-mistakes")
                ForEach(Array(mistakes.enumerated()), id: \.offset) { _, mistake in row(mistake) }
            }
        }
    }

    private func row(_ mistake: TeachingMistake) -> some View {
        VStack(alignment: .leading, spacing: Spacing.xxSmall) {
            Text(verbatim: mistake.mistake).textStyle(.showText)
            Text(.cookingLessonFix(mistake.fix)).textStyle(.showText, color: .showMuted)
        }
        .accessibilityElement(children: .combine)
    }
}
