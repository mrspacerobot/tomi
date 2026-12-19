import TomiCore

/// Where the fridge scan is.
enum ScanStage: Equatable {
    /// No photo yet: the cook takes or chooses one, or types instead.
    case ready
    /// The photos with their foods marked, read in place: the cook ticks, unticks and types what they have tonight.
    case confirming
    case finding
    case menu(TonightsMenu)
    /// The server had nothing the cook can cook yet. Not an error.
    case nothingTonight
}
