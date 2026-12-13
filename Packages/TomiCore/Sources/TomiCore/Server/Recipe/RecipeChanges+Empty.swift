extension RecipeChanges {
    /// True when the server swapped nothing and left nothing out, so there is nothing to tell the cook.
    public var isEmpty: Bool {
        swaps.isEmpty && leftOut.isEmpty
    }
}
