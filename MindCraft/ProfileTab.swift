import SwiftUI

struct ProfileTab: View {
    @EnvironmentObject var game: GameState

    var body: some View {
        ScrollView {
            VStack(spacing: 14) {
                Text("Level \(game.xp / 100 + 1)")
                    .font(MCTheme.slab(38, .largeTitle))
                    .foregroundStyle(.white)
                    .accessibilityAddTraits(.isHeader)
                Box {
                    VStack(spacing: 10) {
                        row("XP", "\(game.xp)")
                        row("Lessons", "\(game.lessonsCompleted)")
                        row("Skills finished", "\(game.mastered) of \(game.skills.count)")
                        row("Gems", "\(game.gems)")
                    }
                }
                Text("You get 5 gems when all eight answers are right.")
                    .font(.subheadline)
                    .foregroundStyle(.white)
                    .multilineTextAlignment(.center)
            }
            .padding(.horizontal, 16)
            .padding(.top, 8)
            .padding(.bottom, 28)
            .frame(maxWidth: 560)
            .frame(maxWidth: .infinity)
        }
        .background(FieldBackground())
    }

    private func row(_ name: String, _ value: String) -> some View {
        Plate {
            HStack {
                Text(name).font(.headline)
                Spacer()
                Text(value).font(MCTheme.slab(26)).offset(y: 3)
            }
            .padding(.horizontal, 16)
            .frame(minHeight: 62)
        }
        .accessibilityElement(children: .combine)
    }
}
