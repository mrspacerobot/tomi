/// A numbered food on a photo: the number on its box matches the number in the list under the photo.
public struct PhotoMark: Identifiable, Equatable, Sendable {
    public let number: Int
    public let item: ScanItem
    /// Around every one of this food the photo shows.
    public private(set) var box: PhotoBox?

    public init(number: Int, item: ScanItem) {
        self.number = number
        self.item = item
        box = item.box
    }

    public var id: Int { number }

    mutating func join(_ other: PhotoBox?) {
        guard let other else { return }
        guard let box else {
            self.box = other
            return
        }
        self.box = box.joined(with: other)
    }
}
