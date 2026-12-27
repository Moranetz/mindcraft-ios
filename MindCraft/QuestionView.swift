import SwiftUI

struct QuestionView: View {
    let question: Question
    let answered: Bool
    let wasCorrect: Bool
    let onAnswer: (Bool) -> Void

    var body: some View {
        switch question {
        case .multi(let prompt, let sentence, let options, let correctIndex, _):
            QMulti(prompt: prompt, sentence: sentence, options: options, correctIndex: correctIndex,
                   answered: answered, wasCorrect: wasCorrect, onAnswer: onAnswer)
        case .fill(let prompt, let before, let after, let options, let correctIndex, _):
            QFill(prompt: prompt, before: before, after: after, options: options, correctIndex: correctIndex,
                  answered: answered, wasCorrect: wasCorrect, onAnswer: onAnswer)
        case .wordbank(let prompt, let sentence, let bank, let answer, _):
            QWordBank(prompt: prompt, sentence: sentence, bank: bank, answer: answer,
                      answered: answered, wasCorrect: wasCorrect, onAnswer: onAnswer)
        }
    }
}

// MARK: - Multiple choice

struct QMulti: View {
    let prompt: String
    let sentence: String
    let options: [String]
    let correctIndex: Int
    let answered: Bool
    let wasCorrect: Bool
    let onAnswer: (Bool) -> Void

    @State private var selectedIndex: Int? = nil

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(prompt)
                .font(.system(size: 18, weight: .heavy))
                .foregroundStyle(MCTheme.text)
                .fixedSize(horizontal: false, vertical: true)
            Text(sentence)
                .font(.system(size: 17, weight: .medium))
                .foregroundStyle(MCTheme.text)
                .fixedSize(horizontal: false, vertical: true)
                .padding(14)
                .frame(maxWidth: .infinity, alignment: .leading)
                // A quote bar, so the line being asked about doesn't look like one of the answers.
                .overlay(alignment: .leading) { Capsule().fill(MCTheme.primary).frame(width: 4) }
            ForEach(Array(options.enumerated()), id: \.offset) { i, opt in
                Button {
                    if !answered {
                        selectedIndex = i
                        onAnswer(i == correctIndex)
                    }
                } label: {
                    HStack {
                        Text(opt)
                            .font(.system(size: 15, weight: .semibold))
                            .foregroundStyle(MCTheme.text)
                            .multilineTextAlignment(.leading)
                            .fixedSize(horizontal: false, vertical: true)
                        Spacer()
                        if answered && i == correctIndex {
                            Image(systemName: "checkmark.circle.fill").foregroundStyle(MCTheme.success)
                        } else if answered && selectedIndex == i && i != correctIndex {
                            Image(systemName: "xmark.circle.fill").foregroundStyle(MCTheme.danger)
                        }
                    }
                    .padding(14)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(
                        RoundedRectangle(cornerRadius: 14)
                            .fill(rowFill(for: i))
                            .overlay(RoundedRectangle(cornerRadius: 14).stroke(rowStroke(for: i), lineWidth: 2))
                    )
                }
                .buttonStyle(.plain)
                .disabled(answered)
                .accessibilityLabel(opt)
                .accessibilityValue(!answered ? "" : i == correctIndex ? "Right answer" : selectedIndex == i ? "Your answer, not right" : "")
            }
        }
    }

    private func rowFill(for i: Int) -> Color {
        if !answered { return MCTheme.bgCard }
        if i == correctIndex { return MCTheme.success.opacity(0.18) }
        if selectedIndex == i { return MCTheme.danger.opacity(0.18) }
        return MCTheme.bgCard
    }

    private func rowStroke(for i: Int) -> Color {
        if !answered {
            return selectedIndex == i ? MCTheme.accent : MCTheme.border
        }
        if i == correctIndex { return MCTheme.success }
        if selectedIndex == i { return MCTheme.danger }
        return MCTheme.border
    }
}

// MARK: - Fill in blank

struct QFill: View {
    let prompt: String
    let before: String
    let after: String
    let options: [String]
    let correctIndex: Int
    let answered: Bool
    let wasCorrect: Bool
    let onAnswer: (Bool) -> Void

