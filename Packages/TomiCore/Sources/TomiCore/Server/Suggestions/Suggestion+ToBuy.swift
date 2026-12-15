/// What the cook still has to buy, read against the recipe's own lines, so each one can be marked where the cook
/// reads it. The server's missing list decides; the phone only finds where to show it.
extension Suggestion {
    /// Whether the cook still has to buy the food of this ingredient line.
    public func needsBuying(_ line: AdaptedIngredient) -> Bool {
        safePlan.missing.contains { missing in missing.id == line.food.id }
    }

    /// What to buy that no ingredient line of the recipe names. It is shown on its own, so nothing the cook has
    /// to buy is hidden because it has no line to be marked on.
    public var toBuyOutsideRecipe: [NamedOption] {
        let named = Set(recipe.ingredients.map(\.food.id))
        return safePlan.missing.filter { missing in !named.contains(missing.id) }
    }
}
