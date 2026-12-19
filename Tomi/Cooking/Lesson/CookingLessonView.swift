import SwiftUI
import TomiCore

/// The technique lesson, the first thing a cook sees when they choose to cook a dish: what the move is, how it is
/// done, what to watch for and the common mistakes, as the graph wrote them. Then the dish the move is practised on:
/// the button to it is pinned under the lesson, like the recipe's own, so a long lesson never hides the way on.
struct CookingLessonView: View {
    let suggestion: Suggestion
    let teaching: Teaching
    let lesson: TeachingLesson
    @Binding var path: [HomeRoute]

    var body: some View {
        ScrollView { content }
            .accessibilityIdentifier("cooking-lesson")
            .background { ShowStage() }
            .safeAreaInset(edge: .bottom) { continueButton }
            .navigationTitle(Text(.cookingLessonTitle))
            .navigationBarTitleDisplayMode(.inline)
    }

    private var content: some View {
        VStack(alignment: .leading, spacing: Spacing.xLarge) {
            CookingLessonHeader(suggestion: suggestion, teaching: teaching)
            TeachingConceptBox(teaching: teaching)
            CookingLessonMethod(how: lesson.how)
            CookingLessonCues(cues: lesson.cues)
            CookingLessonMistakes(mistakes: lesson.mistakes)
        }
        .padding(Spacing.screenMargin)
    }

    /// Goes on to the dish the move is practised on.
    private var continueButton: some View {
        Button {
            path.append(.introduction(suggestion))
        } label: {
            Text(.cookingLessonContinue).frame(maxWidth: .infinity)
        }
        .buttonStyle(ShowPrimaryButtonStyle())
        .accessibilityIdentifier("cooking-lesson-continue")
        .padding(.horizontal, ShowSize.edge)
        .padding(.top, ShowSize.rowGap)
        .padding(.bottom, ShowSize.gap)
        .background { PinnedActionFade() }
    }
}
