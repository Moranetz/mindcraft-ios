import Foundation
import SwiftUI

enum Question: Identifiable, Hashable {
    case multi(prompt: String, sentence: String, options: [String], correctIndex: Int, explanation: String)
    case fill(prompt: String, before: String, after: String, options: [String], correctIndex: Int, explanation: String)
    case wordbank(prompt: String, sentence: String, bank: [String], answer: [String], explanation: String)

    var id: Int {
        var hasher = Hasher()
        hash(into: &hasher)
        return hasher.finalize()
    }

    var prompt: String {
        switch self {
        case .multi(let p, _, _, _, _): return p
        case .fill(let p, _, _, _, _, _): return p
        case .wordbank(let p, _, _, _, _): return p
        }
    }

    var explanation: String {
        switch self {
        case .multi(_, _, _, _, let e): return e
        case .fill(_, _, _, _, _, let e): return e
        case .wordbank(_, _, _, _, let e): return e
        }
    }
}

struct Skill: Identifiable, Hashable {
    enum Status: Hashable { case locked, current, done }

    let id: Int
    let name: String
    let descLine: String
    let sfSymbol: String
    let colorHex: String
    let colorDarkHex: String
    let questions: [Question]
    var status: Status = .locked
    /// 0.0 to 1.0; lesson completion adds 0.2 each, capped at 1.0
    var progress: Double = 0

    var color: Color { Color(hex: colorHex) }
    var colorDark: Color { Color(hex: colorDarkHex) }
}

extension Color {
    init(hex: String) {
        let s = hex.trimmingCharacters(in: CharacterSet(charactersIn: "# "))
        var v: UInt64 = 0
        Scanner(string: s).scanHexInt64(&v)
        let r = Double((v >> 16) & 0xff) / 255.0
        let g = Double((v >> 8) & 0xff) / 255.0
        let b = Double(v & 0xff) / 255.0
        self.init(.sRGB, red: r, green: g, blue: b, opacity: 1.0)
    }
}

@MainActor
final class GameState: ObservableObject {
    @Published var xp: Int = 0
    @Published var hearts: Int = 5
    @Published var streak: Int = 1
    @Published var gems: Int = 30
    @Published var lessonsCompleted: Int = 0
    @Published var skills: [Skill] = []

    init() {
        var initial = QuestionsData.skills
        if let firstIdx = initial.indices.first {
            initial[firstIdx].status = .current
        }
        self.skills = initial
    }

    var currentSkill: Skill? {
        skills.first(where: { $0.status == .current }) ?? skills.last
    }

    var mastered: Int { skills.filter { $0.status == .done }.count }

    /// Apply lesson completion outcome to the game state.
    func completeLesson(skillId: Int, earnedXP: Int, wasPerfect: Bool) {
        xp += earnedXP
        lessonsCompleted += 1
        hearts = 5
        if wasPerfect {
            gems += 5
        }
        guard let idx = skills.firstIndex(where: { $0.id == skillId }) else { return }
        skills[idx].progress = min(1.0, skills[idx].progress + 0.2)
        if skills[idx].progress >= 1.0 {
            skills[idx].status = .done
            if idx + 1 < skills.count, skills[idx + 1].status == .locked {
                skills[idx + 1].status = .current
            }
        }
    }

    func useHeart() {
        hearts = max(0, hearts - 1)
    }

    /// XP formula matches the React source (12 per correct + 5 per maxCombo + 15 perfect bonus).
    static func earnedXP(correctCount: Int, total: Int, maxCombo: Int) -> Int {
        let base = correctCount * 12 + maxCombo * 5
        let perfectBonus = (correctCount == total) ? 15 : 0
        return base + perfectBonus
    }
}
