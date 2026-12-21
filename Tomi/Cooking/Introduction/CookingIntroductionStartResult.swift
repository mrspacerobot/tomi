/// The result of checking whether a checked suggestion may enter preparation.
enum CookingIntroductionStartResult: Equatable {
    case ready
    case restrictionsChanged
    case profileUnavailable
    case cancelled

    /// What the cook is told when the check is not passed. Nothing is said for a pass or for a check that was
    /// abandoned.
    var refusal: CookingIntroductionRefusal? {
        switch self {
        case .ready, .cancelled: nil
        case .restrictionsChanged: .restrictionsChanged
        case .profileUnavailable: .profileUnavailable
        }
    }
}
