import SwiftUI

/// The dashed red tag on an ingredient the cook still has to buy.
struct ToBuyTag: View {
    var body: some View {
        UseTag(name: String(localized: .suggestionToBuy), kind: .missing)
            .fixedSize()
    }
}

#Preview {
    ShowCard { ToBuyTag() }
        .padding()
        .background { ShowStage() }
}
