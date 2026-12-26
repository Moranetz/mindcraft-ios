# MindCraft for iPhone

An iPhone app for practising seven persuasion techniques in short lessons, in the style of Duolingo.

<p align="center">
  <img src="fastlane/screenshots/en-US/1-home-fresh.png" width="22%" alt="Home screen on first launch">
  <img src="fastlane/screenshots/en-US/2-home-progress.png" width="22%" alt="Home screen partway through">
  <img src="fastlane/screenshots/en-US/3-lesson-multi.png" width="22%" alt="A multiple-choice question">
  <img src="fastlane/screenshots/en-US/5-profile-tab.png" width="22%" alt="Profile screen">
</p>

It isn't on the App Store.

## The lessons

The seven skills are pattern interrupts, embedded commands, assumptive language, flattery and identity, social proof, scarcity and urgency, and objection reframes. Each has eight questions, and finishing a skill unlocks the next one.

Of the 56 questions, 35 are multiple choice, 14 ask you to fill in a blank and 7 ask you to put words in order. Every answer comes with an explanation. Most explanations are my own summary and don't name a source.

Embedded commands are included because sales trainers teach them. The lesson says nobody has tested them directly.

## Scoring

| Event | What happens |
|---|---|
| Right answer | 12 XP |
| Wrong answer | You lose one of five hearts |
| No hearts left | The lesson ends |
| Longest run of right answers | 5 XP for each one in the run |
| All eight right | 15 more XP and 5 gems |

Hearts refill for the next lesson. Progress is saved on the phone. There are no accounts, ads or tracking.

## Build it

```bash
xcodegen generate
open MindCraft.xcodeproj
```

The questions are in `MindCraft/QuestionsData.swift` and the scoring is in `MindCraft/Models.swift`.
