import Foundation
import TomiCore

extension ScanModel {
    /// Waits for the photo's bytes, then shows and reads it. Until they arrive it counts as reading.
    func add(_ arriving: PhotoArrival) async {
        arrivingPhotos += 1
        let jpeg = await bytes(of: arriving)
        arrivingPhotos -= 1
        if let jpeg {
            await add(jpeg: jpeg)
        }
    }

    /// Shows the photo at once and reads it in place; the list stays usable while Tomi looks. The first photo opens
    /// the list; one arriving after the cook asked for the menu leaves the menu shown.
    func add(jpeg: Data) async {
        let photo = FridgePhoto(preview: JPEGConverter.preview(from: jpeg))
        photos.append(photo)
        selectedPhoto = photo.id
        problem = nil
        if stage == .ready {
            stage = .confirming
        }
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

    private func bytes(of arriving: PhotoArrival) async -> Data? {
        do {
            return try await arriving()
        } catch {
            Self.logger.error("A fridge photo did not arrive: \(String(describing: error), privacy: .public)")
            problem = ProblemText(error as? JPEGConversionError ?? .unreadable)
            return nil
        }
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
