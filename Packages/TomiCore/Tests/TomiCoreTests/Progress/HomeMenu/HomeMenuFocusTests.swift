import Testing

@testable import TomiCore

/// Home shows the season that holds the cook's focus episode, so the guide opens on what they are learning now.
/// All seasons stays a tap away. Without a focus the guide never hides a season.
@Suite struct HomeMenuFocusTests {
    private let tests = HomeMenuProgressTests()

    @Test func theFocusKeepsOnlyTheSeasonThatHoldsIt() {
        let menu = HomeMenuProgress.make(options: tests.menuOptions(), skills: tests.snapshotSkills())
        #expect(menu.focused(on: "roux").map(\.id) == ["sauces"])
        #expect(menu.focused(on: "eggs").map(\.id) == ["basics"])
    }

    @Test func withoutAFocusEverySeasonShows() {
        let menu = HomeMenuProgress.make(options: tests.menuOptions(), skills: tests.snapshotSkills())
        #expect(menu.focused(on: nil).map(\.id) == ["basics", "sauces"])
    }

    @Test func aFocusListedTwiceKeepsTheFirstSeasonInServerOrder() {
        var options = tests.menuOptions()
        let repeatedSkill = options[1].skills[0]
        options[0].skills.append(repeatedSkill)
        let menu = HomeMenuProgress.make(options: options, skills: tests.snapshotSkills())
        #expect(menu.focused(on: "roux").map(\.id) == ["basics"])
    }

    @Test func aFocusTheMenuDoesNotNameHidesNothing() {
        let menu = HomeMenuProgress.make(options: tests.menuOptions(), skills: tests.snapshotSkills())
        #expect(menu.focused(on: "stocks").map(\.id) == ["basics", "sauces"])
    }
}
