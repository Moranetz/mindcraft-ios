// The 56 questions. Edit them here.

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
                .multi(prompt: "Which opening uses a pattern interrupt?", sentence: "Pick the one that disrupts mental autopilot:", options: ["\"Our product is great, so order yours today\"", "\"Forget everything you know about skincare\"", "\"We have the best prices\"", "\"Click here to learn more\""], correctIndex: 1, explanation: "\"Forget everything you know\" breaks the expected sales script, triggering a mental search for new responses."),
                .fill(prompt: "Complete the pattern interrupt", before: "\"", after: " — you've been shopping wrong this whole time.\"", options: ["Let's be real", "Buy now", "Our sale is", "Hey friend"], correctIndex: 0, explanation: "\"Let's be real\" creates instant rapport by calling out a common frustration, disrupting the expected sales pitch format."),
                .multi(prompt: "Why do pattern interrupts work?", sentence: "What psychological mechanism do they trigger?", options: ["Fear of missing out on a deal", "Surprise draws attention", "Social comparison", "Loss aversion"], correctIndex: 1, explanation: "Something unexpected gets noticed. Trainers add that it opens a \"trans-derivational search\" that makes people suggestible. Psychologists don't use that term, and a 2026 search found no research on it."),
                .wordbank(prompt: "Build a pattern interrupt headline:", sentence: "Arrange these into a disruptive opening", bank: ["skincare", "Stop", "your", "buying", "routine", "wrong"], answer: ["Stop", "buying", "your", "skincare", "wrong"], explanation: "\"Stop\" is not how an ad usually opens, so it gets noticed. It also assumes you have been doing it wrong, and nothing here shows that."),
                .multi(prompt: "Which is NOT a pattern interrupt?", sentence: "Three of these disrupt autopilot. One doesn't.", options: ["\"Unpopular opinion: you don't need this\"", "\"This product has 5-star reviews\"", "\"What if I told you price doesn't matter?\"", "\"Warning: this will change how you shop\""], correctIndex: 1, explanation: "\"This product has 5-star reviews\" is standard social proof — it follows the expected sales script instead of disrupting it."),
                .fill(prompt: "Insert the interrupt", before: "\"", after: " this isn't another boring sales pitch.\"", options: ["Plot twist:", "Also,", "Because", "So anyway"], correctIndex: 0, explanation: "\"Plot twist:\" borrows pop culture framing to signal something unexpected, disrupting the reader's expectation of a standard pitch."),
                .multi(prompt: "What does a pattern interrupt buy you?", sentence: "Be honest about how much:", options: ["Agreement", "A moment of attention", "Trust that lasts all year", "A sale"], correctIndex: 1, explanation: "You get a moment of attention. What you say next still has to be worth hearing."),
            ]
        ),
        Skill(
            id: 2,
            name: "Embedded Commands",
            descLine: "A popular claim with no direct test",
            sfSymbol: "scope",
            colorHex: "7c5cfc",
            colorDarkHex: "6344e0",
            questions: [
                .multi(prompt: "Spot the embedded command", sentence: "\"When you **try this today**, you'll see the difference.\"", options: ["try this today", "you'll see the difference", "When you", "the difference"], correctIndex: 0, explanation: "\"Try this today\" is an order tucked inside a longer sentence. Sales trainers call that an embedded command."),
                .fill(prompt: "Finish the claim trainers make", before: "\"The listener's ", after: " obeys the hidden order.\"", options: ["good manners", "subconscious", "memory", "curiosity"], correctIndex: 1, explanation: "That's the claim. A 2026 search found no controlled test of it."),
                .multi(prompt: "Which one hides an order?", sentence: "Find the directive inside the sentence:", options: ["\"Great product, buy it!\"", "\"This is our best seller\"", "\"You might want to **message me now** about this\"", "\"Limited stock available\""], correctIndex: 2, explanation: "\"Message me now\" sits inside a softer sentence. It may sound more polite. That doesn't make it hypnotic."),
                .wordbank(prompt: "Say it directly instead:", sentence: "Arrange a plain request", bank: ["Tuesday", "you", "Can", "maybe", "meet", "on"], answer: ["Can", "you", "meet", "on", "Tuesday"], explanation: "Studies comparing indirect and direct suggestions found no advantage for the indirect kind. A plain request is easier to answer."),
                .multi(prompt: "Do embedded commands slip past resistance?", sentence: "What does the research say?", options: ["Yes, most published studies agree", "Yes, but only in written copy", "Only when the listener is a stranger", "Nobody has tested it directly"], correctIndex: 3, explanation: "A 2026 search found no controlled test in either direction. The closest research, on indirect suggestion, found no advantage over saying it plainly."),
                .fill(prompt: "Name what this really is", before: "\"When we meet next week\" takes the meeting for granted. That's a ", after: ".", options: ["presupposition", "hypnotic command", "trance", "scarcity cue"], correctIndex: 0, explanation: "A presupposition treats something as already settled. Unlike hidden commands, it has been studied: wording a question this way can change what people report (Loftus and Palmer, 1974)."),
                .multi(prompt: "What does bold or italic text do?", sentence: "Some trainers say it marks a command for the subconscious.", options: ["It plants an instruction", "It draws the eye", "It lowers resistance", "It speeds up trust"], correctIndex: 1, explanation: "Emphasis directs attention. No test turned up showing that it plants an instruction."),
                .multi(prompt: "Someone uses one on you. What helps?", sentence: "\"I think you're ready to upgrade today.\"", options: ["Agree quickly so the pressure stops", "Listen for a second hidden command in it", "Pull out the request and answer that", "Change the subject"], correctIndex: 2, explanation: "Say the request back in plain words: \"You're asking me to upgrade today.\" Then decide."),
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
                .multi(prompt: "Identify the assumptive close", sentence: "Which presupposes the sale?", options: ["\"Would you like to buy this one, or keep looking?\"", "\"You'll wonder why you ever shopped elsewhere\"", "\"This product is available\"", "\"Do you have any questions?\""], correctIndex: 1, explanation: "\"You'll wonder why\" assumes they've already bought and are reflecting on the decision. The reader can still say no."),
                .fill(prompt: "Complete the assumptive sentence", before: "\"**When** you start using this, ", after: "\"", options: ["you'll feel the difference", "if you decide that you want to buy", "maybe you'll like it", "we hope you enjoy it"], correctIndex: 0, explanation: "\"When\" (not \"if\") assumes the purchase. \"You'll feel the difference immediately\" assumes a positive outcome. Spot it by asking what the sentence treats as already decided."),
                .multi(prompt: "Why is \"when\" more powerful than \"if\"?", sentence: "What's the psychological difference?", options: ["\"When\" is the only grammatically correct choice here", "\"When\" treats the action as settled", "\"When\" sounds more polite", "\"When\" is used in formal writing"], correctIndex: 1, explanation: "\"When you try this\" presupposes they WILL try it — the question becomes timing, not whether. \"If\" leaves the door open to \"no.\""),
                .wordbank(prompt: "Build an assumptive sentence:", sentence: "Create copy that presupposes the sale", bank: ["self", "Your", "thank", "future", "you", "will"], answer: ["Your", "future", "self", "will", "thank", "you"], explanation: "\"Will\" treats the purchase as done. Swap in \"might\" and see how much of the line is left."),
                .multi(prompt: "Which uses assumptive language?", sentence: "One of these skips the decision entirely:", options: ["\"Want to try our product?\"", "\"Not your style? No worries.\"", "\"You know you want to — go ahead\"", "\"Please consider purchasing\""], correctIndex: 2, explanation: "\"You know you want to\" assumes the desire exists and just needs permission. It treats the sale as inevitable, not optional."),
                .fill(prompt: "Insert the assumption", before: "\"", after: " win — either you love it or we refund you.\"", options: ["Either way, you", "If you buy, you", "Maybe you", "We hope you"], correctIndex: 0, explanation: "\"Either way, you win\" reframes all outcomes as positive, making the purchase feel risk-free. Both paths lead to a good result."),
                .multi(prompt: "Do assumptive closes win big deals?", sentence: "Neil Rackham's team studied about 35,000 sales calls.", options: ["Yes, nearly always", "Only when used by email", "Closing techniques hurt larger sales", "They made no difference to sales of any size"], correctIndex: 2, explanation: "Rackham reported that closing techniques lowered success in larger sales. They helped in small, quick ones."),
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
                .multi(prompt: "Identify the identity hook", sentence: "Which mirrors the buyer's best self?", options: ["\"Buy this product now, while you still can\"", "\"Smart shoppers like you already know...\"", "\"This is on sale\"", "\"Free shipping available\""], correctIndex: 1, explanation: "\"Smart shoppers like you\" assigns a positive identity that the buyer wants to maintain. Agreeing with the pitch becomes agreeing with their self-image."),
                .fill(prompt: "Complete the flattery hook", before: "\"You've got taste — ", after: "\"", options: ["that's why you're here", "so buy this product right now", "we have sales", "click now"], correctIndex: 0, explanation: "\"That's why you're here\" connects their presence to an identity trait (good taste), making leaving feel like abandoning that identity."),
                .multi(prompt: "What makes identity flattery awkward to refuse?", sentence: "\"Smart shoppers like you already know...\"", options: ["It is always true of the person who hears it", "Saying no feels like refusing the praise", "It hides the price", "It makes people feel guilty"], correctIndex: 1, explanation: "The compliment and the request arrive together. Set the compliment aside and judge the request."),
                .wordbank(prompt: "Build a flattery sentence:", sentence: "Create copy that assigns a positive identity", bank: ["customers", "you", "Best", "like", "don't", "hesitate"], answer: ["Best", "customers", "like", "you", "don't", "hesitate"], explanation: "It suggests that hesitating means you are not one of the best customers. Hesitating before you pay is fine."),
                .multi(prompt: "Which is subtle flattery?", sentence: "Three are obvious. One is covert.", options: ["\"You're amazing!\"", "\"Something tells me you already know the answer\"", "\"You're the best customer we have ever had, hands down!\"", "\"I love your style!\""], correctIndex: 1, explanation: "\"Something tells me...\" creates an intuitive pull — it implies the buyer has special insight, without the overt cheesiness of direct compliments."),
                .fill(prompt: "Insert the identity hook", before: "\"People who care about quality — ", after: " — see the value immediately.\"", options: ["like you", "maybe", "if they want", "sometimes"], correctIndex: 0, explanation: "\"Like you\" directly assigns the identity of someone who \"cares about quality.\" Now seeing the value becomes identity-consistent behavior."),
                .multi(prompt: "Which combines flattery + assumptive?", sentence: "The double technique:", options: ["\"Great product on sale!\"", "\"You're smart enough to know a good deal when you see one\"", "\"Please buy this\"", "\"50% off today\""], correctIndex: 1, explanation: "\"You're smart enough to know\" flatters their intelligence AND assumes they'll recognize the deal (assumptive). Double-stacked technique."),
                .multi(prompt: "Identity framing is most powerful when:", sentence: "Trainers say identity hooks work best:", options: ["Repeated 10 times", "Tied to a trait the buyer already values", "Used together with a very large discount", "Posted on social media"], correctIndex: 1, explanation: "Identity hooks must mirror existing self-image. \"Smart shoppers\" works because people already see themselves as smart. Random traits feel hollow."),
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
                .multi(prompt: "Identify the social proof trigger", sentence: "Which leverages the crowd?", options: ["\"This is a great product and I use it myself\"", "\"Just check my reviews — 4,000+ five stars\"", "\"Buy now for 50% off\"", "\"Free returns available\""], correctIndex: 1, explanation: "Citing reviews with a specific number (4,000+) activates social proof — if thousands of others trust it, it must be safe."),
                .fill(prompt: "Complete the social proof line", before: "\"", after: " just grabbed this 2 minutes ago.\"", options: ["Sarah from Chicago", "Someone", "A person", "Maybe someone"], correctIndex: 0, explanation: "\"Sarah from Chicago\" adds specificity — a name and location make the social proof feel real and verifiable, not generic."),
                .multi(prompt: "Why does social proof work?", sentence: "The core mechanism:", options: ["People like being in large crowds", "Unsure people look to others", "It's entertaining", "It creates urgency"], correctIndex: 1, explanation: "Social proof is a heuristic for uncertainty: \"I don't know if this is good, but 4,000 people think it is, so it probably is.\" Reduces cognitive load of deciding."),
                .multi(prompt: "Which social proof format is strongest?", sentence: "Specific, live and about other people:", options: ["\"People love this\"", "\"Best seller\"", "\"847 people are viewing this right now\"", "\"A good product at a price that's easy to like\""], correctIndex: 2, explanation: "Real-time specificity (\"847 people right now\") creates both social proof AND urgency. It's live and specific. It only holds up if the count is real."),
                .wordbank(prompt: "Build a social proof notification:", sentence: "Create a real-time social proof toast", bank: ["ago", "Marcus", "this", "in", "LA", "grabbed", "just"], answer: ["Marcus", "in", "LA", "just", "grabbed", "this"], explanation: "A name and a city make it feel real. They are also the easiest part to make up, so it only counts if Marcus exists."),
                .fill(prompt: "Add social proof to the CTA", before: "\"Join ", after: " smart shoppers who already upgraded.\"", options: ["12,847", "many", "some", "a few"], correctIndex: 0, explanation: "A precise number (12,847) is more credible than round numbers. \"12,847\" feels counted; \"13,000\" feels estimated."),
                .multi(prompt: "When should social proof appear?", sentence: "Optimal timing in the funnel:", options: ["Only on the homepage, where people arrive", "Only at checkout", "At every stage, in different forms", "Only in ads"], correctIndex: 2, explanation: "Homepage: user counts. Product page: reviews. Cart: recent purchases. Checkout: trust badges. Each stage needs proof tailored to that moment's doubt."),
                .multi(prompt: "Social proof + scarcity creates:", sentence: "When combined, the effect is:", options: ["Confusion", "More pressure to act now", "Trust that builds over time", "Nothing special"], correctIndex: 1, explanation: "\"847 people looking\" says others want it. \"Only 2 left\" says hurry. How much the pair adds depends on the shop, and both counts are easy to fake."),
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
                .multi(prompt: "Identify the scarcity trigger", sentence: "Which creates time pressure?", options: ["\"Great product available\"", "\"Only 3 left at this price\"", "\"Free shipping\"", "\"Check out what our customers say in the reviews\""], correctIndex: 1, explanation: "\"Only 3 left\" is a quantity limit, and \"at this price\" hints the price could change. Before you hurry, ask whether the count is real."),
                .fill(prompt: "Complete the urgency line", before: "\"This deal expires in ", after: " — don't sleep on it.\"", options: ["2 hours", "sometime", "a while", "the future"], correctIndex: 0, explanation: "A specific timeframe (\"2 hours\") creates measurable urgency. Vague time references (\"soon\", \"limited time\") lack the pressure of a ticking clock."),
                .multi(prompt: "Why is \"investment-worthy\" powerful?", sentence: "This phrase triggers:", options: ["A close look at the price", "Seeing the price as an investment", "Confusion about what the item costs", "Guilt"], correctIndex: 1, explanation: "\"Investment-worthy\" reframes spending as investing. Costs deplete; investments grow. The buyer sees price as a deposit on future value."),
                .multi(prompt: "Which scarcity is most ethical?", sentence: "One of these is genuine; three are manipulative.", options: ["\"Only 3 left\" (when true)", "\"Only 3 left\" (restocked daily)", "\"Limited edition\" (unlimited supply)", "\"Sale ends tonight\" (runs every week)"], correctIndex: 0, explanation: "Genuine scarcity (actual limited stock) is ethical persuasion. Fake scarcity erodes trust when discovered and is manipulative."),
                .wordbank(prompt: "Build an urgency line:", sentence: "Create time-pressured copy", bank: ["price", "Order", "maybe", "rises", "the", "before"], answer: ["Order", "before", "the", "price", "rises"], explanation: "It gives a reason to act now. Ask when the price rises and by how much. If nobody can say, it probably is not going to."),
                .fill(prompt: "Add urgency to this CTA", before: "\"**Grab yours** — ", after: "\"", options: ["once they're gone, they're gone", "maybe sometime", "if you want", "whenever you feel that you're ready"], correctIndex: 0, explanation: "\"Once they're gone, they're gone\" creates finality — there's no second chance. People often mind losing something more than they enjoy gaining it. How much more varies a lot between studies."),
                .multi(prompt: "Which claim pairs scarcity with social proof?", sentence: "Two techniques in one line:", options: ["Only 2 left", "847 people viewing, only 2 left", "Free returns for 30 days on every order", "Rated by our customers"], correctIndex: 1, explanation: "The crowd says it's wanted and the count says hurry. Before you act, ask whether you can check either number."),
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
                .multi(prompt: "Identify the reframe", sentence: "Which turns doubt into desire?", options: ["\"It's expensive, I know, but everything is these days\"", "\"The price means it will last you years\"", "\"It's cheap actually\"", "\"Everyone has doubts\""], correctIndex: 1, explanation: "It answers the price by pointing to how long the thing lasts. That only works if it's true."),
                .fill(prompt: "Reframe the objection", before: "\"Not sure it's worth it? ", after: "\"", options: ["Our best customers wondered too", "It's really cheap, so it hardly matters", "Just buy it", "I understand"], correctIndex: 0, explanation: "It makes the doubt sound normal and suggests the doubters bought anyway. It only holds up if real customers said so."),
                .multi(prompt: "Why does \"Let's be real\" work?", sentence: "This phrase is powerful because:", options: ["It's casual, and casual always sells", "It names a shared frustration", "It's formal", "It's aggressive"], correctIndex: 1, explanation: "\"Let's be real\" signals authenticity — the seller acknowledges reality instead of pushing blindly. This builds rapport and makes subsequent claims more credible."),
                .wordbank(prompt: "Build an objection reframe:", sentence: "Turn \"too expensive\" into a selling point", bank: ["investing", "You're", "not", "spending", "in", "yourself", "you're"], answer: ["You're", "not", "spending", "you're", "investing", "in", "yourself"], explanation: "It swaps the word and leaves the price alone. If the price is the real problem, it is still there."),
                .multi(prompt: "The best reframes do what?", sentence: "The core mechanism:", options: ["Ignore the objection", "Argue until the customer gives up on it", "Turn it into a reason to buy", "Change the subject"], correctIndex: 2, explanation: "A reframe doesn't dismiss or argue — it flips the frame. \"Too expensive\" becomes \"investment-worthy.\" The same fact, viewed differently."),
                .fill(prompt: "Reframe the risk objection", before: "\"Worried it won't work? ", after: "\"", options: ["Either way, you win — love it or get a full refund", "Too bad", "Maybe don't buy it", "We'll see"], correctIndex: 0, explanation: "\"Either way, you win\" eliminates risk by framing both outcomes as positive. This reduces hesitation by making all actions feel safe."),
                .multi(prompt: "Which stacks the most techniques?", sentence: "Count the techniques in this sentence:", options: ["\"Buy now!\"", "\"Smart shoppers like you: grab yours before they're gone\"", "\"This is a great product, and it is available in our shop today\"", "\"On sale today\""], correctIndex: 1, explanation: "It flatters (\"smart shoppers\"), puts you in a group (\"like you\"), and adds scarcity (\"before they're gone\"). More techniques in one line doesn't mean it works better."),
                .multi(prompt: "Why number the steps in copy?", sentence: "\"1. Choose  2. Click  3. Enjoy\" works because:", options: ["It makes the page look longer than it is", "It makes the task look simple", "It fills space", "It's traditional"], correctIndex: 1, explanation: "Numbering reduces cognitive load — the brain sees \"3 easy steps\" instead of \"a complex purchase decision.\" Simplicity reduces friction."),
            ]
        ),
    ]
}