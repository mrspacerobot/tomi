extension HomeMenuProgress {
    /// The season that holds the focus episode, so Home opens on what the cook is learning now. Every season when
    /// there is no focus or the menu does not name it, so a season is never hidden by a focus that cannot be found.
    public func focused(on focus: SkillID?) -> [HomeCourseProgress] {
        guard let focus else { return courses }
        let holdsFocus = courses.filter { course in course.skills.contains { skill in skill.id == focus } }
        if holdsFocus.isEmpty {
            return courses
        }
        return holdsFocus
    }
}
