import SwiftUI

/// Every question with its answer, one skill at a time, once you've done a lesson in it.
struct ReferenceTab: View {
    @EnvironmentObject var game: GameState
    @State private var open: Int? = nil

    var body: some View {
        ScrollView {
            VStack(spacing: 12) {
                Text("Answers")
                    .font(MCTheme.slab(38, .largeTitle))
                    .foregroundStyle(.white)
                    .accessibilityAddTraits(.isHeader)
                ForEach(game.skills) { skill in
                    let ready = skill.lessonsDone > 0
                    Plate(fill: ready ? MCTheme.plate : Color(hex: "D9D3F2")) {
                        VStack(alignment: .leading, spacing: 14) {
                            Button {
                                withAnimation(.easeOut(duration: 0.2)) { open = open == skill.id ? nil : skill.id }
                            } label: {
                                HStack(spacing: 12) {
                                    Dome(color: ready ? skill.color : MCTheme.unlit, size: 48, symbol: skill.sfSymbol, down: !ready)
                                    VStack(alignment: .leading, spacing: 3) {
                                        Text(skill.name).font(MCTheme.slab(18, .headline))
                                        if !ready { Text("Opens after your first lesson in it").font(.subheadline) }
                                    }
                                    .multilineTextAlignment(.leading)
                                    Spacer(minLength: 0)
                                    if ready { Image(systemName: open == skill.id ? "chevron.up" : "chevron.down").font(.headline) }
                                }
                                .contentShape(Rectangle())
                            }
                            .buttonStyle(PressStyle())
                            .disabled(!ready)
                            if open == skill.id {
                                ForEach(skill.questions) { q in
                                    VStack(alignment: .leading, spacing: 4) {
                                        Text(q.prompt).font(.subheadline.weight(.semibold))
                                        Text(q.rightAnswer).font(.headline).foregroundStyle(Color(hex: "0B6B20"))
                                        Text(q.explanation).font(.subheadline)
                                    }
                                    .fixedSize(horizontal: false, vertical: true)
                                    .accessibilityElement(children: .combine)
                                }
                            }
                        }
                        .padding(12)
                        .frame(maxWidth: .infinity, alignment: .leading)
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
        .onAppear { if ProcessInfo.processInfo.arguments.contains("-openAnswers") { open = 1 } }
        #endif
    }
}
