import PhotosUI
import SwiftUI
import UIKit

/// Opens the camera or the photo library when `request` is set, asking iOS for the camera the first time, and
/// hands over JPEG bytes for the server. Fake sources hand over the test photo at once.
struct FridgeCapture: ViewModifier {
    @Binding var request: CaptureWay?
    let sources: FridgePhotoSources
    let actions: FridgeCaptureActions
    @State private var isShowingCamera = false
    @State private var isShowingLibrary = false
    @State private var item: PhotosPickerItem?

    func body(content: Content) -> some View {
        content
            .onChange(of: request) { _, way in start(way) }
            .fullScreenCover(isPresented: $isShowingCamera) { CameraPicker(onImage: taken).ignoresSafeArea() }
            .photosPicker(isPresented: $isShowingLibrary, selection: $item, matching: .images)
            .onChange(of: item) { _, picked in load(picked) }
    }

    private func start(_ way: CaptureWay?) {
        guard let way else { return }
        request = nil
        switch way {
        case .camera: openCamera()
        case .library: openLibrary()
        }
    }

    private func openCamera() {
        switch sources.camera {
        case .fixed(let photo): actions.photo(photo)
        case .turnedOff: actions.cameraOff()
        case .device: Task { await askThenOpen() }
        case .unavailable: break
        }
    }

    private func openLibrary() {
        switch sources.photos {
        case .fixed(let photo): actions.photo(photo)
        case .photoLibrary: isShowingLibrary = true
        }
    }

    private func askThenOpen() async {
        if await CameraAccess.granted() {
            isShowingCamera = true
        } else {
            actions.cameraOff()
        }
    }

    private func taken(_ image: UIImage?) {
        isShowingCamera = false
        guard let image else { return }
        guard let data = image.jpegData(compressionQuality: 1), let jpeg = try? JPEGConverter.jpeg(from: data) else {
            actions.failure()
            return
        }
        actions.photo(jpeg)
    }

    private func load(_ picked: PhotosPickerItem?) {
        guard let picked else { return }
        item = nil
        Task {
            do {
                actions.photo(try await Self.jpeg(of: picked))
            } catch {
                actions.failure()
            }
        }
    }

    private static func jpeg(of picked: PhotosPickerItem) async throws -> Data {
        guard let data = try await picked.loadTransferable(type: Data.self) else {
            throw JPEGConversionError.unreadable
        }
        return try JPEGConverter.jpeg(from: data)
    }
}

extension View {
    /// Hosts the camera and the photo library for the buttons inside, which ask for a photo by setting `request`.
    func fridgeCapture(
        _ request: Binding<CaptureWay?>,
        sources: FridgePhotoSources,
        actions: FridgeCaptureActions
    ) -> some View {
        modifier(FridgeCapture(request: request, sources: sources, actions: actions))
    }
}
