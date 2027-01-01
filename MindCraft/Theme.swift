import SwiftUI

enum MCTheme {
    static let field = Color(hex: "3D45DB")
    static let fieldLow = Color(hex: "6A68F0")
    static let box = Color(hex: "F6C240")
    static let boxEdge = Color(hex: "C9801A")
    static let plate = Color(hex: "FFF6E6")
    static let frame = Color(hex: "8A3A10")
    static let ink = Color(hex: "1C1013")
    static let green = Color(hex: "1DB33A")
    static let red = Color(hex: "F2261F")
    static let blue = Color(hex: "3A4BEA")
    static let unlit = Color(hex: "A79C8C")

    /// Rockwell comes with iOS. It's the closest to the lettering on the box.
    static func slab(_ size: CGFloat, _ style: Font.TextStyle = .title2) -> Font {
        .custom("Rockwell-Bold", size: size, relativeTo: style)
    }
}

struct FieldBackground: View {
    var body: some View {
        LinearGradient(colors: [MCTheme.field, MCTheme.fieldLow], startPoint: .top, endPoint: .bottom)
            .ignoresSafeArea()
    }
}

/// The yellow box.
struct Box<Content: View>: View {
    @ViewBuilder let content: () -> Content
    var body: some View {
        content()
            .padding(18)
            .frame(maxWidth: .infinity)
            .background {
                RoundedRectangle(cornerRadius: 30)
                    .fill(MCTheme.boxEdge)
                    .offset(y: 8)
                RoundedRectangle(cornerRadius: 30)
                    .fill(LinearGradient(colors: [Color(hex: "FFD566"), MCTheme.box, Color(hex: "EFB02E")],
                                         startPoint: .top, endPoint: .bottom))
                RoundedRectangle(cornerRadius: 26)
                    .strokeBorder(.white.opacity(0.45), lineWidth: 3)
                    .padding(5)
                    .mask(LinearGradient(colors: [.white, .clear], startPoint: .top, endPoint: .center))
            }
            .padding(.bottom, 8)
    }
}

/// A cream label in a brown frame, like the ones under the buttons.
struct Plate<Content: View>: View {
    var fill: Color = MCTheme.plate
    @ViewBuilder let content: () -> Content
    var body: some View {
        content()
            .foregroundStyle(MCTheme.ink)
            .background(RoundedRectangle(cornerRadius: 10).fill(fill))
            .overlay(RoundedRectangle(cornerRadius: 10).strokeBorder(MCTheme.frame, lineWidth: 3))
    }
}

/// One big arcade button. `down` is pushed in.
struct Dome: View {
    var color: Color
    var size: CGFloat
    var symbol: String? = nil
    var down = false

    var body: some View {
        ZStack {
            Circle()
                .fill(LinearGradient(colors: [Color(hex: "FFD98A"), Color(hex: "9A4A12"), Color(hex: "E39A35")],
                                     startPoint: .topLeading, endPoint: .bottomTrailing))
            Circle().fill(Color(hex: "5E2208")).padding(size * 0.08)
            ZStack {
                Circle().fill(color)
                Circle().fill(RadialGradient(colors: [.white.opacity(0.35), .clear, .black.opacity(0.28)],
                                             center: UnitPoint(x: 0.36, y: 0.28), startRadius: 0, endRadius: size * 0.62))
                Capsule()
                    .fill(.white.opacity(0.75))
                    .frame(width: size * 0.3, height: size * 0.085)
                    .rotationEffect(.degrees(-18))
                    .offset(x: -size * 0.08, y: -size * 0.27)
                if let symbol {
                    Image(systemName: symbol)
                        .font(.system(size: size * 0.34, weight: .heavy))
                        .foregroundStyle(.white)
                }
            }
            .padding(size * 0.1)
            .scaleEffect(down ? 0.9 : 1)
            .brightness(down ? -0.08 : 0)
        }
        .frame(width: size, height: size)
        .accessibilityHidden(true)
    }
}

/// A dome with its label under it. The whole thing presses.
struct DomeButtonStyle: ButtonStyle {
    let color: Color
    var size: CGFloat = 104
    func makeBody(configuration: Configuration) -> some View {
        VStack(spacing: 10) {
            Dome(color: color, size: size, down: configuration.isPressed)
            Plate {
                configuration.label
                    .font(MCTheme.slab(20))
                    .lineLimit(1)
                    .minimumScaleFactor(0.6)
                    .offset(y: 2)   // Rockwell sits high in its line
                    .padding(.horizontal, 10)
                    .frame(maxWidth: .infinity, minHeight: 42)
            }
        }
        .contentShape(Rectangle())
        .animation(.spring(response: 0.22, dampingFraction: 0.55), value: configuration.isPressed)
    }
}

/// Both of these do the same thing.
struct YesAlsoYes: View {
    let action: () -> Void
    var body: some View {
        HStack(alignment: .top, spacing: 14) {
            Button("YES", action: press)
                .buttonStyle(DomeButtonStyle(color: MCTheme.green))
                .accessibilityLabel("Yes")
            Button("ALSO YES", action: press)
                .buttonStyle(DomeButtonStyle(color: MCTheme.red))
                .accessibilityLabel("Also yes")
                .accessibilityHint("Does the same as Yes")
        }
    }
    private func press() {
        UIImpactFeedbackGenerator(style: .heavy).impactOccurred()
        action()
    }
}

/// Presses in, and doesn't fade when it's turned off.
struct PressStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label.scaleEffect(configuration.isPressed ? 0.98 : 1)
    }
}

struct WideButtonStyle: ButtonStyle {
    @Environment(\.isEnabled) private var isEnabled
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.headline)
            .foregroundStyle(.white)
            .frame(maxWidth: .infinity, minHeight: 52)
            .background(RoundedRectangle(cornerRadius: 14).fill(MCTheme.ink))
            .opacity(isEnabled ? 1 : 0.6)
            .scaleEffect(configuration.isPressed ? 0.97 : 1)
    }
}

/// Five short bars, one for each lesson in a skill.
struct LessonBars: View {
    let done: Int
    let color: Color
    var body: some View {
        HStack(spacing: 4) {
            ForEach(0..<5, id: \.self) { i in
                Capsule().fill(i < done ? color : MCTheme.ink.opacity(0.16)).frame(height: 7)
            }
        }
        .accessibilityHidden(true)
    }
}
