import SwiftUI

/// The technique's method as numbered steps. VoiceOver reads "Step 1" before each.
struct CookingLessonMethod: View {
    let how: [String]

    var body: some View {
        ShowCard {
            VStack(alignment: .leading, spacing: ShowSize.gap) {
                SectionHeading(words: .cookingLessonHow)
                    .accessibilityIdentifier("cooking-lesson-how")
                ForEach(Array(how.enumerated()), id: \.offset) { index, text in
                    row(number: index + 1, text: text)
                }
            }
        }
    }

    private func row(number: Int, text: String) -> some View {
        HStack(alignment: .firstTextBaseline, spacing: Spacing.small) {
            Text(number, format: .number)
                .textStyle(.cardTitle, color: .showRed)
                .frame(minWidth: ShowSize.stepNumberWidth, alignment: .leading)
                .accessibilityLabel(Text(.playerStep(number)))
            Text(verbatim: text).textStyle(.showText)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .accessibilityElement(children: .combine)
        .accessibilityIdentifier("cooking-lesson-how-\(number)")
    }
}
