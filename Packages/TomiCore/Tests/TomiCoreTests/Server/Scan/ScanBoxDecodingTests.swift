import Testing

@testable import TomiCore

/// Where the server says each food is in the photo. A box the app cannot trust is dropped, never the food.
@Suite struct ScanBoxDecodingTests {
    func firstItem(box: String) throws -> ScanItem {
        let json =
            #"{"scanId": "scan-1", "kept": true, "items": [{"label": "eggs", "ingredient": null, "confidence": 0.9"#
            + box + "}]}"
        let result = try ServerJSON.decode(ScanResult.self, from: json)
        return try #require(result.items.first)
    }

    @Test func aBoxIsReadAsFractionsOfThePhoto() throws {
        let item = try firstItem(box: #", "box": {"x": 0.25, "y": 0.1, "width": 0.5, "height": 0.3}"#)
        #expect(item.box == PhotoBox(left: 0.25, top: 0.1, width: 0.5, height: 0.3))
    }

    @Test func anItemWithoutABoxHasNone() throws {
        #expect(try firstItem(box: "").box == nil)
    }

    @Test(arguments: [
        #", "box": {"x": 0.25, "y": 0.1, "width": 0, "height": 0.3}"#,
        #", "box": {"x": -0.2, "y": 0.1, "width": 0.5, "height": 0.3}"#,
        #", "box": {"x": 0.8, "y": 0.1, "width": 0.5, "height": 0.3}"#,
        #", "box": {"x": 0.2, "y": 0.1}"#,
        #", "box": [100, 250, 600, 750]"#,
    ])
    func aBoxOutsideThePhotoOrInAnotherShapeIsDroppedAndTheFoodKept(box: String) throws {
        let item = try firstItem(box: box)
        #expect(item.box == nil)
        #expect(item.label == "eggs")
    }
}
