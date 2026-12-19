extension FridgePhoto {
    /// The fake photo as the fake server reads it, for previews.
    static var preview: FridgePhoto {
        FridgePhoto(
            preview: JPEGConverter.preview(from: PhotoSource.fakePhoto),
            reading: .read(FakeServerData().scan())
        )
    }
}
