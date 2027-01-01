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

    var rightAnswer: String {
        switch self {
        case let .multi(_, _, options, correct, _): return options[correct]
        case let .fill(_, _, _, options, correct, _): return options[correct]
        case let .wordbank(_, _, _, answer, _): return answer.joined(separator: " ")
        }
    }

    /// The right order, written out for someone who got it wrong.
    var orderLine: String? {
        if case .wordbank(_, _, _, let answer, _) = self { return "The order I'd use: " + answer.joined(separator: " ") }
        return nil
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
    enum Status: String, Codable, Hashable { case locked, current, done }

    let id: Int
    let name: String
    let descLine: String
    let sfSymbol: String
    let colorHex: String
    let colorDarkHex: String
    var questions: [Question]
    var status: Status = .locked
    /// 0.0 to 1.0; lesson completion adds 0.2 each, capped at 1.0
    var progress: Double = 0

    var lessonsDone: Int { Int((progress * 5).rounded()) }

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
    @Published var gems: Int = 30
    @Published var lessonsCompleted: Int = 0
    @Published var skills: [Skill] = []

    private static let saveKey = "mindcraft.gamestate.v1"

    private struct SkillSnap: Codable { var status: String; var progress: Double }
    private struct Snapshot: Codable {
        var xp: Int; var hearts: Int; var gems: Int; var lessonsCompleted: Int
        var skills: [Int: SkillSnap]
    }

    init() {
        var initial = QuestionsData.skills.map { $0.withShuffledQuestions() }
        if let firstIdx = initial.indices.first {
            initial[firstIdx].status = .current
        }
        self.skills = initial
        load()
    }

    /// Restore persisted progress (skill definitions stay code-sourced; only
    /// mutable status/progress + the counters are restored by id).
    private func load() {
        guard let data = UserDefaults.standard.data(forKey: Self.saveKey),
              let snap = try? JSONDecoder().decode(Snapshot.self, from: data) else { return }
        xp = snap.xp; hearts = snap.hearts
        gems = snap.gems; lessonsCompleted = snap.lessonsCompleted
        for i in skills.indices {
            if let s = snap.skills[skills[i].id] {
                if let st = Skill.Status(rawValue: s.status) { skills[i].status = st }
                skills[i].progress = s.progress
            }
        }
    }

    func save() {
        var skillSnaps: [Int: SkillSnap] = [:]
        for s in skills { skillSnaps[s.id] = SkillSnap(status: s.status.rawValue, progress: s.progress) }
        let snap = Snapshot(xp: xp, hearts: hearts, gems: gems,
                            lessonsCompleted: lessonsCompleted, skills: skillSnaps)
        if let data = try? JSONEncoder().encode(snap) {
            UserDefaults.standard.set(data, forKey: Self.saveKey)
        }
    }

    var currentSkill: Skill? {
        skills.first(where: { $0.status == .current }) ?? skills.last
    }

    #if DEBUG
    /// Drives the real save()->load() path and asserts progress survives a cold
    /// round-trip. Run via the RT_SELFTEST launch env var.
    static func roundTripSelfTest() -> String {
        UserDefaults.standard.removeObject(forKey: Self.saveKey)
        let a = GameState()
        a.xp = 99; a.gems = 12; a.lessonsCompleted = 3
        if !a.skills.isEmpty { a.skills[0].status = .done; a.skills[0].progress = 1.0 }
        a.save()
        let b = GameState()
        var f: [String] = []
        if b.xp != 99 { f.append("xp") }
        if b.gems != 12 { f.append("gems") }
        if b.lessonsCompleted != 3 { f.append("lessons") }
        if b.skills.first?.status != .done { f.append("skillStatus") }
        if b.skills.first?.progress != 1.0 { f.append("skillProgress") }
        UserDefaults.standard.removeObject(forKey: Self.saveKey)
        return f.isEmpty ? "PASS" : "FAIL: \(f.joined(separator: ","))"
    }
    #endif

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
        save()
    }

    func useHeart() {
        hearts = max(0, hearts - 1)
        save()
    }

    /// XP formula matches the React source (12 per correct + 5 per maxCombo + 15 perfect bonus).
    static func earnedXP(correctCount: Int, total: Int, maxCombo: Int) -> Int {
        let base = correctCount * 12 + maxCombo * 5
        let perfectBonus = (correctCount == total) ? 15 : 0
        return base + perfectBonus
    }
}

extension Question {
    /// Moves the options around so the right answer isn't always in the same place.
    func withShuffledOptions() -> Question {
        func mixed(_ options: [String], _ correct: Int) -> ([String], Int) {
            let order = Array(options.indices).shuffled()
            return (order.map { options[$0] }, order.firstIndex(of: correct) ?? 0)
        }
        switch self {
        case let .multi(prompt, sentence, options, correct, explanation):
            let (o, c) = mixed(options, correct)
            return .multi(prompt: prompt, sentence: sentence, options: o, correctIndex: c, explanation: explanation)
        case let .fill(prompt, before, after, options, correct, explanation):
            let (o, c) = mixed(options, correct)
            return .fill(prompt: prompt, before: before, after: after, options: o, correctIndex: c, explanation: explanation)
        case .wordbank:
            return self
        }
    }
}

extension Skill {
    func withShuffledQuestions() -> Skill {
        var copy = self
        copy.questions = questions.map { $0.withShuffledOptions() }
        return copy
    }

    /// The first lesson runs in the written order. After that the same eight come back mixed.
    func questionsForNextLesson() -> [Question] {
        let mixed = questions.map { $0.withShuffledOptions() }
        return lessonsDone == 0 ? mixed : mixed.shuffled()
    }
}
