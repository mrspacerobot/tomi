import SwiftUI

/// The fridge photos' measurements: the large photo, the thumbnails under it and the marks on it.
nonisolated enum FridgePhotoSize {
    static let display: CGFloat = 330
    /// The largest text size of the labels drawn on and around the photos. They sit in fixed shapes and repeat what
    /// the list of foods says at any size, so they stop growing here and show large when held.
    static let largestLabel = DynamicTypeSize.xxxLarge
    static let emptyHeight: CGFloat = 300
    static let thumbWidth: CGFloat = 66
    static let thumbHeight: CGFloat = 84
    static let badge: CGFloat = 26
    /// How far a photo's cross reaches past its corner: half a touch target, less the cross's own inset.
    static let crossOffset: CGFloat = 14
    static let tick: CGFloat = 30
    static let glyph: CGFloat = 52
    static let dash: CGFloat = 9
    /// The thumbnail strip's inset, so a ring and a remove button are not cut off at its edge.
    static let stripInset: CGFloat = 16
}
