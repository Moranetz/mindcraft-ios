# MindCraft for iPhone

<img src="docs/also-yes.jpg" width="440" alt="A yellow box with two big buttons. The green one is labelled YES. The red one is labelled ALSO YES.">

This iPhone app teaches seven persuasion techniques, eight questions each, with hearts and points like a language app. You start each lesson with one of two big buttons, YES or ALSO YES. They do the same thing, which is one of the techniques. In one question you spot the line that takes the sale for granted. In the next you finish one yourself. Both use the same knowledge, and the app can't know which you came for.

One lesson turned against its own subject. Sales trainers teach "embedded commands", an order tucked inside a softer sentence, such as "you might want to message me now about this". I found no controlled test showing they work. So the lesson still teaches you to spot one, then says so, and its best advice is to pull out the request and answer that.

The explanations are mostly my own summaries, without sources. It has 56 questions and isn't on the App Store. I don't know if anyone who finishes it is harder to sell to, or just better at selling.

<p align="center">
  <img src="fastlane/screenshots/en-US/1-home-fresh.png" width="22%" alt="Home screen with two big buttons, YES and ALSO YES">
  <img src="fastlane/screenshots/en-US/2-home-progress.png" width="22%" alt="Home screen partway through">
  <img src="fastlane/screenshots/en-US/3-lesson-multi.png" width="22%" alt="A multiple-choice question">
  <img src="fastlane/screenshots/en-US/5-profile-tab.png" width="22%" alt="Score screen">
</p>

## The lessons

The seven skills are pattern interrupts, embedded commands, assumptive language, flattery and identity, social proof, scarcity and urgency, and objection reframes. Each has eight questions. Finishing five lessons in a skill unlocks the next one. The first lesson asks the eight questions in order, and later ones mix them up. After your first lesson in a skill, the Answers tab lists its questions with the right answers.

Of the 56 questions, 35 are multiple choice, 14 ask you to fill in a blank and 7 ask you to put words in order. Every answer comes with an explanation.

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
