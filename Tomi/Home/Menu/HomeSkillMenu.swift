import SwiftUI
import TomiCore

/// Joins the server catalog and snapshot. Home can focus on the season the snapshot names.
struct HomeSkillMenu: View {
    let options: [OptionCourse]
    let skills: [SnapshotSkill]?
    var focus: SkillID?
    var titleIdentifier = "home-season-title"
    var includesTitle = true

    var body: some View {
        VStack(alignment: .leading, spacing: ShowSize.rowGap) {
            if includesTitle {
                Text(.guideAllSeasons).textStyle(.showTitle).accessibilityIdentifier(titleIdentifier)
            }
            ForEach(courses) { course in
                HomeCourseSection(course: course)
            }
        }
        .accessibilityElement(children: .contain)
        .accessibilityIdentifier("home-menu")
    }

    private var courses: [HomeCourseProgress] {
        HomeMenuProgress.make(options: options, skills: skills).focused(on: focus)
    }
}

#Preview {
    HomeSkillMenu(options: HomeMenuPreviewData.options, skills: HomeMenuPreviewData.skills)
        .padding().background { ShowStage() }
}
