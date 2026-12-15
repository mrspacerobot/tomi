import SwiftUI

extension Text {
    /// A text field's placeholder on a show card. The system placeholder colour follows the appearance, but a show
    /// card stays cream in the evening show too, so the system colour would be light on light there.
    static func showPrompt(_ words: LocalizedStringResource) -> Text {
        Text(words).foregroundStyle(ColorRole.showMuted.color)
    }
}
