# MindCraft · iOS

> A Duolingo-style training app for the seven core persuasion techniques. 7 skills × 8 questions × 3 question types = 56 mechanism-tagged reps. Read the persuasion literature with the right epistemic discount, then practice it deliberately.

**Status:** iOS 17.0+ · SwiftUI · sim-validated · App Store submission in flight.

<p align="center">
  <img src="fastlane/screenshots/en-US/1-home-fresh.png" width="22%" alt="Home — fresh start">
  <img src="fastlane/screenshots/en-US/2-home-progress.png" width="22%" alt="Home — mid-progression">
  <img src="fastlane/screenshots/en-US/3-lesson-multi.png" width="22%" alt="Multiple-choice question">
  <img src="fastlane/screenshots/en-US/5-profile-tab.png" width="22%" alt="Profile stats">
</p>

---

## What this is

Most persuasion training memorizes lines and pattern-matches outcomes. The mechanism is the durable skill. Once you can see WHY a frame moves — what cognitive process it triggers, what literature documents it, what the failure mode is — you can compose new frames on the fly instead of reciting memorized ones.

MindCraft is the deliberate practice instrument for that mechanism literacy. Seven skills (Pattern Interrupts → Embedded Commands → Assumptive Language → Flattery + Identity → Social Proof → Scarcity & Urgency → Objection Reframes), each unlocked by mastering the prior. Eight questions per skill, three question types (multiple choice, fill-in-blank, word arrangement). Each correct answer cites the underlying mechanism with the literature source — Cialdini, Kahneman, Langer 1978, Heath, Voss.

## Game mechanics

- **Heart system** — 5 hearts per lesson; wrong answer costs a heart; out of hearts = end lesson
- **Combo system** — consecutive correct answers stack; combo 2+ shows the combo counter, combo 3+ shows celebration haptics
- **XP** — 12 per correct answer + 5 per max combo achieved + 15 perfect-lesson bonus
- **Gems** — +5 per perfect lesson (8/8 correct)
- **Streak** — daily login tracker
- **Skill progression** — each completed lesson advances skill progress by 0.2; at 1.0 the skill is mastered and the next unlocks

## What it is not

- Not a content-marketing app, not a chatbot, not a meditation app
- No analytics, no advertising, no third-party SDKs — runs entirely on-device. See [privacy policy](https://moranetz.github.io/mindcraft-docs/privacy.html).
- No account, no cloud sync, no in-app purchase

## Source repo structure

```
mindcraft-ios/
├── project.yml                      # XcodeGen project config
├── MindCraft.xcodeproj              # Generated, not hand-edited
├── MindCraft/
│   ├── MindCraftApp.swift           # @main + launch-arg phase nav
│   ├── Models.swift                 # GameState, Skill, Question, Color(hex:)
│   ├── QuestionsData.swift          # 56 questions across 7 skills, generated from source JSX
│   ├── Theme.swift                  # MCTheme, MCCard, MCPrimaryButtonStyle, MCStatPill
│   ├── HomeTab.swift                # StreakBanner, ProgressCard, SkillTreeView, SkillNode
│   ├── LessonScreen.swift           # Question runner with heart + combo + progress
│   ├── QuestionView.swift           # QMulti + QFill + QWordBank with ChipsLayout
│   ├── LessonComplete.swift         # Stats screen post-lesson
│   ├── ReferenceTab.swift           # Technique library
│   ├── ProfileTab.swift             # User stats + lessons completed card
│   ├── Info.plist
│   └── Assets.xcassets/
│       ├── AppIcon.appiconset/      # 1024×1024 amber-gradient lightning mark
│       └── AccentColor.colorset/
├── ExportOptions.plist
├── fastlane/
│   ├── Appfile
│   ├── Fastfile                     # beta + meta + preflight lanes
│   ├── metadata/en-US/              # name, subtitle, description, keywords, URLs
│   └── screenshots/en-US/           # 5 ASC-ready captures
├── scripts/
│   └── preflight_check.sh
└── README.md
```

## Build

```bash
xcodegen generate
open MindCraft.xcodeproj
# OR sim build:
xcodebuild -project MindCraft.xcodeproj -scheme MindCraft \
  -sdk iphonesimulator -destination 'platform=iOS Simulator,name=iPhone 17 Pro' \
  -configuration Debug build CODE_SIGNING_ALLOWED=NO
```

## Ship

```bash
./scripts/preflight_check.sh
bundle exec fastlane beta    # TestFlight upload
bundle exec fastlane meta    # metadata + screenshots
# Then click Submit for Review in ASC web UI (Apple API wall)
```

## Companion repos

- [moranetz/mindcraft-docs](https://github.com/Moranetz/mindcraft-docs) — public support + privacy pages
- [moranetz/viral](https://github.com/Moranetz/viral) — source React/JSX version this iOS app was ported from

## License

MIT.
