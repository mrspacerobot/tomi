extension SuggestionsResponse {
    /// The special and the alternatives that could be read. When the server sent suggestions and none could be read,
    /// that is an error: it must not look like a night with nothing to cook.
    static func readSuggestions(
        _ container: KeyedDecodingContainer<CodingKeys>
    ) throws -> (special: Suggestion?, alternatives: [Suggestion]) {
        let sentSpecial = try container.decodeIfPresent(LossySuggestion.self, forKey: offerKey(in: container))
        let sentAlternatives = try container.decode([LossySuggestion].self, forKey: .alternatives)
        let sent = (sentSpecial.map { [$0] } ?? []) + sentAlternatives
        let readable = sent.compactMap(\.suggestion)
        if !sent.isEmpty && readable.isEmpty {
            let context = DecodingError.Context(codingPath: container.codingPath, debugDescription: "No suggestion.")
            throw DecodingError.dataCorrupted(context)
        }
        return (sentSpecial?.suggestion, sentAlternatives.compactMap(\.suggestion))
    }

    /// Tonight's offer is `recommended`. A server from before the rename sends it only as `special`; a server that
    /// sends both is read by the new name, even when that says there is no offer.
    private static func offerKey(in container: KeyedDecodingContainer<CodingKeys>) -> CodingKeys {
        container.contains(.recommended) ? .recommended : .special
    }
}

/// A suggestion that may fail to read without failing the answer around it.
struct LossySuggestion: Decodable {
    let suggestion: Suggestion?

    init(from decoder: any Decoder) throws {
        suggestion = try? Suggestion(from: decoder)
    }
}
