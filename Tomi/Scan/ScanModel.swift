import Foundation
import OSLog
import TomiCore

/// The fridge scan from the photos to tonight's menu. Proof of concept: nothing asks the cook yet, and the server
/// keeps every photo. A consent step must come before real cooks use it.
@Observable
final class ScanModel {
    static let logger = Logger(category: .scan)

    var stage = ScanStage.ready
    var problem: ProblemText?
    var list = ConfirmList()
    var photos: [FridgePhoto] = []
    /// The photo shown large, with its foods marked.
    var selectedPhoto: FridgePhoto.ID?
    /// The cook refused the camera; only Settings can turn it on again.
    var isCameraOff = false
    /// Photos chosen whose bytes have not arrived yet, such as one still in iCloud.
    var arrivingPhotos = 0
    let api: any TomiAPI
    let profile: ProfileModel

    init(api: any TomiAPI, profile: ProfileModel) {
        self.api = api
        self.profile = profile
    }

    /// The server labels one kept photo with what the cook confirms, so only a list read from one photo names it.
    var scanID: ScanID? {
        guard photos.count == 1, case .read(let result) = photos[0].reading else {
            return nil
        }
        return result.scanID
    }

    /// A photo is on its way or being read. Tonight's menu waits for it.
    var isReading: Bool {
        arrivingPhotos > 0 || photos.contains { $0.reading == .reading }
    }

    var shownPhoto: FridgePhoto? {
        photos.first { $0.id == selectedPhoto }
    }

    func typeInstead() {
        stage = .confirming
    }

    func fail(_ error: any Error, then next: ScanStage) {
        Self.logger.error("The scan step failed: \(String(describing: error), privacy: .public)")
        problem = ProblemText(error)
        stage = next
    }
}
