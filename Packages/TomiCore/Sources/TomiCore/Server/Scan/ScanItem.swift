/// One thing the server's model saw in a fridge photo.
public struct ScanItem: Hashable, Codable, Sendable {
    /// What the model called it, in its own words.
    public let label: String
    /// The ingredient of the server's table it matched, or nil when it matched none.
    /// Only an item with an ingredient can be used for tonight's special.
    public let ingredient: NamedOption?
    /// How sure the model was, from 0 to 1.
    public let confidence: Double
    /// Where it is in the photo, or nil when the server did not say or said it in a shape that cannot be trusted.
    public let box: PhotoBox?

    public init(label: String, ingredient: NamedOption?, confidence: Double, box: PhotoBox? = nil) {
        self.label = label
        self.ingredient = ingredient
        self.confidence = confidence
        self.box = box
    }

    /// A box that cannot be read, or lies outside the photo, is dropped; the food is kept.
    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        label = try container.decode(String.self, forKey: .label)
        ingredient = try container.decodeIfPresent(NamedOption.self, forKey: .ingredient)
        confidence = try container.decode(Double.self, forKey: .confidence)
        box = Self.trusted(try? container.decodeIfPresent(PhotoBox.self, forKey: .box))
    }

    private static func trusted(_ box: PhotoBox?) -> PhotoBox? {
        guard let box, box.isInsideThePhoto else {
            return nil
        }
        return box
    }
}
