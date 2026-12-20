import SwiftUI
import TomiCore

/// Every numbered food on the photo, each boxed where the server says it is. A food without a box is only listed.
struct PhotoMarks: View {
    let marks: [PhotoMark]
    let focused: Int?

    var body: some View {
        UnitFrameLayout {
            ForEach(marks.filter { $0.box != nil }) { mark in
                PhotoMarkView(number: mark.number, focus: MarkFocus(number: mark.number, focused: focused))
                    .layoutValue(key: UnitRect.self, value: Self.unit(mark.box))
            }
        }
    }

    private static func unit(_ box: PhotoBox?) -> CGRect {
        guard let box else {
            return UnitRect.defaultValue
        }
        return CGRect(x: box.left, y: box.top, width: box.width, height: box.height)
    }
}
