import SwiftUI

/// What the cook has tonight. With photos: each one marked and its foods numbered, to tick or untick. Without:
/// Tomi asks, and the cook types. Unsure foods start unticked and only count once the cook ticks them.
struct ConfirmView: View {
    let model: ScanModel
    let sources: FridgePhotoSources
    @State private var typing: TypedItemModel
    @State private var focused: Int?
    @Environment(\.dynamicTypeSize) private var typeSize
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    init(model: ScanModel, sources: FridgePhotoSources) {
        self.model = model
        self.sources = sources
        _typing = State(initialValue: TypedItemModel(api: model.api))
    }

    var body: some View {
        ScrollViewReader { proxy in
            ScrollView { content }
                .scrollDismissesKeyboard(.interactively)
                .safeAreaInset(edge: .bottom) { if !typeSize.isAccessibilitySize { PinnedLineUpFooter(model: model) } }
                .onChange(of: model.selectedPhoto) { focused = nil }
                .onChange(of: focused) { showThePhoto(with: proxy) }
        }
    }

    /// A food tapped in the list is marked on the photo, so the photo comes into view if it has scrolled away.
    private func showThePhoto(with proxy: ScrollViewProxy) {
        guard focused != nil else { return }
        if reduceMotion {
            proxy.scrollTo(PhotoDisplay.anchor)
        } else {
            withAnimation(.snappy) { proxy.scrollTo(PhotoDisplay.anchor) }
        }
    }

    private var content: some View {
        VStack(alignment: .leading, spacing: ShowSize.rowGap) {
            ConfirmHeading(model: model)
            LineUpPhotos(model: model, sources: sources, focused: $focused)
            ConfirmChips(model: model)
            TypedItemField(typing: typing, look: .confirm) { model.list.add($0) }
            if typeSize.isAccessibilitySize { LineUpFooter(model: model) }
        }
        .padding(ShowSize.edge)
    }
}

#Preview {
    ConfirmView(model: .preview(), sources: .preview)
        .background { ShowStage() }
}
