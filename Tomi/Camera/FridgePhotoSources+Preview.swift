extension FridgePhotoSources {
    /// The fake photo from both, for previews.
    static var preview: FridgePhotoSources {
        FridgePhotoSources(photos: .fixed(PhotoSource.fakePhoto), camera: .fixed(PhotoSource.fakePhoto))
    }
}
