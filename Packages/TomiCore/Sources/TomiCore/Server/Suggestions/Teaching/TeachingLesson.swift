import Foundation

/// The technique's lesson, taught before the cook: its method, what to watch for and the common mistakes, as the
/// graph wrote them. A lesson with an empty part, blank text or a sense outside the graph's list cannot be decoded,
/// and the teaching is kept without it.
public struct TeachingLesson: Hashable, Decodable, Sendable {
    public let how: [String]
    public let cues: [TeachingCue]
    public let mistakes: [TeachingMistake]

    enum CodingKeys: String, CodingKey { case how, cues, mistakes }

    public init(from decoder: any Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        how = try values.decode([String].self, forKey: .how)
        cues = try values.decode([TeachingCue].self, forKey: .cues)
        mistakes = try values.decode([TeachingMistake].self, forKey: .mistakes)
        guard !how.isEmpty, !cues.isEmpty, !mistakes.isEmpty, how.allSatisfy(isTaught) else {
            throw DecodingError.dataCorruptedError(forKey: .how, in: values, debugDescription: "Invalid lesson.")
        }
    }
}

/// Something the cook sees, hears, smells, feels or tastes that tells them how the move is going.
public struct TeachingCue: Hashable, Decodable, Sendable {
    public let sense: TeachingSense
    public let text: String

    enum CodingKeys: String, CodingKey { case sense, text }

    public init(from decoder: any Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        sense = try values.decode(TeachingSense.self, forKey: .sense)
        text = try values.decode(String.self, forKey: .text)
        guard isTaught(text) else {
            throw DecodingError.dataCorruptedError(forKey: .text, in: values, debugDescription: "Invalid cue.")
        }
    }
}

/// The graph's closed list of senses.
public enum TeachingSense: String, Hashable, Decodable, Sendable {
    case see, hear, smell, feel, taste
}

/// A mistake cooks make with the move, and how to avoid it.
public struct TeachingMistake: Hashable, Decodable, Sendable {
    public let mistake: String
    public let fix: String

    enum CodingKeys: String, CodingKey { case mistake, fix }

    public init(from decoder: any Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        mistake = try values.decode(String.self, forKey: .mistake)
        fix = try values.decode(String.self, forKey: .fix)
        guard isTaught(mistake), isTaught(fix) else {
            throw DecodingError.dataCorruptedError(forKey: .fix, in: values, debugDescription: "Invalid mistake.")
        }
    }
}

private func isTaught(_ text: String) -> Bool {
    !text.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
}
