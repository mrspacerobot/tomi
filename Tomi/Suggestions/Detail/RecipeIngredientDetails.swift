import SwiftUI
import TomiCore

/// Under an ingredient's name: the forms it is prepared in, when it has any.
struct RecipeIngredientDetails: View {
    let forms: [NamedOption]

    var body: some View {
        if !forms.isEmpty {
            Text(verbatim: forms.map(\.name).formatted(.list(type: .and)))
                .textStyle(.showNote)
        }
    }
}

#Preview {
    if let line = PreviewSuggestion.make()?.recipe.ingredients.first {
        ShowCard { RecipeIngredientDetails(forms: line.forms) }
            .padding()
            .background { ShowStage() }
    }
}
