/// Whether the cook is looking for one food on the photo: this one, another one, or none.
enum MarkFocus: Equatable {
    case none
    case this
    case another

    init(number: Int, focused: Int?) {
        guard let focused else {
            self = .none
            return
        }
        if focused == number {
            self = .this
        } else {
            self = .another
        }
    }
}
