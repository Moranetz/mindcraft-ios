import SwiftUI

@main
struct MindCraftApp: App {
    init() {
        #if DEBUG
        if ProcessInfo.processInfo.environment["RT_SELFTEST"] != nil {
            MainActor.assumeIsolated {
                NSLog("ROUNDTRIP_RESULT: %@", GameState.roundTripSelfTest())
            }
        }
        #endif
    }

    @StateObject private var game: GameState = {
        let g = GameState()
        #if DEBUG
        // Launch settings for taking screenshots
        let args = ProcessInfo.processInfo.arguments
        if args.contains("-completedSome") {
            // Simulate progress: skill 1 done, skill 2 current, gems and XP populated
            if g.skills.count >= 2 {
                g.skills[0].status = .done
                g.skills[0].progress = 1.0
                g.skills[1].status = .current
                g.skills[1].progress = 0.4
            }
            g.xp = 234
            g.lessonsCompleted = 6
            g.gems = 45
        }
        #endif
        return g
    }()

    var body: some Scene {
        WindowGroup {
            RootView()
                .environmentObject(game)
                .preferredColorScheme(.light)
        }
    }
}

struct RootView: View {
    @State private var tab: AppTab = {
        #if DEBUG
        let args = ProcessInfo.processInfo.arguments
        if args.contains("-tabReference") { return .reference }
        if args.contains("-tabProfile") { return .profile }
        #endif
        return .home
    }()

    enum AppTab: Hashable { case home, reference, profile }

    var body: some View {
        TabView(selection: $tab) {
            Group {
                HomeTab()
                    .tag(AppTab.home)
                    .tabItem { Label("Lessons", systemImage: "circle.circle.fill") }
                ReferenceTab()
                    .tag(AppTab.reference)
                    .tabItem { Label("Answers", systemImage: "text.book.closed.fill") }
                ProfileTab()
                    .tag(AppTab.profile)
                    .tabItem { Label("Score", systemImage: "star.fill") }
            }
            .toolbarBackground(MCTheme.plate, for: .tabBar)
            .toolbarBackground(.visible, for: .tabBar)
        }
        .tint(MCTheme.field)
    }
}
