import SwiftUI

/// What the photo showed that matched no ingredient of the server, in one quiet line. A fridge always holds things
/// no recipe needs, so they are named without blame and never counted.
struct NotUsedTonight: View {
    let labels: [String]

    var body: some View {
        if !labels.isEmpty {
            Text(.confirmNotUsed(labels.formatted(.list(type: .and))))
                .textStyle(.showLede, color: .stageMuted)
                .fixedSize(horizontal: false, vertical: true)
                .accessibilityIdentifier("confirm-not-used")
        }
    }
}

#Preview {
    NotUsedTonight(labels: ["a squeezy bottle", "a small tub", "a jar of something"])
        .padding()
        .background { ShowStage() }
}
