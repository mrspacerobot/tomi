import SwiftUI
import TomiCore

/// The button that starts cooking the dish: the technique's lesson or introduction when the dish can be taught,
/// otherwise its preparation and the guided steps. A taught dish rechecks the cook's latest profile when its
/// introduction starts; a dish without teaching goes straight to its preparation, so it is rechecked here first.
struct SuggestionTeachingButton: View {
    let suggestion: Suggestion
    @Binding var path: [HomeRoute]
    @State private var model: CookingIntroductionModel
    @State private var refusal: CookingIntroductionRefusal?
    @State private var startTask: Task<Void, Never>?

    init(suggestion: Suggestion, flow: AppFlowModel, path: Binding<[HomeRoute]>) {
        self.suggestion = suggestion
        self._path = path
        _model = State(initialValue: CookingIntroductionModel(suggestion: suggestion, profile: flow.profile))
    }

    var body: some View {
        Button(action: open) {
            Text(label).frame(maxWidth: .infinity)
        }
        .buttonStyle(ShowPrimaryButtonStyle())
        .disabled(model.isRefreshingProfile)
        .accessibilityIdentifier("cooking-introduction-open")
        .cookingStartAlert($refusal, path: $path)
        .onAppear { model.activate() }
        .onDisappear {
            startTask?.cancel()
            model.cancel()
        }
    }
}

extension SuggestionTeachingButton {
    /// "Learn the technique" when the dish is taught first, "Let's cook it" when it goes straight to its preparation,
    /// and the checking label while the latest profile is read.
    private var label: LocalizedStringResource {
        if model.isRefreshingProfile { return .cookingCheckingProfile }
        if suggestion.cookingStart == .preparation { return .cookingDishOpen }
        return .cookingIntroductionOpen
    }

    private func open() {
        switch suggestion.cookingStart {
        case .lesson: path.append(.lesson(suggestion))
        case .introduction: path.append(.introduction(suggestion))
        case .preparation: startPreparation()
        }
    }

    private func startPreparation() {
        guard startTask == nil else { return }
        startTask = Task { await completePreparation() }
    }

    private func completePreparation() async {
        let result = await model.prepare()
        startTask = nil
        guard !Task.isCancelled, path.last == .suggestion(suggestion) else { return }
        if result == .ready {
            path.append(.preparation(suggestion))
            return
        }
        refusal = result.refusal
    }
}

#Preview {
    if let suggestion = PreviewSuggestion.make() {
        SuggestionTeachingButton(suggestion: suggestion, flow: .preview(), path: .constant([.suggestion(suggestion)]))
            .padding()
            .background { ShowStage() }
    }
}