    @State private var selectedIndex: Int? = nil

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(prompt)
                .font(.system(size: 18, weight: .heavy))
                .foregroundStyle(MCTheme.text)
                .fixedSize(horizontal: false, vertical: true)
            // Sentence with blank
            (Text(before).foregroundStyle(MCTheme.text)
             + Text("  ___  ").foregroundStyle(MCTheme.primary).fontWeight(.heavy)
             + Text(after).foregroundStyle(MCTheme.text))
            .font(.system(size: 15))
            .accessibilityLabel("\(before), blank, \(after)")
            .fixedSize(horizontal: false, vertical: true)
            .padding(14)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(
                RoundedRectangle(cornerRadius: 14)
                    .fill(MCTheme.bgCard)
                    .overlay(RoundedRectangle(cornerRadius: 14).stroke(MCTheme.border, lineWidth: 2))
            )
            ForEach(Array(options.enumerated()), id: \.offset) { i, opt in
                Button {
                    if !answered {
                        selectedIndex = i
                        onAnswer(i == correctIndex)
                    }
                } label: {
                    HStack {
                        Text(opt)
                            .font(.system(size: 15, weight: .semibold))
                            .foregroundStyle(MCTheme.text)
                            .multilineTextAlignment(.leading)
                            .fixedSize(horizontal: false, vertical: true)
                        Spacer()
                        if answered && i == correctIndex {
                            Image(systemName: "checkmark.circle.fill").foregroundStyle(MCTheme.success)
                        } else if answered && selectedIndex == i && i != correctIndex {
                            Image(systemName: "xmark.circle.fill").foregroundStyle(MCTheme.danger)
                        }
                    }
                    .padding(14)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(
                        RoundedRectangle(cornerRadius: 14)
                            .fill(answered && i == correctIndex ? MCTheme.success.opacity(0.18) :
                                  (answered && selectedIndex == i ? MCTheme.danger.opacity(0.18) : MCTheme.bgCard))
                            .overlay(
                                RoundedRectangle(cornerRadius: 14).stroke(
                                    answered && i == correctIndex ? MCTheme.success :
                                    (answered && selectedIndex == i ? MCTheme.danger :
                                    (!answered && selectedIndex == i ? MCTheme.accent : MCTheme.border)),
                                    lineWidth: 2
                                )
                            )
                    )
                }
                .buttonStyle(.plain)
                .disabled(answered)
                .accessibilityLabel(opt)
                .accessibilityValue(!answered ? "" : i == correctIndex ? "Right answer" : selectedIndex == i ? "Your answer, not right" : "")
            }
        }
    }
}

// MARK: - Word bank (arrange words)

struct QWordBank: View {
    let prompt: String
    let sentence: String
    let bank: [String]
    let answer: [String]
    let answered: Bool
    let wasCorrect: Bool
    let onAnswer: (Bool) -> Void

    @State private var arranged: [String] = []
    @State private var remaining: [String] = []
    @State private var didSubmit: Bool = false

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(prompt)
                .font(.system(size: 18, weight: .heavy))
                .foregroundStyle(MCTheme.text)
                .fixedSize(horizontal: false, vertical: true)
            Text(sentence)
                .font(.system(size: 13))
                .foregroundStyle(MCTheme.textSec)
            // Arranged tray
            ArrangedTray(words: arranged) { idx in
                if !answered {
                    let w = arranged.remove(at: idx)
                    remaining.append(w)
                }
            }
            .padding(14)
            .frame(minHeight: 60)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(
                RoundedRectangle(cornerRadius: 14)
                    .fill(MCTheme.bgCard)
                    .overlay(RoundedRectangle(cornerRadius: 14).stroke(MCTheme.border, lineWidth: 2))
            )
            // Word bank
            WordBank(words: remaining) { word in
                if !answered, let i = remaining.firstIndex(of: word) {
                    remaining.remove(at: i)
                    arranged.append(word)
                }
            }
            Button("Check") {
                guard !answered, !didSubmit else { return }
                didSubmit = true
                onAnswer(arranged == answer)
            }
            .buttonStyle(MCPrimaryButtonStyle())
            // Gate on the authored answer length, not the bank length: several
            // questions include distractor words in the bank that are NOT part
            // of the answer. Gating on bank.count made those questions impossible
            // to ever submit correctly (forced placing the distractor).
            .disabled(answered || arranged.count != answer.count)
        }
        .onAppear {
            if remaining.isEmpty && arranged.isEmpty {
                remaining = bank
            }
        }
    }
}

struct ArrangedTray: View {
    let words: [String]
    let onTap: (Int) -> Void
    var body: some View {
        ChipsLayout(spacing: 6) {
            ForEach(Array(words.enumerated()), id: \.offset) { i, w in
                Button {
                    onTap(i)
                } label: {
                    Text(w)
                        .font(.system(size: 14, weight: .heavy))
                        .foregroundStyle(.white)
                        .padding(.horizontal, 10)
                        .padding(.vertical, 6)
                        .background(
                            RoundedRectangle(cornerRadius: 8)
                                .fill(MCTheme.accent)
                        )
                }
                .buttonStyle(.plain)
                .accessibilityHint("Takes this word back out")
            }
        }
    }
}

struct WordBank: View {
    let words: [String]
    let onTap: (String) -> Void
    var body: some View {
        ChipsLayout(spacing: 6) {
            ForEach(Array(words.enumerated()), id: \.offset) { _, w in
                Button {
                    onTap(w)
                } label: {
                    Text(w)
                        .font(.system(size: 14, weight: .heavy))
                        .foregroundStyle(MCTheme.text)
                        .padding(.horizontal, 10)
                        .padding(.vertical, 6)
                        .background(
                            RoundedRectangle(cornerRadius: 8)
                                .fill(MCTheme.bgLight)
                                .overlay(RoundedRectangle(cornerRadius: 8).stroke(MCTheme.border, lineWidth: 1))
                        )
                }
                .buttonStyle(.plain)
            }
        }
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
