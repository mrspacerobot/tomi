import SwiftUI
import TomiCore

/// What the cook sees, hears, smells, feels or tastes when the move is going right, each under its sense.
struct CookingLessonCues: View {
    let cues: [TeachingCue]

    var body: some View {
        ShowCard {
            VStack(alignment: .leading, spacing: ShowSize.gap) {
                SectionHeading(words: .cookingLessonWatchFor)
                    .accessibilityIdentifier("cooking-lesson-watch-for")
                ForEach(Array(cues.enumerated()), id: \.offset) { _, cue in row(cue) }
            }
        }
    }

    private func row(_ cue: TeachingCue) -> some View {
        VStack(alignment: .leading, spacing: Spacing.xxSmall) {
            Text(Self.words(for: cue.sense)).textStyle(.showLabel, color: .showRed)
            Text(verbatim: cue.text).textStyle(.showText)
        }
        .accessibilityElement(children: .combine)
    }

    static func words(for sense: TeachingSense) -> LocalizedStringResource {
        switch sense {
        case .see: .cookingLessonSenseSee
        case .hear: .cookingLessonSenseHear
        case .smell: .cookingLessonSenseSmell
        case .feel: .cookingLessonSenseFeel
        case .taste: .cookingLessonSenseTaste
        }
    }
}
