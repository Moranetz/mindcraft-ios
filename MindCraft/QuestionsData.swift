// Auto-generated from viral/mindcraft.jsx ALL_QUESTIONS + skill metadata.
// Do not edit by hand; regenerate via scripts/extract_questions.py.

import Foundation

enum QuestionsData {
    static let skills: [Skill] = [
        Skill(
            id: 1,
            name: "Pattern Interrupts",
            descLine: "Disrupt autopilot thinking",
            sfSymbol: "bolt.fill",
            colorHex: "ff6b35",
            colorDarkHex: "e05a28",
            questions: [
                .multi(prompt: "Identify the technique", sentence: "\"Wait — this isn't what you think it is.\"", options: ["Pattern Interrupt", "Social Proof", "Scarcity", "Flattery"], correctIndex: 0, explanation: "This disrupts the reader's autopilot with an unexpected opening, forcing their mind to search for a new response."),
                .multi(prompt: "Which opening uses a pattern interrupt?", sentence: "Pick the one that disrupts mental autopilot:", options: ["\"Our product is great, buy now\"", "\"Forget everything you know about skincare\"", "\"We have the best prices\"", "\"Click here to learn more\""], correctIndex: 1, explanation: "\"Forget everything you know\" breaks the expected sales script, triggering a mental search for new responses."),
                .fill(prompt: "Complete the pattern interrupt", before: "\"", after: " — you've been shopping wrong this whole time.\"", options: ["Let's be real", "Buy now", "Our sale is", "Hey friend"], correctIndex: 0, explanation: "\"Let's be real\" creates instant rapport by calling out a common frustration, disrupting the expected sales pitch format."),
                .multi(prompt: "Why do pattern interrupts work?", sentence: "What psychological mechanism do they trigger?", options: ["Fear of missing out", "Trans-derivational search", "Social comparison", "Loss aversion"], correctIndex: 1, explanation: "Pattern interrupts trigger a trans-derivational search — the mind hunting for a response to unexpected stimulus. During this search, the mind is highly suggestible."),
                .wordbank(prompt: "Build a pattern interrupt headline:", sentence: "Arrange these into a disruptive opening", bank: ["skincare", "Stop", "your", "buying", "routine", "wrong"], answer: ["Stop", "buying", "your", "skincare", "wrong"], explanation: "Arrange these into a disruptive opening"),
                .multi(prompt: "Which is NOT a pattern interrupt?", sentence: "Three of these disrupt autopilot. One doesn't.", options: ["\"Unpopular opinion: you don't need this\"", "\"This product has 5-star reviews\"", "\"What if I told you price doesn't matter?\"", "\"Warning: this will change how you shop\""], correctIndex: 1, explanation: "\"This product has 5-star reviews\" is standard social proof — it follows the expected sales script instead of disrupting it."),
                .fill(prompt: "Insert the interrupt", before: "\"", after: " this isn't another boring sales pitch.\"", options: ["Plot twist:", "Also,", "Because", "So anyway"], correctIndex: 0, explanation: "\"Plot twist:\" borrows pop culture framing to signal something unexpected, disrupting the reader's expectation of a standard pitch."),
                .multi(prompt: "What happens during a pattern interrupt?", sentence: "The reader's mind is in a state of:", options: ["Resistance", "Suggestibility", "Boredom", "Skepticism"], correctIndex: 1, explanation: "During the trans-derivational search triggered by an interrupt, the mind is temporarily open to new inputs — the perfect window for an embedded command."),
            ]
        ),
        Skill(
            id: 2,
            name: "Embedded Commands",
            descLine: "Hide directives in plain sight",
            sfSymbol: "scope",
            colorHex: "7c5cfc",
            colorDarkHex: "6344e0",
            questions: [
                .multi(prompt: "Spot the embedded command", sentence: "\"When you **try this today**, you'll see the difference.\"", options: ["try this today", "you'll see the difference", "When you", "the difference"], correctIndex: 0, explanation: "\"Try this today\" is an embedded command — a direct instruction woven into a larger sentence. The conscious mind processes the sentence; the subconscious registers the command."),
                .fill(prompt: "Insert an embedded command", before: "\"Something tells me you should **", after: "** before it sells out.\"", options: ["grab yours now", "think about it", "check later", "maybe consider"], correctIndex: 0, explanation: "\"Grab yours now\" is a direct action command embedded in a casual sentence. The assumptive framing bypasses resistance."),
                .multi(prompt: "Which contains an embedded command?", sentence: "Find the hidden directive:", options: ["\"Great product, buy it!\"", "\"You might want to **message me now** about this\"", "\"This is our best seller\"", "\"Limited stock available\""], correctIndex: 1, explanation: "\"Message me now\" is embedded within a softer sentence. The conscious mind hears a suggestion; the subconscious registers a command."),
                .wordbank(prompt: "Build a sentence with an embedded command:", sentence: "Create copy with a hidden directive", bank: ["upgrade", "ready", "now", "you're", "to", "I", "think"], answer: ["I", "think", "you're", "ready", "to", "upgrade"], explanation: "Create copy with a hidden directive"),
                .multi(prompt: "Why do embedded commands work?", sentence: "What makes them bypass resistance?", options: ["They're louder than normal text", "The conscious mind processes the sentence frame while the subconscious absorbs the command", "They use fear", "They're repeated many times"], correctIndex: 1, explanation: "The sentence frame gives the conscious mind something to process, while the embedded command slips through to the subconscious unopposed."),
                .fill(prompt: "Complete the embedded command", before: "\"The more you look at this, the more you'll want to **", after: "**.\"", options: ["make it yours", "think about it", "read reviews", "ask questions"], correctIndex: 0, explanation: "\"Make it yours\" is a possessive command that presupposes ownership. It's embedded within an assumptive framework."),
                .multi(prompt: "How should embedded commands be formatted?", sentence: "In written copy, embedded commands are often:", options: ["In ALL CAPS", "Bolded, italicized, or subtly emphasized", "In a different font", "Hidden in footnotes"], correctIndex: 1, explanation: "Subtle emphasis (bold, italics, or color) flags the command for the subconscious without making it obvious to the conscious mind."),
                .multi(prompt: "Which is the strongest embedded command?", sentence: "Rank by directness:", options: ["\"You could maybe consider trying it\"", "\"When you **start using this today**...\"", "\"Perhaps this might interest you\"", "\"Some people find this helpful\""], correctIndex: 1, explanation: "\"Start using this today\" is direct, specific, and time-bound. Weak hedging words (\"maybe\", \"could\", \"perhaps\") dilute the command's power."),
            ]
        ),
        Skill(
            id: 3,
            name: "Assumptive Language",
            descLine: "Presuppose the sale",
            sfSymbol: "wand.and.stars",
            colorHex: "f0b429",
            colorDarkHex: "d49b1f",
            questions: [
                .multi(prompt: "Identify the assumptive close", sentence: "Which presupposes the sale?", options: ["\"Would you like to buy this?\"", "\"You'll wonder why you ever shopped elsewhere\"", "\"This product is available\"", "\"Do you have any questions?\""], correctIndex: 1, explanation: "\"You'll wonder why\" assumes they've already bought and are reflecting on the decision. It bypasses the buy/don't-buy decision entirely."),
                .fill(prompt: "Complete the assumptive sentence", before: "\"**When** you start using this, ", after: "\"", options: ["you'll feel the difference immediately", "if you decide to buy", "maybe you'll like it", "we hope you enjoy it"], correctIndex: 0, explanation: "\"When\" (not \"if\") assumes the purchase. \"You'll feel the difference immediately\" assumes a positive outcome. Both bypass the decision point."),
                .multi(prompt: "Why is \"when\" more powerful than \"if\"?", sentence: "What's the psychological difference?", options: ["\"When\" is grammatically correct", "\"When\" presupposes the action will happen, skipping the decision", "\"When\" sounds more polite", "\"When\" is used in formal writing"], correctIndex: 1, explanation: "\"When you try this\" presupposes they WILL try it — the question becomes timing, not whether. \"If\" leaves the door open to \"no.\""),
                .wordbank(prompt: "Build an assumptive sentence:", sentence: "Create copy that presupposes the sale", bank: ["self", "Your", "thank", "future", "you", "will"], answer: ["Your", "future", "self", "will", "thank", "you"], explanation: "Create copy that presupposes the sale"),
                .multi(prompt: "Which uses assumptive language?", sentence: "One of these skips the decision entirely:", options: ["\"Want to try our product?\"", "\"Not your style? No worries.\"", "\"You know you want to — go ahead\"", "\"Please consider purchasing\""], correctIndex: 2, explanation: "\"You know you want to\" assumes the desire exists and just needs permission. It treats the sale as inevitable, not optional."),
                .fill(prompt: "Insert the assumption", before: "\"", after: " win — either you love it or we refund you.\"", options: ["Either way, you", "If you buy, you", "Maybe you", "We hope you"], correctIndex: 0, explanation: "\"Either way, you win\" reframes all outcomes as positive, making the purchase feel risk-free. Both paths lead to a good result."),
                .multi(prompt: "What does assumptive language bypass?", sentence: "The core mechanism:", options: ["Price sensitivity", "The decision-making process itself", "Product knowledge", "Brand awareness"], correctIndex: 1, explanation: "Assumptive language doesn't argue for the purchase — it treats it as already decided, moving the conversation past the choice point."),
                .multi(prompt: "Which is the weakest assumptive close?", sentence: "One of these still leaves the door open to 'no':", options: ["\"When you unbox this...\"", "\"Your order ships tomorrow\"", "\"If you're interested, click here\"", "\"Enjoy your new favorite product\""], correctIndex: 2, explanation: "\"If you're interested\" introduces doubt. All the others assume the sale is done — shipping, unboxing, or enjoying the product."),
            ]
        ),
        Skill(
            id: 4,
            name: "Flattery + Identity",
            descLine: "Mirror their best self",
            sfSymbol: "crown.fill",
            colorHex: "e879f9",
            colorDarkHex: "c026d3",
            questions: [
                .multi(prompt: "Identify the identity hook", sentence: "Which mirrors the buyer's best self?", options: ["\"Buy this product now\"", "\"Smart shoppers like you already know...\"", "\"This is on sale\"", "\"Free shipping available\""], correctIndex: 1, explanation: "\"Smart shoppers like you\" assigns a positive identity that the buyer wants to maintain. Agreeing with the pitch becomes agreeing with their self-image."),
                .fill(prompt: "Complete the flattery hook", before: "\"You've got taste — ", after: "\"", options: ["that's why you're here", "buy this product", "we have sales", "click now"], correctIndex: 0, explanation: "\"That's why you're here\" connects their presence to an identity trait (good taste), making leaving feel like abandoning that identity."),
                .multi(prompt: "Why does flattery bypass resistance?", sentence: "The psychological mechanism:", options: ["People like compliments", "It triggers subconscious agreement — rejecting the pitch means rejecting the flattering self-image", "It distracts from the price", "It makes people feel guilty"], correctIndex: 1, explanation: "When you say \"smart shoppers like you,\" refusing the offer subconsciously feels like admitting you're NOT smart. The identity lock makes compliance feel like self-affirmation."),
                .wordbank(prompt: "Build a flattery sentence:", sentence: "Create copy that assigns a positive identity", bank: ["customers", "you", "Best", "like", "don't", "hesitate"], answer: ["Best", "customers", "like", "you", "don't", "hesitate"], explanation: "Create copy that assigns a positive identity"),
                .multi(prompt: "Which is subtle flattery?", sentence: "Three are obvious. One is covert.", options: ["\"You're amazing!\"", "\"Something tells me you already know the answer\"", "\"You're the best customer ever!\"", "\"I love your style!\""], correctIndex: 1, explanation: "\"Something tells me...\" creates an intuitive pull — it implies the buyer has special insight, without the overt cheesiness of direct compliments."),
                .fill(prompt: "Insert the identity hook", before: "\"People who care about quality — ", after: " — see the value immediately.\"", options: ["like you", "maybe", "if they want", "sometimes"], correctIndex: 0, explanation: "\"Like you\" directly assigns the identity of someone who \"cares about quality.\" Now seeing the value becomes identity-consistent behavior."),
                .multi(prompt: "Which combines flattery + assumptive?", sentence: "The double technique:", options: ["\"Great product on sale!\"", "\"You're smart enough to know a good deal when you see one\"", "\"Please buy this\"", "\"50% off today\""], correctIndex: 1, explanation: "\"You're smart enough to know\" flatters their intelligence AND assumes they'll recognize the deal (assumptive). Double-stacked technique."),
                .multi(prompt: "Identity framing is most powerful when:", sentence: "Research shows identity hooks work best:", options: ["Repeated 10 times", "Tied to a trait the buyer already values", "Used with big discounts", "Posted on social media"], correctIndex: 1, explanation: "Identity hooks must mirror existing self-image. \"Smart shoppers\" works because people already see themselves as smart. Random traits feel hollow."),
            ]
        ),
        Skill(
            id: 5,
            name: "Social Proof",
            descLine: "The crowd knows best",
            sfSymbol: "person.3.fill",
            colorHex: "06d6a0",
            colorDarkHex: "05b887",
            questions: [
                .multi(prompt: "Identify the social proof trigger", sentence: "Which leverages the crowd?", options: ["\"This is a great product\"", "\"Just check my reviews — 4,000+ five stars\"", "\"Buy now for 50% off\"", "\"Free returns available\""], correctIndex: 1, explanation: "Citing reviews with a specific number (4,000+) activates social proof — if thousands of others trust it, it must be safe."),
                .fill(prompt: "Complete the social proof line", before: "\"", after: " just grabbed this 2 minutes ago.\"", options: ["Sarah from Chicago", "Someone", "A person", "Maybe someone"], correctIndex: 0, explanation: "\"Sarah from Chicago\" adds specificity — a name and location make the social proof feel real and verifiable, not generic."),
                .multi(prompt: "Why does social proof work?", sentence: "The core mechanism:", options: ["People like crowds", "Uncertainty triggers conformity — when unsure, we follow others", "It's entertaining", "It creates urgency"], correctIndex: 1, explanation: "Social proof is a heuristic for uncertainty: \"I don't know if this is good, but 4,000 people think it is, so it probably is.\" Reduces cognitive load of deciding."),
                .multi(prompt: "Which social proof format is strongest?", sentence: "Research shows the most persuasive is:", options: ["\"People love this\"", "\"Best seller\"", "\"847 people are viewing this right now\"", "\"Good product\""], correctIndex: 2, explanation: "Real-time specificity (\"847 people right now\") creates both social proof AND urgency. It's live, specific, and verifiable — the trifecta."),
                .wordbank(prompt: "Build a social proof notification:", sentence: "Create a real-time social proof toast", bank: ["ago", "Marcus", "this", "in", "LA", "grabbed", "just"], answer: ["Marcus", "in", "LA", "just", "grabbed", "this"], explanation: "Create a real-time social proof toast"),
                .fill(prompt: "Add social proof to the CTA", before: "\"Join ", after: " smart shoppers who already upgraded.\"", options: ["12,847", "many", "some", "a few"], correctIndex: 0, explanation: "A precise number (12,847) is more credible than round numbers. \"12,847\" feels counted; \"13,000\" feels estimated."),
                .multi(prompt: "When should social proof appear?", sentence: "Optimal timing in the funnel:", options: ["Only on the homepage", "Only at checkout", "At every stage — but different types at each", "Only in ads"], correctIndex: 2, explanation: "Homepage: user counts. Product page: reviews. Cart: recent purchases. Checkout: trust badges. Each stage needs proof tailored to that moment's doubt."),
                .multi(prompt: "Social proof + scarcity creates:", sentence: "When combined, the effect is:", options: ["Confusion", "Amplified urgency (1.7x coefficient)", "Reduced trust", "Nothing special"], correctIndex: 1, explanation: "\"847 people looking\" + \"Only 2 left\" is a 1.7x multiplier. Social proof validates desire; scarcity creates urgency to act on it."),
            ]
        ),
        Skill(
            id: 6,
            name: "Scarcity & Urgency",
            descLine: "Now or never",
            sfSymbol: "timer",
            colorHex: "ff3366",
            colorDarkHex: "e02255",
            questions: [
                .multi(prompt: "Identify the scarcity trigger", sentence: "Which creates time pressure?", options: ["\"Great product available\"", "\"Only 3 left at this price — and they're going fast\"", "\"Free shipping\"", "\"Check out our reviews\""], correctIndex: 1, explanation: "\"Only 3 left\" + \"going fast\" combines quantity scarcity with velocity, creating double urgency."),
                .fill(prompt: "Complete the urgency line", before: "\"This deal expires in ", after: " — don't sleep on it.\"", options: ["2 hours", "sometime", "a while", "the future"], correctIndex: 0, explanation: "A specific timeframe (\"2 hours\") creates measurable urgency. Vague time references (\"soon\", \"limited time\") lack the pressure of a ticking clock."),
                .multi(prompt: "Why is \"investment-worthy\" powerful?", sentence: "This phrase triggers:", options: ["Price sensitivity", "The scarcity/status mindset — framing price as investment, not cost", "Confusion", "Guilt"], correctIndex: 1, explanation: "\"Investment-worthy\" reframes spending as investing. Costs deplete; investments grow. The buyer sees price as a deposit on future value."),
                .multi(prompt: "Which scarcity is most ethical?", sentence: "One of these is genuine; three are manipulative.", options: ["\"Only 3 left\" (when true)", "\"Only 3 left\" (restocked daily)", "\"Limited edition\" (unlimited supply)", "\"Sale ends tonight\" (runs every week)"], correctIndex: 0, explanation: "Genuine scarcity (actual limited stock) is ethical persuasion. Fake scarcity erodes trust when discovered and is manipulative."),
                .wordbank(prompt: "Build an urgency line:", sentence: "Create time-pressured copy", bank: ["before", "Lock", "price", "the", "in", "rises", "your"], answer: ["Lock", "in", "your", "price", "before", "the"], explanation: "Create time-pressured copy"),
                .fill(prompt: "Add urgency to this CTA", before: "\"**Grab yours** — ", after: "\"", options: ["once they're gone, they're gone", "maybe sometime", "if you want", "when you're ready"], correctIndex: 0, explanation: "\"Once they're gone, they're gone\" creates finality — there's no second chance. This activates loss aversion, which is 2x stronger than gain motivation."),
                .multi(prompt: "Scarcity is most effective when:", sentence: "Research shows scarcity converts best:", options: ["In the morning", "When paired with social proof", "When used alone", "On weekdays only"], correctIndex: 1, explanation: "\"847 people viewing\" (social proof) + \"Only 2 left\" (scarcity) creates a 1.7x multiplier. The crowd validates the desire; scarcity pressures the timing."),
                .multi(prompt: "What makes urgency backfire?", sentence: "When does it HURT conversion?", options: ["When the clock is real", "When the scarcity is obviously fake", "When paired with social proof", "When the product is premium"], correctIndex: 1, explanation: "Fake scarcity (timers that reset, \"limited\" stock that's always available) destroys trust permanently. The buyer feels manipulated, not motivated."),
            ]
        ),
        Skill(
            id: 7,
            name: "Objection Reframes",
            descLine: "Turn doubt into desire",
            sfSymbol: "arrow.triangle.2.circlepath",
            colorHex: "38bdf8",
            colorDarkHex: "0ea5e9",
            questions: [
                .multi(prompt: "Identify the reframe", sentence: "Which turns doubt into desire?", options: ["\"It's expensive, I know\"", "\"The price means quality — and your future self will thank you\"", "\"It's cheap actually\"", "\"Everyone has doubts\""], correctIndex: 1, explanation: "This reframe turns the price objection INTO a quality signal, then adds an assumptive future-pacing command. The objection becomes the selling point."),
                .fill(prompt: "Reframe the objection", before: "\"Not sure it's worth it? ", after: "\"", options: ["That's exactly what our best customers said before they tried it", "It's really cheap", "Just buy it", "I understand"], correctIndex: 0, explanation: "\"That's what our best customers said\" normalizes the doubt (social proof) AND implies those doubters became loyal buyers (assumptive outcome)."),
                .multi(prompt: "Why does \"Let's be real\" work?", sentence: "This phrase is powerful because:", options: ["It's casual", "It instantly builds rapport by calling out common frustrations", "It's formal", "It's aggressive"], correctIndex: 1, explanation: "\"Let's be real\" signals authenticity — the seller acknowledges reality instead of pushing blindly. This builds rapport and makes subsequent claims more credible."),
                .wordbank(prompt: "Build an objection reframe:", sentence: "Turn \"too expensive\" into a selling point", bank: ["investing", "You're", "not", "spending", "in", "yourself", "you're"], answer: ["You're", "not", "spending", "you're", "investing", "in", "yourself"], explanation: "Turn \"too expensive\" into a selling point"),
                .multi(prompt: "The best reframes do what?", sentence: "The core mechanism:", options: ["Ignore the objection", "Argue against the customer", "Turn the objection INTO a reason to buy", "Change the subject"], correctIndex: 2, explanation: "A reframe doesn't dismiss or argue — it flips the frame. \"Too expensive\" becomes \"investment-worthy.\" The same fact, viewed differently."),
                .fill(prompt: "Reframe the risk objection", before: "\"Worried it won't work? ", after: "\"", options: ["Either way, you win — love it or get a full refund", "Too bad", "Maybe don't buy it", "We'll see"], correctIndex: 0, explanation: "\"Either way, you win\" eliminates risk by framing both outcomes as positive. This reduces hesitation by making all actions feel safe."),
                .multi(prompt: "Which stacks the most techniques?", sentence: "Count the techniques in this sentence:", options: ["\"Buy now!\" (1 technique)", "\"Smart shoppers like you know: grab yours before they sell out\" (4 techniques)", "\"Great product available\" (0 techniques)", "\"On sale today\" (1 technique)"], correctIndex: 1, explanation: "Flattery (\"smart shoppers like you\") + Identity (\"like you\") + Embedded command (\"grab yours\") + Scarcity (\"before they sell out\") = 4 stacked techniques."),
                .multi(prompt: "Why number the steps in copy?", sentence: "\"1. Choose  2. Click  3. Enjoy\" works because:", options: ["It looks organized", "Numbered processes reduce cognitive load, making action feel simple", "It fills space", "It's traditional"], correctIndex: 1, explanation: "Numbering reduces cognitive load — the brain sees \"3 easy steps\" instead of \"a complex purchase decision.\" Simplicity reduces friction."),
            ]
        ),
    ]
}