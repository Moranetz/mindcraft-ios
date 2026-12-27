import SwiftUI

struct ProfileTab: View {
    @EnvironmentObject var game: GameState

    var body: some View {
        ScrollView {
            VStack(spacing: 14) {
                VStack(spacing: 8) {
                    ZStack {
                        Circle()
                            .fill(LinearGradient(
                                colors: [MCTheme.accent, MCTheme.primary],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            ))
                            .frame(width: 96, height: 96)
                        Image(systemName: "brain.head.profile")
                            .font(.system(size: 42, weight: .heavy))
                            .foregroundStyle(.white)
                    }
                    Text("Operator")
                        .font(.system(size: 20, weight: .heavy))
                        .foregroundStyle(MCTheme.text)
                    Text("Level \(game.xp / 100 + 1) · \(game.xp) XP")
                        .font(.system(size: 13, weight: .bold))
                        .foregroundStyle(MCTheme.textSec)
                }
                .padding(.top, 18)

                LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 14) {
                    StatCard(icon: "lock.open.fill", color: MCTheme.secondary, value: "\(game.skills.filter { $0.status != .locked }.count) / \(game.skills.count)", label: "Unlocked")
                    StatCard(icon: "bolt.fill", color: MCTheme.primary, value: "\(game.xp)", label: "Total XP")
                    StatCard(icon: "diamond.fill", color: MCTheme.accent, value: "\(game.gems)", label: "Gems")
                    StatCard(icon: "crown.fill", color: MCTheme.success, value: "\(game.mastered) / \(game.skills.count)", label: "Mastered")
                }
                .padding(.horizontal, 14)

                MCCard {
                    Text("LESSONS COMPLETED")
                        .font(.system(size: 11, weight: .heavy))
                        .kerning(1.5)
                        .foregroundStyle(MCTheme.textMuted)
                        .padding(.bottom, 8)
                    Text("\(game.lessonsCompleted)")
                        .font(.system(size: 36, weight: .heavy))
                        .foregroundStyle(MCTheme.primary)
                    Text("Persuasion is a craft. The mechanism is the durable skill.")
                        .font(.system(size: 13))
                        .foregroundStyle(MCTheme.textSec)
                        .fixedSize(horizontal: false, vertical: true)
                        .padding(.top, 8)
                }
                .padding(.horizontal, 14)

                Color.clear.frame(height: 24)
            }
        }
    }
}

struct StatCard: View {
    let icon: String
    let color: Color
    let value: String
    let label: String
    var body: some View {
        VStack(spacing: 6) {
            Image(systemName: icon)
                .font(.system(size: 24, weight: .heavy))
                .foregroundStyle(color)
            Text(value)
                .font(.system(size: 22, weight: .heavy))
                .foregroundStyle(MCTheme.text)
            Text(label.uppercased())
                .font(.system(size: 10, weight: .heavy))
                .kerning(1.0)
                .foregroundStyle(MCTheme.textMuted)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 18)
        .background(
            RoundedRectangle(cornerRadius: 14)
                .fill(MCTheme.bgCard)
                .overlay(RoundedRectangle(cornerRadius: 14).stroke(MCTheme.border, lineWidth: 1))
        )
    }
}
