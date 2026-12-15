import SwiftUI

/// The field where the cook types something to keep off their plate that the lists above do not show.
struct AvoidSearchField: View {
    @Binding var query: String
    var editing: FocusState<Bool>.Binding

    var body: some View {
        ShowCard {
            TextField(text: $query, prompt: .showPrompt(.openingAvoidSearch)) { Text(.openingAvoidSearch) }
                .textStyle(.showBody)
                .frame(minHeight: TouchTarget.minimum)
                .contentShape(.interaction, Rectangle())
                .focused(editing)
                .accessibilityIdentifier("avoid-search")
        }
    }
}

#Preview {
    @Previewable @FocusState var editing: Bool
    AvoidSearchField(query: .constant(""), editing: $editing)
        .padding()
        .background { ShowStage() }
}
