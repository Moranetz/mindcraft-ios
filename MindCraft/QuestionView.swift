import SwiftUI

struct QuestionView: View {
    let question: Question
    let answered: Bool
    let onAnswer: (Bool) -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(question.prompt)
                .font(MCTheme.slab(22))
                .foregroundStyle(MCTheme.ink)
                .fixedSize(horizontal: false, vertical: true)
                .accessibilityAddTraits(.isHeader)
            switch question {
            case let .multi(_, sentence, options, correct, _):
                line(Text(sentence))
                Answers(options: options, correct: correct, answered: answered, onAnswer: onAnswer)
            case let .fill(_, before, after, options, correct, _):
                line(Text(before) + Text(" ______ ").bold().foregroundColor(MCTheme.frame) + Text(after))
                    .accessibilityLabel("\(before), blank, \(after)")
                Answers(options: options, correct: correct, answered: answered, onAnswer: onAnswer)
            case let .wordbank(_, sentence, bank, answer, _):
                line(Text(sentence))
                WordOrder(bank: bank, answer: answer, answered: answered, onAnswer: onAnswer)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    private func line(_ text: Text) -> some View {
        text.font(.body.weight(.medium))
            .foregroundStyle(MCTheme.ink)
            .fixedSize(horizontal: false, vertical: true)
    }
}

// MARK: - Pick one

struct Answers: View {
    let options: [String]
    let correct: Int
    let answered: Bool
    let onAnswer: (Bool) -> Void
    @State private var picked: Int? = nil

    var body: some View {
        VStack(spacing: 10) {
            ForEach(Array(options.enumerated()), id: \.offset) { i, option in
                let right = answered && i == correct
                let wrong = answered && i == picked && i != correct
                Button {
                    guard !answered else { return }
                    picked = i
                    onAnswer(i == correct)
                } label: { Text(option) }
                .buttonStyle(AnswerStyle(color: right ? MCTheme.green : wrong ? MCTheme.red : answered ? MCTheme.unlit : MCTheme.blue,
                                         symbol: right ? "checkmark" : wrong ? "xmark" : nil,
                                         down: answered && i == picked))
                .allowsHitTesting(!answered)
                .accessibilityValue(!answered ? "" : right ? "Right answer" : wrong ? "Your answer, not right" : "")
            }
        }
    }
}

private struct AnswerStyle: ButtonStyle {
    let color: Color
    let symbol: String?
    let down: Bool
    func makeBody(configuration: Configuration) -> some View {
        HStack(spacing: 10) {
            Dome(color: color, size: 56, symbol: symbol, down: down || configuration.isPressed)
            Plate {
                configuration.label
                    .font(.body.weight(.semibold))
                    .multilineTextAlignment(.leading)
                    .fixedSize(horizontal: false, vertical: true)
                    .padding(.horizontal, 12)
                    .padding(.vertical, 9)
                    .frame(maxWidth: .infinity, minHeight: 52, alignment: .leading)
            }
        }
        .contentShape(Rectangle())
        .animation(.spring(response: 0.22, dampingFraction: 0.55), value: configuration.isPressed)
    }
}

// MARK: - Put the words in order

struct WordOrder: View {
    let bank: [String]
    let answer: [String]
    let answered: Bool
    let onAnswer: (Bool) -> Void

    @State private var placed: [Int] = []

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            Plate {
                ChipsLayout(spacing: 8) {
                    ForEach(placed, id: \.self) { i in
                        chip(bank[i], fill: MCTheme.blue, ink: .white) { placed.removeAll { $0 == i } }
                            .accessibilityHint("Takes this word back out")
                    }
                }
                .padding(12)
                .frame(maxWidth: .infinity, minHeight: 72, alignment: .topLeading)
                .overlay {
                    if placed.isEmpty {
                        Text("Tap \(answer.count) words in order").font(.subheadline).foregroundStyle(MCTheme.ink.opacity(0.75))
                    }
                }
            }
            ChipsLayout(spacing: 8) {
                ForEach(bank.indices.filter { !placed.contains($0) }, id: \.self) { i in
                    chip(bank[i], fill: MCTheme.plate, ink: MCTheme.ink) { placed.append(i) }
                }
            }
            if !answered {
                Button("Check") { onAnswer(placed.map { bank[$0] } == answer) }
                    .buttonStyle(WideButtonStyle())
                    // Some banks hold an extra word, so this counts the answer and not the bank.
                    .disabled(placed.count != answer.count)
            }
        }
    }

    private func chip(_ word: String, fill: Color, ink: Color, action: @escaping () -> Void) -> some View {
        Button {
            guard !answered else { return }
            withAnimation(.spring(response: 0.25, dampingFraction: 0.75)) { action() }
        } label: {
            Text(word)
                .font(.body.weight(.bold))
                .foregroundStyle(ink)
                .padding(.horizontal, 14)
                .frame(minHeight: 44)
                .background(RoundedRectangle(cornerRadius: 10).fill(fill))
                .overlay(RoundedRectangle(cornerRadius: 10).strokeBorder(MCTheme.frame, lineWidth: 2))
        }
        .buttonStyle(.plain)
    }
}

struct ChipsLayout: Layout {
    var spacing: CGFloat = 6

    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize {
        let width = proposal.width ?? .infinity
        var x: CGFloat = 0, y: CGFloat = 0, maxRowH: CGFloat = 0, maxW: CGFloat = 0
        for sv in subviews {
            let size = sv.sizeThatFits(.unspecified)
            if x + size.width > width && x > 0 {
                y += maxRowH + spacing
                x = 0
                maxRowH = 0
            }
            x += size.width + spacing
            maxRowH = max(maxRowH, size.height)
            maxW = max(maxW, x - spacing)
        }
        return CGSize(width: maxW, height: y + maxRowH)
    }

    func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) {
        let width = bounds.width
        var x: CGFloat = bounds.minX
        var y: CGFloat = bounds.minY
        var maxRowH: CGFloat = 0
        for sv in subviews {
            let size = sv.sizeThatFits(.unspecified)
            if x + size.width > bounds.minX + width && x > bounds.minX {
                y += maxRowH + spacing
                x = bounds.minX
                maxRowH = 0
            }
            sv.place(at: CGPoint(x: x, y: y), proposal: ProposedViewSize(size))
            x += size.width + spacing
            maxRowH = max(maxRowH, size.height)
        }
    }
}
