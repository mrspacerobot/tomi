import SwiftUI
import TomiCore

/// The lesson's lower third, the technique's name and the dish it is practised on tonight.
struct CookingLessonHeader: View {
    let suggestion: Suggestion
    let teaching: Teaching

    var body: some View {
        VStack(alignment: .leading, spacing: Spacing.small) {
            ShowLowerThird(title: .cookingLessonLowerThird)
            Text(verbatim: teaching.technique.name).textStyle(.showTitle)
            Text(.cookingLessonPractisedOn(suggestion.title)).textStyle(.showLede, color: .stageMuted)
            DraftTeachingLabel(isDraft: teaching.graphChannel == .draft)
        }
    }
}
