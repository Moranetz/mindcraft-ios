import SwiftUI

struct HomeTab: View {
    @EnvironmentObject var game: GameState
    @State private var lesson: LessonId? = nil

    var body: some View {
        ScrollView {
            VStack(spacing: 14) {
                Text("MindCraft")
                    .font(MCTheme.slab(38, .largeTitle))
                    .foregroundStyle(.white)
                    .accessibilityAddTraits(.isHeader)
                if let skill = game.currentSkill {
                    Box {
                        VStack(spacing: 16) {
                            VStack(spacing: 4) {
                                Text("Ready for \(skill.name)?")
                                    .font(MCTheme.slab(24))
                                    .multilineTextAlignment(.center)
                                    .fixedSize(horizontal: false, vertical: true)
                                Text(skill.status == .done ? "You finished all seven" : "Lesson \(skill.lessonsDone + 1) of 5")
                                    .font(.subheadline.weight(.semibold))
                            }
                            .foregroundStyle(MCTheme.ink)
                            YesAlsoYes { lesson = LessonId(id: skill.id) }
                        }
                    }
                }
                ForEach(Array(game.skills.enumerated()), id: \.element.id) { i, skill in
                    SkillRow(skill: skill, before: i > 0 ? game.skills[i - 1].name : nil) {
                        lesson = LessonId(id: skill.id)
                    }
                }
            }
            .padding(.horizontal, 16)
            .padding(.top, 8)
            .padding(.bottom, 28)
            .frame(maxWidth: 560)
            .frame(maxWidth: .infinity)
        }
        .background(FieldBackground())
        #if DEBUG
        .onAppear {
            let args = ProcessInfo.processInfo.arguments
            if let i = args.firstIndex(of: "-openLesson"), i + 1 < args.count, let id = Int(args[i + 1]) {
                lesson = LessonId(id: id)
            }
        }
        #endif
        .fullScreenCover(item: $lesson) { item in
            LessonScreen(skillId: item.id) { lesson = nil }
                .environmentObject(game)
        }
    }
}

private struct LessonId: Identifiable { let id: Int }

struct SkillRow: View {
    let skill: Skill
    let before: String?
    let action: () -> Void

    private var locked: Bool { skill.status == .locked }

    private var line: String {
        switch skill.status {
        case .locked: return "Finish \(before ?? "the one above") first"
        case .done: return "Finished"
        case .current: return skill.descLine
        }
    }

    var body: some View {
        Button(action: action) {
            Plate(fill: locked ? Color(hex: "D9D3F2") : MCTheme.plate) {
                HStack(spacing: 14) {
                    Dome(color: locked ? MCTheme.unlit : skill.color, size: 58,
                         symbol: locked ? "lock.fill" : skill.status == .done ? "checkmark" : skill.sfSymbol, down: locked)
                    VStack(alignment: .leading, spacing: 5) {
                        Text(skill.name).font(MCTheme.slab(18, .headline))
                        Text(line).font(.subheadline)
                        if !locked { LessonBars(done: skill.lessonsDone, color: MCTheme.green).padding(.top, 2) }
                    }
                    .multilineTextAlignment(.leading)
                    .frame(maxWidth: .infinity, alignment: .leading)
                }
                .padding(12)
            }
        }
        .buttonStyle(PressStyle())
        .disabled(locked)
        .accessibilityLabel("\(skill.name). \(line)\(locked ? "" : ". \(skill.lessonsDone) of 5 lessons")")
    }
}
