extension PhotoMark {
    /// The foods Tomi can cook with, each once, numbered from 1 in the order seen, as marked on the photo.
    /// Several of one food, each boxed, are marked by the box around them all.
    public static func marks(for items: [ScanItem]) -> [PhotoMark] {
        var marks: [PhotoMark] = []
        for item in items {
            guard let ingredient = item.ingredient else { continue }
            if let position = marks.firstIndex(where: { $0.item.ingredient?.id == ingredient.id }) {
                marks[position].join(item.box)
            } else {
                marks.append(PhotoMark(number: marks.count + 1, item: item))
            }
        }
        return marks
    }
}
