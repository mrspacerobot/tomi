import Foundation

/// Which photo of how many: "2 of 3".
struct PhotoPosition: Equatable {
    let number: Int
    let total: Int

    var count: LocalizedStringResource {
        .scanPhotoCount(number, total)
    }
}
