import SwiftUI
import Testing

@testable import Tomi

/// The ticket's notches are holes cut into the card, never bumps standing out of its sides (#222).
struct ShowTicketShapeTests {
    private let card = CGRect(x: 0, y: 0, width: 300, height: 160)
    private var ticket: Path { ShowTicketShape().path(in: card) }

    @Test func theMiddleOfTheTicketIsFilled() {
        #expect(ticket.contains(CGPoint(x: card.midX, y: card.midY)))
    }

    @Test func eachSideHasANotchCutIntoIt() {
        let inset = ShowSize.ticketNotch / 2
        #expect(!ticket.contains(CGPoint(x: card.minX + inset, y: card.midY)))
        #expect(!ticket.contains(CGPoint(x: card.maxX - inset, y: card.midY)))
    }

    @Test func nothingStandsOutOfTheSides() {
        let outside = ShowSize.ticketNotch / 2
        #expect(!ticket.contains(CGPoint(x: card.minX - outside, y: card.midY)))
        #expect(!ticket.contains(CGPoint(x: card.maxX + outside, y: card.midY)))
    }
}
