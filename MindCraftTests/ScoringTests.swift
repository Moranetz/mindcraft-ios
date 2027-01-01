import XCTest
@testable import MindCraft

/// Locks the scoring/progression math (audit-by-test: verified correct, now guarded).
@MainActor
final class ScoringTests: XCTestCase {

    func testEarnedXPFormula() {
        // 12/correct + 5/maxCombo + 15 perfect bonus
        XCTAssertEqual(GameState.earnedXP(correctCount: 5, total: 5, maxCombo: 3), 90) // 60+15+15
        XCTAssertEqual(GameState.earnedXP(correctCount: 3, total: 5, maxCombo: 2), 46) // 36+10+0
        XCTAssertEqual(GameState.earnedXP(correctCount: 0, total: 5, maxCombo: 0), 0)
    }

    func testPerfectBonusOnlyWhenAllCorrect() {
        let imperfect = GameState.earnedXP(correctCount: 4, total: 5, maxCombo: 4)
        let perfect   = GameState.earnedXP(correctCount: 5, total: 5, maxCombo: 4)
        XCTAssertEqual(perfect - imperfect, 12 + 15, "the 5th correct adds 12, plus the 15 perfect bonus")
    }

    func testCompleteLessonAddsXPRefillsHeartsAndPerfectGems() {
        let g = GameState()
        let xp0 = g.xp, gems0 = g.gems
        g.useHeart(); g.useHeart()                       // drop hearts below 5
        g.completeLesson(skillId: -1, earnedXP: 40, wasPerfect: true)  // skillId -1: no skill, exercises the money math only
        XCTAssertEqual(g.xp, xp0 + 40)
        XCTAssertEqual(g.hearts, 5, "a completed lesson refills hearts")
        XCTAssertEqual(g.gems, gems0 + 5, "perfect lesson awards 5 gems")
    }

    func testFifthLessonFinishesTheSkillAndOpensTheNext() {
        let g = GameState()
        for i in g.skills.indices { g.skills[i].progress = 0; g.skills[i].status = i == 0 ? .current : .locked }
        for n in 1...5 {
            XCTAssertEqual(g.skills[1].status, .locked, "before lesson \(n)")
            g.completeLesson(skillId: g.skills[0].id, earnedXP: 0, wasPerfect: false)
            XCTAssertEqual(g.skills[0].lessonsDone, n)
        }
        XCTAssertEqual(g.skills[0].status, .done)
        XCTAssertEqual(g.currentSkill?.id, g.skills[1].id)
    }

    func testLaterLessonsKeepTheSameEightQuestions() {
        var skill = QuestionsData.skills[0]
        XCTAssertEqual(skill.questionsForNextLesson().map(\.prompt), skill.questions.map(\.prompt), "the first lesson keeps the written order")
        skill.progress = 0.2
        for _ in 0..<20 {
            let next = skill.questionsForNextLesson()
            XCTAssertEqual(next.map(\.prompt).sorted(), skill.questions.map(\.prompt).sorted())
            XCTAssertEqual(next.map(\.rightAnswer).sorted(), skill.questions.map(\.rightAnswer).sorted())
        }
    }

    /// Six puzzles used to repeat the question as their explanation.
    func testEveryQuestionExplainsItself() {
        for q in QuestionsData.skills.flatMap(\.questions) {
            XCTAssertFalse(q.explanation.isEmpty, q.prompt)
            XCTAssertNotEqual(q.explanation, q.prompt)
            if case let .wordbank(_, sentence, bank, answer, explanation) = q {
                XCTAssertNotEqual(explanation, sentence, q.prompt)
                XCTAssertTrue(Set(answer).isSubset(of: Set(bank)), q.prompt)
            }
        }
    }
}
