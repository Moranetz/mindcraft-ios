import SwiftUI

struct LessonEnd: View {
    let ending: LessonScreen.Ending
    let correct: Int
    let total: Int
    let maxCombo: Int
    /// The skill this lesson unlocked, if it did.
    let opened: String?
    let next: String
    let onAgain: () -> Void

    private var perfect: Bool { correct == total }
    private var xp: Int { GameState.earnedXP(correctCount: correct, total: total, maxCombo: maxCombo) }

    var body: some View {
        ScrollView {
            VStack(spacing: 18) {
                VStack(spacing: 6) {
                    Text(ending == .outOfHearts ? "Out of hearts" : perfect ? "All \(total) right" : "\(correct) of \(total) right")
                        .font(MCTheme.slab(36, .largeTitle))
                        .multilineTextAlignment(.center)
                    Text(ending == .outOfHearts ? "They're full again for the next try."
                         : perfect ? "\(xp) XP and 5 gems" : "\(xp) XP")
                        .font(.title3.weight(.semibold))
                    if ending == .finished, maxCombo >= 2 {
                        Text("Longest run: \(maxCombo)").font(.body)
                    }
                }
                .foregroundStyle(.white)
                .padding(.top, 20)
                if let opened {
                    Plate {
                        Label("\(opened) is open now", systemImage: "lock.open.fill")
                            .font(.headline)
                            .padding(14)
                            .frame(maxWidth: .infinity)
                    }
                }
                Box {
                    VStack(spacing: 16) {
                        Text(ending == .outOfHearts ? "Try it again?" : "Another lesson in \(next)?")
                            .font(MCTheme.slab(24))
                            .foregroundStyle(MCTheme.ink)
                            .multilineTextAlignment(.center)
                            .fixedSize(horizontal: false, vertical: true)
                        YesAlsoYes(action: onAgain)
                    }
                }
            }
            .padding(16)
            .frame(maxWidth: 560)
            .frame(maxWidth: .infinity)
        }
    }
}
