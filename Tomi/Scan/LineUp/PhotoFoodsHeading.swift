import SwiftUI

struct PhotoFoodsHeading: View {
    let number: Int
    let hasFoods: Bool

    var body: some View {
        ViewThatFits(in: .horizontal) {
            HStack(alignment: .firstTextBaseline) {
                title; Spacer(); hint
            }
            VStack(alignment: .leading, spacing: Spacing.xxSmall) {
                title; hint
            }
        }
    }

    private var title: some View {
        Text(.scanFoodsTitle(number)).textStyle(.cardTitle, color: .stageInk).accessibilityAddTraits(.isHeader)
    }

    @ViewBuilder private var hint: some View {
        if hasFoods {
            Text(.scanFoodsHint).textStyle(.showNote, color: .stageMuted)
        }
    }
}
