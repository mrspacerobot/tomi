/// Where cooking a suggested dish begins. Every dish can be cooked step by step; teaching only adds what comes first.
public enum CookingStart: Equatable, Sendable {
    /// The technique's lesson, then its introduction.
    case lesson
    /// The technique's introduction, when the teaching has no lesson.
    case introduction
    /// The preparation at once, when the dish comes without teaching it can use.
    case preparation
}

extension Suggestion {
    public var cookingStart: CookingStart {
        guard canOfferTeaching else {
            return .preparation
        }
        if teaching?.lesson != nil {
            return .lesson
        }
        return .introduction
    }
}
