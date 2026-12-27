import SwiftUI

enum MCTheme {
    static let bg = Color(hex: "0A0A12")
    static let bgCard = Color(hex: "12121E")
    static let bgLight = Color(hex: "1A1A2A")
    static let border = Color(hex: "2A2A3A")
    static let borderLight = Color(hex: "3A3A4A")
    static let primary = Color(hex: "F0B429")
    static let primaryDark = Color(hex: "D49B1F")
    static let secondary = Color(hex: "FF6B35")
    static let secondaryDark = Color(hex: "E05A28")
    static let success = Color(hex: "06D6A0")
    static let successDark = Color(hex: "05B887")
    static let danger = Color(hex: "FF3366")
    static let dangerDark = Color(hex: "E02255")
    static let accent = Color(hex: "7C5CFC")
    static let accentDark = Color(hex: "6344E0")
    static let text = Color(hex: "E8E8F0")
    static let textSec = Color(hex: "CCCCD6")
    static let textMuted = Color(hex: "B1B1C1")
    static let xp = Color(hex: "F0B429")

    static let cardRadius: CGFloat = 18

    // Typography
    static func display() -> Font { .system(size: 28, weight: .heavy, design: .default) }
    static func heading() -> Font { .system(size: 18, weight: .heavy, design: .default) }
    static func body() -> Font { .system(size: 16, weight: .regular, design: .default) }
    static func label() -> Font { .system(size: 13, weight: .heavy, design: .default) }
    static func caption() -> Font { .system(size: 11, weight: .heavy, design: .default) }
    static func mono() -> Font { .system(size: 14, weight: .regular, design: .monospaced) }
}

struct MCCard<Content: View>: View {
    var fill: Color = MCTheme.bgCard
    let content: () -> Content
    init(fill: Color = MCTheme.bgCard, @ViewBuilder content: @escaping () -> Content) {
        self.fill = fill
        self.content = content
    }
    var body: some View {
        VStack(alignment: .leading, spacing: 0) { content() }
            .padding(18)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(
                RoundedRectangle(cornerRadius: MCTheme.cardRadius)
                    .fill(fill)
                    .overlay(
                        RoundedRectangle(cornerRadius: MCTheme.cardRadius)
                            .stroke(MCTheme.border, lineWidth: 1)
                    )
            )
    }
}

struct MCPrimaryButtonStyle: ButtonStyle {
    @Environment(\.isEnabled) private var isEnabled
    var fill: Color = MCTheme.primary
    var shadow: Color = MCTheme.primaryDark
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.system(size: 16, weight: .heavy))
            .textCase(.uppercase)
            .kerning(1.2)
            .foregroundStyle(.white)
            .frame(maxWidth: .infinity, minHeight: 52)
            .background(
                RoundedRectangle(cornerRadius: 14).fill(fill)
            )
            .offset(y: configuration.isPressed ? 4 : 0)
            .padding(.bottom, configuration.isPressed ? 1 : 5)
            .background(
                RoundedRectangle(cornerRadius: 14).fill(shadow)
                    .offset(y: 5)
            )
            .opacity(isEnabled ? 1 : 0.4)
            .animation(.easeOut(duration: 0.08), value: configuration.isPressed)
    }
}

struct MCStatPill: View {
    let icon: String
    let value: String
    let color: Color
    var body: some View {
        HStack(spacing: 5) {
            Image(systemName: icon)
                .font(.system(size: 12, weight: .heavy))
                .foregroundStyle(color)
            Text(value)
                .font(.system(size: 14, weight: .heavy))
                .foregroundStyle(MCTheme.text)
        }
        .padding(.horizontal, 10)
        .padding(.vertical, 6)
        .background(
            RoundedRectangle(cornerRadius: 8).fill(MCTheme.bgCard)
                .overlay(RoundedRectangle(cornerRadius: 8).stroke(MCTheme.border, lineWidth: 1))
        )
    }
}
