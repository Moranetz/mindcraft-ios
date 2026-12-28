import SwiftUI

struct LessonScreen: View {
    @EnvironmentObject var game: GameState
    let skillId: Int
    let onClose: () -> Void

    @State private var idx: Int = 0
    @State private var hearts: Int = 5
    @State private var combo: Int = 0
    @State private var maxCombo: Int = 0
    @State private var correctCount: Int = 0
    @State private var answered: Bool = false
    @State private var wasCorrect: Bool = false
    @State private var dead: Bool = false
    @State private var showResult: Bool = false

    var skill: Skill {
        game.skills.first { $0.id == skillId } ?? game.skills[0]
    }

    var questions: [Question] {
        skill.questions
    }

    var totalQ: Int { questions.count }

    var progress: Double {
        min(0.1 + Double(idx) / Double(totalQ) * 0.9, 1.0)
    }

    var body: some View {
        ZStack {
            MCTheme.bg.ignoresSafeArea()
            if showResult {
                LessonComplete(
                    skillId: skillId,
                    correct: correctCount,
                    total: totalQ,
                    maxCombo: maxCombo,
                    onClose: {
                        let earned = GameState.earnedXP(correctCount: correctCount, total: totalQ, maxCombo: maxCombo)
                        game.completeLesson(skillId: skillId, earnedXP: earned, wasPerfect: correctCount == totalQ)
                        onClose()
                    }
                )
            } else if dead {
                LessonDead(onClose: onClose)
            } else {
                VStack(spacing: 0) {
                    // Header
                    HStack(spacing: 12) {
                        Button {
                            onClose()
                        } label: {
                            Image(systemName: "xmark")
                                .font(.system(size: 16, weight: .heavy))
                                .foregroundStyle(MCTheme.textSec)
                                .padding(8)
                        }
                        .accessibilityLabel("Close lesson")
                        GeometryReader { geo in
                            ZStack(alignment: .leading) {
                                Capsule().fill(MCTheme.bgLight)
                                Capsule()
                                    .fill(MCTheme.success)
                                    .frame(width: progress * geo.size.width)
                                    .animation(.easeOut(duration: 0.3), value: progress)
                            }
                        }
                        .frame(height: 10)
                        .accessibilityElement()
                        .accessibilityLabel("Question \(idx + 1) of \(totalQ)")
                        HStack(spacing: 4) {
                            Image(systemName: "heart.fill")
                                .foregroundStyle(MCTheme.danger)
                            Text("\(hearts)")
                                .font(.system(size: 14, weight: .heavy))
                                .foregroundStyle(MCTheme.text)
                        }
                        .accessibilityElement(children: .ignore)
                        .accessibilityLabel("\(hearts) heart\(hearts == 1 ? "" : "s") left")
                    }
                    .padding(.horizontal, 14)
                    .padding(.top, 12)

                    if combo >= 2 {
                        HStack(spacing: 6) {
                            Image(systemName: "bolt.fill").foregroundStyle(MCTheme.primary)
                            Text("Combo × \(combo)")
                                .font(.system(size: 14, weight: .heavy))
                                .foregroundStyle(MCTheme.primary)
                        }
                        .padding(.top, 8)
                    }

                    ScrollView {
                        VStack(spacing: 14) {
                            QuestionView(
                                question: questions[idx],
                                answered: answered,
                                wasCorrect: wasCorrect,
                                onAnswer: { isCorrect in
                                    handleAnswer(isCorrect: isCorrect)
                                }
                            )
                            // Force a fresh view identity per question. Without
                            // this, two consecutive same-type questions reuse the
                            // same view and leak @State (e.g. a stale selected
                            // option highlight or a pre-filled word-bank tray).
                            .id(idx)
                        }
                        .padding(.horizontal, 14)
                        .padding(.top, 18)
                    }

                    if answered {
                        VStack(alignment: .leading, spacing: 10) {
                            HStack(spacing: 8) {
                                Image(systemName: wasCorrect ? "checkmark.circle.fill" : "xmark.circle.fill")
                                    .foregroundStyle(wasCorrect ? MCTheme.success : MCTheme.danger)
                                Text(wasCorrect ? "Correct" : "Not quite")
                                    .font(.system(size: 16, weight: .heavy))
                                    .foregroundStyle(wasCorrect ? MCTheme.success : MCTheme.danger)
                                Spacer()
                            }
                            if !wasCorrect, let line = questions[idx].orderLine {
                                Text(line)
                                    .font(.system(size: 13, weight: .bold))
                                    .foregroundStyle(MCTheme.text)
                                    .fixedSize(horizontal: false, vertical: true)
                            }
                            Text(questions[idx].explanation)
                                .font(.system(size: 13))
                                .foregroundStyle(MCTheme.text)
                                .fixedSize(horizontal: false, vertical: true)
                            Button("Continue") {
                                handleContinue()
                            }
                            .buttonStyle(MCPrimaryButtonStyle(
                                fill: wasCorrect ? MCTheme.success : MCTheme.accent,
                                shadow: wasCorrect ? MCTheme.successDark : MCTheme.accentDark
                            ))
                        }
                        .padding(16)
                        .background(
                            (wasCorrect ? MCTheme.success : MCTheme.danger).opacity(0.10)
                        )
                    }
                }
            }
        }
        .onAppear {
            game.hearts = 5   // every lesson starts full, as the out-of-hearts screen says
            hearts = game.hearts
        }
    }

    private func handleAnswer(isCorrect: Bool) {
        guard !answered else { return }
        answered = true
        wasCorrect = isCorrect
        // The result opens below the answers, where VoiceOver wouldn't notice it.
        UIAccessibility.post(notification: .announcement,
                             argument: [isCorrect ? "Correct." : "Not quite.", isCorrect ? nil : questions[idx].orderLine,
                                        questions[idx].explanation].compactMap { $0 }.joined(separator: " "))
        if isCorrect {
            combo += 1
            maxCombo = max(maxCombo, combo)
            correctCount += 1
            let g = UINotificationFeedbackGenerator()
            g.notificationOccurred(.success)
        } else {
            combo = 0
            hearts = max(0, hearts - 1)
            game.useHeart()
            let g = UINotificationFeedbackGenerator()
            g.notificationOccurred(.error)
            if hearts <= 0 {
                dead = true
            }
        }
    }

    private func handleContinue() {
        let ni = idx + 1
        answered = false
        wasCorrect = false
        if ni >= totalQ {
            showResult = true
        } else {
            idx = ni
        }
    }
}

struct LessonDead: View {
    let onClose: () -> Void
    var body: some View {
        VStack(spacing: 18) {
            Image(systemName: "heart.slash.fill")
                .font(.system(size: 56, weight: .heavy))
                .foregroundStyle(MCTheme.danger)
            Text("Out of hearts")
                .font(.system(size: 22, weight: .heavy))
                .foregroundStyle(MCTheme.text)
            Text("Take a break — your hearts refill on the next lesson.")
                .font(.system(size: 14))
                .foregroundStyle(MCTheme.textSec)
                .multilineTextAlignment(.center)
                .padding(.horizontal, 32)
            Button("Close") { onClose() }
                .buttonStyle(MCPrimaryButtonStyle(fill: MCTheme.accent, shadow: MCTheme.accentDark))
                .padding(.horizontal, 24)
                .padding(.top, 12)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(MCTheme.bg)
    }
}
