import SwiftUI

struct LessonComplete: View {
    let skillId: Int
    let correct: Int
    let total: Int
    let maxCombo: Int
    let onClose: () -> Void

    var earnedXP: Int {
        GameState.earnedXP(correctCount: correct, total: total, maxCombo: maxCombo)
    }

    var isPerfect: Bool { correct == total }

    var body: some View {
        VStack(spacing: 20) {
            Spacer()
            Image(systemName: isPerfect ? "crown.fill" : "checkmark.seal.fill")
                .font(.system(size: 72, weight: .heavy))
                .foregroundStyle(isPerfect ? MCTheme.primary : MCTheme.success)
                .shadow(color: (isPerfect ? MCTheme.primary : MCTheme.success).opacity(0.5), radius: 18)
            Text(isPerfect ? "Perfect" : "Lesson Complete")
                .font(.system(size: 28, weight: .heavy))
                .kerning(2.0)
                .foregroundStyle(MCTheme.text)
            VStack(spacing: 10) {
                LessonStatRow(label: "Correct", value: "\(correct) / \(total)", color: MCTheme.success)
                LessonStatRow(label: "Max combo", value: "\(maxCombo)×", color: MCTheme.accent)
                LessonStatRow(label: "Earned XP", value: "+\(earnedXP)", color: MCTheme.primary)
                if isPerfect {
                    LessonStatRow(label: "Perfect bonus", value: "+5 gems", color: MCTheme.danger)
                }
            }
            .padding(.horizontal, 24)
            .padding(.top, 12)
            Spacer()
            Button("Continue") { onClose() }
                .buttonStyle(MCPrimaryButtonStyle(fill: MCTheme.success, shadow: MCTheme.successDark))
                .padding(.horizontal, 24)
                .padding(.bottom, 32)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(MCTheme.bg)
    }
}

struct LessonStatRow: View {
    let label: String
    let value: String
    let color: Color
    var body: some View {
        HStack {
            Text(label)
                .font(.system(size: 14, weight: .bold))
                .foregroundStyle(MCTheme.textSec)
            Spacer()
            Text(value)
                .font(.system(size: 16, weight: .heavy))
                .foregroundStyle(color)
        }
        .padding(.horizontal, 14)
        .padding(.vertical, 10)
        .background(
            RoundedRectangle(cornerRadius: 10)
                .fill(MCTheme.bgCard)
                .overlay(RoundedRectangle(cornerRadius: 10).stroke(MCTheme.border, lineWidth: 1))
        )
    }
}
