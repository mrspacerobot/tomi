import SwiftUI

/// Asks for tonight's special with what the cook confirmed, once Tomi has read every photo. The cupboard staples
/// are added by the server.
struct FindSuggestionsButton: View {
    let model: ScanModel

    var body: some View {
        Button {
            Task { await model.findSuggestions() }
        } label: {
            Text(.confirmFind).frame(maxWidth: .infinity)
        }
        .buttonStyle(ShowPrimaryButtonStyle())
        .disabled(model.isReading)
        .accessibilityIdentifier("confirm-find")
    }
}
