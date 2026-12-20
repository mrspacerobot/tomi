import TomiCore

/// Where Tomi is with one photo.
enum FridgePhotoReading: Equatable {
    case reading
    case read(ScanResult)
    /// The server could not read it. The cook can remove it and take another.
    case failed
}
