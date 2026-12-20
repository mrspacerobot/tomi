import SwiftUI

/// A quiet line in place of the foods: Tomi is still looking, could not read the photo, or saw nothing to cook.
struct PhotoFoodsNote: View {
    let text: LocalizedStringResource

    var body: some View {
        ShowCard { Text(text).textStyle(.showText, color: .showMuted) }
            .accessibilityIdentifier("scan-foods-note")
    }
}
