import SwiftUI

/// Why Tomi picked the dish, in the server's words, said by Tomi himself beside it.
struct RecipeReason: View {
    let reason: String

    var body: some View {
        HStack(alignment: .center, spacing: ShowSize.gap) {
            Text(verbatim: reason)
                .textStyle(.showLede)
                .frame(maxWidth: .infinity, alignment: .leading)
            TomiHostHead(state: .explaining)
                .frame(width: MascotSize.home, height: MascotSize.home)
        }
    }
}

#Preview {
    if let reason = PreviewSuggestion.make()?.reason {
        RecipeReason(reason: reason)
            .padding()
            .background { ShowStage() }
    }
}
