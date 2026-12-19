import Foundation
import TomiCore

extension ScanModel {
    /// Shows the photo at once and reads it in place; the list stays usable while Tomi looks.
    func add(jpeg: Data) async {
        let photo = FridgePhoto(preview: JPEGConverter.preview(from: jpeg))
        photos.append(photo)
        selectedPhoto = photo.id
        problem = nil
        stage = .confirming
        await read(jpeg, into: photo.id)
    }

    /// Takes the photo away, with every food only it showed. With nothing left, the scan starts again.
    func remove(photo id: FridgePhoto.ID) {
        photos.removeAll { $0.id == id }
        list.remove(photo: id)
        if selectedPhoto == id {
            selectedPhoto = photos.last?.id
        }
        if photos.isEmpty && list.items.isEmpty {
            problem = nil
            stage = .ready
        }
    }

    func photoFailed() {
        Self.logger.error("A fridge photo could not be turned into a JPEG")
        problem = ProblemText(JPEGConversionError.unreadable)
    }

    private func read(_ jpeg: Data, into id: FridgePhoto.ID) async {
        do {
            let result = try await api.scan(jpeg: jpeg)
            guard let position = photos.firstIndex(where: { $0.id == id }) else { return }
            photos[position].reading = .read(result)
            list.merge(result.items, from: id)
        } catch {
            Self.logger.error("A fridge photo could not be read: \(String(describing: error), privacy: .public)")
            problem = ProblemText(error)
            photos.firstIndex { $0.id == id }.map { photos[$0].reading = .failed }
        }
    }
}
