import SwiftUI

struct TypedItemTextField: View {
    @Binding var text: String
    let look: TypedItemLook
    let submit: () -> Void

    var body: some View {
        ShowCard {
            TextField(text: $text, prompt: .showPrompt(look.prompt)) { Text(look.prompt) }
                .textStyle(.showBody)
                .frame(minHeight: TouchTarget.minimum)
                .contentShape(.interaction, Rectangle())
                .onSubmit(submit)
                .accessibilityIdentifier(look.identifierPrefix + "-type")
        }
    }
}

#Preview {
    TypedItemTextField(text: .constant(""), look: .cupboard, submit: {})
        .padding()
        .background { ShowStage() }
}
